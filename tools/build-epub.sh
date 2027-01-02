#!/usr/bin/env bash
# Build an EPUB3 reading copy of the book for Apple Books / Send to Kindle.
#
# Usage: tools/build-epub.sh [DATE]
#   DATE defaults to today (YYYY-MM-DD). Output: exports/vodyanoys-rest-draft-DATE.epub
#
# Source per chapter folder (prologue, chapter-01 ... chapter-20), best available:
#   approved.md  >  approved-draft.md  >  highest-numbered draft-vN.md
#   (a draft newer than the one locked as approved-draft.md is used instead of it)
# Chapter folders with none of these are skipped.
#
# Source files are only read, never modified. Non-prose (YAML front matter,
# HTML comments, ">" blockquote notes) is stripped from the EPUB copy and
# reported. Wording is not altered; pandoc's "smart" typography curls straight
# quotes and turns "..." into an ellipsis character.
#
# Override the title-page status line with EPUB_NOTE="...".
set -euo pipefail

cd "$(dirname "$0")/.."
command -v pandoc >/dev/null || { echo "ERROR: pandoc not found" >&2; exit 1; }

DATE="${1:-$(date +%Y-%m-%d)}"
OUT="exports/vodyanoys-rest-draft-$DATE.epub"
mkdir -p exports

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

# --- 1. Collect and clean sources, write combined markdown + metadata -------
DATE="$DATE" WORK="$WORK" EPUB_NOTE="${EPUB_NOTE:-}" python3 - <<'PY'
import os, re, sys, uuid, glob, json

date, work, note_override = os.environ["DATE"], os.environ["WORK"], os.environ["EPUB_NOTE"]

def pick(folder):
    for name in ("approved.md", "approved-draft.md"):
        p = os.path.join(folder, name)
        if os.path.isfile(p):
            # A draft newer than the one locked as approved-draft supersedes it for reading copies.
            meta = os.path.join(folder, "approved-draft.meta")
            if name == "approved-draft.md" and os.path.isfile(meta):
                locked = re.search(r"draft-v(\d+)\.md", open(meta).read())
                newest = max([int(m.group(1)) for q in glob.glob(os.path.join(folder, "draft-v*.md"))
                              if (m := re.fullmatch(r"draft-v(\d+)\.md", os.path.basename(q)))], default=0)
                if locked and newest > int(locked.group(1)):
                    break
            return p, name.replace(".md", "")
    drafts = []
    for p in glob.glob(os.path.join(folder, "draft-v*.md")):
        m = re.fullmatch(r"draft-v(\d+)\.md", os.path.basename(p))
        if m:
            drafts.append((int(m.group(1)), p))
    if drafts:
        n, p = max(drafts)
        return p, f"draft-v{n}"
    return None, None

folders = []
if os.path.isdir("chapters/prologue"):
    folders.append(("chapters/prologue", 0))
for i in range(1, 21):
    f = f"chapters/chapter-{i:02d}"
    if os.path.isdir(f):
        folders.append((f, i))

def titlecase(s):
    small = {"a", "an", "the", "of", "and", "in", "on", "at", "to", "for"}
    words = s.lower().split()
    return " ".join(w if (k and w in small) else w[:1].upper() + w[1:] for k, w in enumerate(words))

parts, manifest, unapproved = [], [], []
for folder, num in folders:
    path, kind = pick(folder)
    if not path:
        continue
    text = open(path, encoding="utf-8").read().replace("\r\n", "\n")
    stripped = []
    # YAML front matter
    m = re.match(r"\A---\n.*?\n(---|\.\.\.)\n", text, re.S)
    if m:
        stripped.append("YAML front matter (%d lines)" % m.group(0).count("\n"))
        text = text[m.end():]
    # HTML comments
    for c in re.findall(r"<!--.*?-->", text, re.S):
        stripped.append("HTML comment: " + c[:60].replace("\n", " "))
    text = re.sub(r"<!--.*?-->", "", text, flags=re.S)
    # Blockquote notes ("> ...") are editorial, not prose (wordcount.sh excludes them too)
    lines = []
    for ln in text.split("\n"):
        if re.match(r"^\s*>", ln):
            stripped.append("blockquote note: " + ln.strip()[:60])
            continue
        lines.append(ln)
    lines = [l.rstrip() for l in lines]
    while lines and not lines[0].strip():
        lines.pop(0)
    # Heading: "# CHAPTER TWO" (+ optional "## Subtitle" right after) -> one H1
    if not lines or not lines[0].startswith("# "):
        sys.exit(f"ERROR: {path} does not start with an H1 heading")
    title = titlecase(lines[0][2:].strip())
    rest = lines[1:]
    k = 0
    while k < len(rest) and not rest[k].strip():
        k += 1
    if k < len(rest) and rest[k].startswith("## "):
        title += ": " + rest[k][3:].strip()
        rest = rest[k + 1:]
    if any(re.match(r"^#{1,6} ", l) for l in rest):
        sys.exit(f"ERROR: {path} has extra headings inside the chapter; check before building")
    # epub:type "prologue" would make pandoc file it under frontmatter (some readers
    # then open the book past it), so every section is typed "chapter".
    etype = "chapter"
    # Scene-break lines ("***", "* * *", "---", "___", lone "#") become a standard
    # "***" with blank lines around it. Some sources put "***" directly under a
    # paragraph line, which Markdown would otherwise read as part of the paragraph
    # (or, for "---", as a heading underline).
    fixed = 0
    norm = []
    for l in rest:
        if re.fullmatch(r"\s*((\*\s*){3,}|(-\s*){3,}|(_\s*){3,}|#)\s*", l):
            if norm and norm[-1].strip():
                fixed += 1
            norm += ["", "***", ""]
        else:
            norm.append(l)
    if fixed:
        stripped.append(f"(formatting only) {fixed} scene break(s) lacked a blank line before them; separated")
    body = re.sub(r"\n{3,}", "\n\n", "\n".join(norm)).strip("\n")
    parts.append(f"# {title} {{epub:type={etype}}}\n\n{body}\n")
    manifest.append({"path": path, "kind": kind, "title": title, "stripped": stripped})
    if not kind.startswith("approved"):
        unapproved.append(num)

open(os.path.join(work, "book.md"), "w", encoding="utf-8").write("\n\n".join(parts))
json.dump(manifest, open(os.path.join(work, "manifest.json"), "w"), indent=1)

def ranges(nums):
    out, start, prev = [], None, None
    for n in sorted(nums):
        if start is None:
            start = prev = n
        elif n == prev + 1:
            prev = n
        else:
            out.append((start, prev)); start = prev = n
    if start is not None:
        out.append((start, prev))
    return ", ".join(str(a) if a == b else f"{a}\u2013{b}" for a, b in out)

if note_override:
    note = note_override
else:
    note = f"First draft, reading copy, {date}."
    if unapproved:
        label = "Chapter" if len(unapproved) == 1 else "Chapters"
        if 0 in unapproved:
            rest = [n for n in unapproved if n]
            txt = "Prologue" + (", " + label.lower() + " " + ranges(rest) if rest else "")
            note += f" {txt} unapproved draft."
        else:
            note += f" {label} {ranges(unapproved)} unapproved draft."

ident = "urn:uuid:" + str(uuid.uuid5(uuid.NAMESPACE_URL, f"glubina/vodyanoys-rest/reading-copy/{date}"))
meta = {
    "title": "Vodyanoy's Rest",
    "subtitle": "Glubina, Book 1",
    "author": "Steve Pursell",
    "lang": "en",
    "identifier": ident,
    "belongs-to-collection": "Glubina",
    "group-position": 1,
    "draft-note": note,
    "toc-title": "Contents",
}
json.dump(meta, open(os.path.join(work, "meta.json"), "w"), ensure_ascii=False)
# pandoc reads YAML; JSON is valid YAML
os.rename(os.path.join(work, "meta.json"), os.path.join(work, "meta.yaml"))

for e in manifest:
    print(f"  {e['title']:<28} <- {e['path']}", file=sys.stderr)
    for s in e["stripped"]:
        print(f"      cleaned: {s}", file=sys.stderr)
print(f"  Title-page note: {note}", file=sys.stderr)
PY

# --- 2. Title-page template: pandoc's default epub3 template + the draft note -
pandoc -D epub3 > "$WORK/template.html"
python3 - "$WORK/template.html" <<'PY'
import sys
p = sys.argv[1]
t = open(p, encoding="utf-8").read()
anchor = '$for(author)$\n  <p class="author">$author$</p>\n$endfor$\n'
assert anchor in t, "pandoc epub3 template changed; update build-epub.sh"
t = t.replace(anchor, anchor + '$if(draft-note)$\n  <p class="draft-note">$draft-note$</p>\n$endif$\n', 1)
open(p, "w", encoding="utf-8").write(t)
PY

# --- 3. Lua filter: scene breaks and no-indent first paragraphs ---------------
cat > "$WORK/book.lua" <<'LUA'
-- "***" (HorizontalRule) -> centered scene break; first paragraph after a
-- heading or scene break gets class "noindent".
function Pandoc(doc)
  local out, mark = {}, false
  for _, b in ipairs(doc.blocks) do
    if b.t == "HorizontalRule" then
      local stars = pandoc.Para({pandoc.Str("*"), pandoc.Space(), pandoc.Str("*"),
                                 pandoc.Space(), pandoc.Str("*")})
      table.insert(out, pandoc.Div({stars}, pandoc.Attr("", {"scene-break"})))
      mark = true
    elseif b.t == "Header" then
      table.insert(out, b); mark = true
    elseif b.t == "Para" and mark then
      table.insert(out, pandoc.Div({b}, pandoc.Attr("", {"noindent"}))); mark = false
    else
      table.insert(out, b); mark = false
    end
  end
  doc.blocks = out
  return doc
end
LUA

# --- 4. CSS: relative units only; no fonts, sizes or colors forced -----------
cat > "$WORK/book.css" <<'CSS'
body { margin: 0; padding: 0; }
p { margin: 0; text-indent: 1.5em; orphans: 2; widows: 2; }
div.noindent p, .titlepage p, div.scene-break p { text-indent: 0; }
h1 {
  font-size: 1.5em; font-weight: normal; text-align: center;
  margin: 2.5em 0 1.75em 0; page-break-before: always; break-before: page;
  page-break-after: avoid; break-after: avoid;
}
div.scene-break { margin: 1em 0; page-break-inside: avoid; }
div.scene-break p { text-align: center; }
em, i { font-style: italic; }
section.titlepage { text-align: center; margin-top: 25%; }
section.titlepage h1 { font-size: 2em; margin: 0 0 0.5em 0; page-break-before: auto; break-before: auto; }
section.titlepage .subtitle { font-style: italic; margin: 0 0 2em 0; }
section.titlepage .author { font-size: 1.2em; margin: 0 0 3em 0; }
section.titlepage .draft-note { font-size: 0.85em; font-style: italic; }
nav#toc ol, nav#landmarks ol { list-style-type: none; padding: 0; }
nav#toc li { margin: 0.4em 0; }
nav#landmarks { display: none; }
CSS

# --- 5. Build ------------------------------------------------------------------
pandoc "$WORK/book.md" \
  --from=markdown+smart \
  --to=epub3 \
  --metadata-file="$WORK/meta.yaml" \
  --template="$WORK/template.html" \
  --css="$WORK/book.css" \
  --lua-filter="$WORK/book.lua" \
  --split-level=1 \
  --toc --toc-depth=1 \
  --epub-title-page=true \
  -o "$OUT"

echo "Wrote $OUT ($(wc -c < "$OUT" | tr -d ' ') bytes)"

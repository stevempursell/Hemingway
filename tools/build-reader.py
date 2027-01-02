#!/usr/bin/env python3
"""Build exports/reader/book.json for the annotation reader artifact.
Sources: approved-draft where it is current, other chapters highest draft-vN (read only)."""
import json, re, html, subprocess, datetime, pathlib
ROOT = pathlib.Path(__file__).resolve().parent.parent
NAMES = ["One","Two","Three","Four","Five","Six","Seven","Eight","Nine","Ten","Eleven","Twelve","Thirteen","Fourteen","Fifteen","Sixteen","Seventeen","Eighteen","Nineteen","Twenty"]
srcs = [("prologue","chapters/prologue/approved-draft.md","Prologue")]
for i,n in enumerate(NAMES,1):
    ch=f"chapter-{i:02d}"
    f = f"chapters/{ch}/approved-draft.md"
    n_max = max(int(m[1]) for p in (ROOT/"chapters"/ch).glob("draft-v*.md") if (m := re.fullmatch(r"draft-v(\d+)\.md", p.name)))
    meta = ROOT/f"chapters/{ch}/approved-draft.meta"
    locked = int(re.search(r"draft-v(\d+)\.md", meta.read_text())[1]) if meta.exists() else 0
    # a draft newer than the one locked as approved-draft is the current text
    if not (ROOT/f).exists() or n_max > locked:
        f = f"chapters/{ch}/draft-v{n_max}.md"
    srcs.append((ch,f,f"Chapter {n}"))
def inline(t):
    t = html.escape(t, quote=False)
    t = re.sub(r"\*\*(.+?)\*\*", r"<strong>\1</strong>", t)
    t = re.sub(r"(?<![\w*])\*(?!\s)(.+?)(?<!\s)\*(?![\w*])", r"<em>\1</em>", t)
    t = re.sub(r"(?<![\w_])_(?!\s)(.+?)(?<!\s)_(?![\w_])", r"<em>\1</em>", t)
    return t
book = {"title":"Vodyanoy's Rest","series":"Glubina, Book 1","author":"Steve Pursell",
        "built": datetime.date.today().isoformat(),
        "commit": subprocess.run(["git","-C",str(ROOT),"rev-parse","--short","HEAD"],capture_output=True,text=True).stdout.strip(),
        "chapters":[]}
for cid,f,label in srcs:
    raw=(ROOT/f).read_text(encoding="utf-8")
    raw=re.sub(r"(?m)^[ \t]*(\*[ \t]*){3}[ \t]*$", "\n\n***\n\n", raw)
    blocks=[b.strip() for b in re.split(r"\n\s*\n", raw) if b.strip()]
    sub=None; paras=[]
    for b in blocks:
        if b.startswith("# "): continue
        if b.startswith("## "): sub=b[3:].strip(); continue
        if re.fullmatch(r"(\*\s*){3}|-{3,}|_{3,}", b): paras.append({"k":"br"}); continue
        paras.append({"k":"p","h":inline(" ".join(l.strip() for l in b.splitlines()))})
    words=len(re.findall(r"\S+", re.sub(r"<[^>]+>","",(" ".join(p.get("h","") for p in paras)))))
    status = "approved for Draft" if "approved-draft" in f else f"draft v{re.search(r'draft-v([0-9]+)', f)[1]}, unapproved"
    book["chapters"].append({"id":cid,"label":label,"sub":sub,"src":f,"status":status,"words":words,"paras":paras})
out=ROOT/"exports/reader/book.json"
out.write_text(json.dumps(book,ensure_ascii=False,separators=(",",":")),encoding="utf-8")
for c in book["chapters"]: print(c["id"],c["words"],len(c["paras"]),c["status"])
print(out, out.stat().st_size)

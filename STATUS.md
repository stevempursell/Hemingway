# STATUS

**Updated:** 2026-12-18 · **Working branch:** `Hemingway-Glubina-Draft`

- **Book stage:** First draft. Chapters are approved for **Draft** one at a time. Each chapter's deferred notes collect in `chapters/<ch>/notes/` for the end-of-draft revision (CM12).
- **Draft-approved chapters:** **Prologue, "The White Vein"** (`chapters/prologue/approved-draft.md`, 5,117 words); **Chapter 1** (`chapters/chapter-01/approved-draft.md`, 4,071 words; locked 2026-12-18 after AL3, AL4 and item 10). First-draft manuscript: `manuscript/book1-draft-approved-20261218-052708.md` (9,188 words).
- **Final-approved chapters:** none.
- **Chapters 2–10:** drafted straight through (B2) from `editorial/arc-plan-ch02-10.md` and per-chapter `outline.md` files.
  - Independent editorial reviews of **Ch. 2–4, 5–7 and 8–10** are done, with all fixes applied in place (one commit each, logged in each chapter's notes).
  - Word counts (tools/wordcount.sh, draft-v1):
    | Ch. | Words |
    |---|---|
    | 2 | 3,725 |
    | 3 | 3,386 |
    | 4 | 3,612 |
    | 5 | 3,431 |
    | 6 | 4,434 |
    | 7 | 3,702 |
    | 8 | 3,974 |
    | 9 | 3,650 |
    | 10 | 3,192 |
  - **None are approved.** Each waits for the author's read.

## Reading copies (2026-12-18)
- **EPUB:** `exports/vodyanoys-rest-draft-2026-12-18.epub` (prologue–Ch. 10, EPUBCheck clean). Rebuild: `bash tools/build-epub.sh`.
- **Annotation reader artifact:** slug `b1c42444-b585-4fb7-a29f-901122091d67` (private). The author's highlights, notes and suggested edits sync to its db collection `notes`; read them with the artifacts `db_list` tool. Each note has ch, src, build, sp/so/ep/eo (paragraph index and character offsets), quote, kind (hl/note/edit), note, repl. Rebuild data: `python3 tools/build-reader.py`, then republish `exports/reader/index.html` + `book.json` to that slug.
- **When the author says "pull my reader notes":** file them as deferred notes (approved chapters) or as a revision list (draft chapters). Don't act on them without his go-ahead.
- **Working branch:** all work is on `Hemingway-Glubina-Draft`, not `main`.

## Waiting on the author
1. Ch. 2–10: his read. The invented cast and layout in `editorial/arc-plan-ch02-10.md` are proposed, not canon. These include Dilya, Pasha, Bortnik, Gleb, Galina, the Kitchen, the Bell, the north-gallery sluice gates and the Bathtub.
2. **Story questions for Ch. 11+:** O7 (clear the slab) and O8 (tether) were answered 2026-12-18. O6 (Pasha's fate) is deferred: ask at the Ch. 11 plan. O9 (who goes into the gallery with Zamir) is open: ask at the Ch. 11 plan.
3. Standing open items: C2, C3, O3, O4 (`editorial/open-decisions.md`).

## Next planned action
Wait for the author's read of Ch. 2–10 (approve for Draft, or notes). When he asks for Ch. 11, run `plan-chapter chapter-11` and put O6 and O9 to him in the plan's question cards.

# Session Log

## 2026-10-14 — Session 1: System setup

**Done**
- Searched local disk (nothing relevant) and Google Drive (`Glubina` folder plus older writing).
- Ingested canon into `source/` with provenance and a precedence order (`source/INDEX.md`).
- Ingested five writing samples; excluded AI-generated docs from voice evidence.
- Held the existing Google Doc prologue (1,721 words, Parts I–II only) as an unconfirmed-authorship reference.
- Created CLAUDE.md, 9 workflow skills, protection tooling (approve, assemble, wordcount, pre-commit hook, settings deny rules).
- Wrote the voice profile v1, narrative principles, continuity ledger baseline, feedback record, and open decisions.
- Wrote the prologue plan v1 for approval.
- Linked the local repo to `origin` (github.com/stevempursell/Hemingway, private), based on its initial README commit.

**Not done / incomplete**
- No poetry found. Voice profile lacks third-person prose evidence.
- Nothing pushed to GitHub (awaiting the author's OK).
- No prose drafted (by design: awaiting plan approval).

## 2026-10-14 — Session 1 (continued): Prologue plan approved; draft v1

**Done**
- Author answers recorded: P1 (gdoc is AI-written), P2 (sample lines are illustrations), P5 (scar ambiguous), plus guided-Q&A answers P3, P4, P6, P8–P11. Plan approved.
- Feedback recorded: guided Q&A preferred; don't ask about minutiae; **specified details are not obligations**. Principles and skills updated.
- Push authorized and done after each step.
- Drafted the prologue in 3 scene files, assembled `draft-v1.md` (5,844 words, verified head and tail), wrote notes and editorial review v1.

**Not done / honest flags**
- Draft is 15% over target.
- The review found 6 echoes of the rejected AI draft (4 dialogue lines, 2 images). Not fixed yet. They need the author's go-ahead for v2.
- The review ran in the same context as drafting (limited independence). Mechanical checks were used to compensate.

## 2026-10-14 — Session 1 (continued): Prologue v2

- Author on v1: bad hook; the science needs "a course on meteorology"; it must be accessible yet accurate; agrees with the editorial plan. Supplied opening lines and the "Safe" gag. Ruled that **lines he gives may be used** ("don't leave good writing on the floor"). Rules, skills, and memory updated.
- Wrote `revision-plan-v2.md` and drafted v2 in 3 scenes: 5,161 words, verified. The 6 AI echoes are gone (mechanical check). Editorial review v2 done.
- Open: his review of v2; whether "Safe" has a later payoff.

## 2026-10-14 — Session 1 (continued): Prologue v3

- Author on v2: I stacked his two alternative map sketches ("can't use both"; "you should have realized that as writing"). Recorded as Universal: usable is not mandatory; choose among alternatives; check knowledge logic. Review skill and CLAUDE.md updated.
- v3: s01 rebuilt on the "Safe" version only, with a timeline fix. 5,099 words. Delta review written. s02 and s03 unchanged.

## 2026-10-14 — Session 1 (continued): Prologue v4

- Author on v3: the cake paragraph relocates the scene ("from the fence to inside the car"), and the numerology. Recorded as Universal (background stays in the room; specificity is chosen, not accumulated). RECURRING inventory pattern. Principles and review skill updated.
- v4: s01 background moved into the fence exchange, numbers stripped; one s03 two-number sentence fixed. 5,047 words.

## 2026-10-15 — Prologue v5

- Author caught an orphaned callback ("…gets her cake in one piece"). Added an orphan/first-mention check to the revise and review skills. v5 fixes both orphans (cake and grandmother).

## 2026-10-15 — Causal-model update

- Author brief: the Resonator supports Earth and is failing; Soviets are not the cause. Impact report, Q&A (CM6–CM9), new `series-causal-model.md`, beat plan `outline-v2.md` (awaiting review). No prose changed.

## 2026-10-15 — Editor pass on v5

- Full review written: `editorial-review-v5.md`. Strong overall; 1 orphan ("Khasanov thing with your hand"), B1 job beat unpaid, duplicate purified-water comparison, simile cluster in s03, 2 consistency nits. No changes made yet.
- 2026-10-16: applied all 5 review-v5 fixes in place (5 commits). 5192 words.
- 2026-10-16: author: fix orphans by cutting, not adding. Reverted review fixes #1 and #3 to deletions. Rule added to review/revise skills, principles, and memory. 5117 words.

## 2026-10-18 — Prologue approved for Draft

- Author: approve v5 for "Draft" of the book, with a cumulative per-chapter notes folder that is not addressed until the end. Added a two-tier approval (approve.sh draft tier, assemble.sh draft, permission rules, hook, CLAUDE.md, approve-chapter skill, session-start).
- Locked `chapters/prologue/approved-draft.md` (identical to v5, 5,117 words). Filed the author-supplied editorial assessment verbatim in `chapters/prologue/notes/` with an index (cross-references only; nothing acted on). Ledger updated with the prologue's established facts. CM12–CM13 recorded.
- 2026-10-18: Ch. 1 planned via guided Q&A (CH1-1–CH1-8 recorded). `chapters/chapter-01/outline.md` awaiting approval.
- 2026-10-19: author supplied the Ch. 1 waking scene (filed verbatim). Decisions CH1-9 (present tense for Anna), CH1-10 (Deka billets; the Yulaevs), CH1-11 (the notebook never names the station; Antonov died 6 years ago). Open T1 (Ben/Zamir tense). Plan v2 written.
- 2026-10-19: author raised the Bechdel test. Ch. 1 plan v2 amended in place: Eva at intake (CH1-13), Antonov touches 3→2 (CH1-14). Lesson recorded; plan-chapter check added.
- 2026-10-19: Ch. 1 plan approved ("Let's see the draft"). Drafted v1 in 4 scene files, 4,489 words; author text verbatim; editorial review v1 (5 small cuts proposed, none applied).
- 2026-10-19: author flagged staccato fragment runs as AI-sounding (the example was from his own snippet). Rule plus detector added. Swept Ch. 1 v1 in place (4 commits), author lines included and listed in notes. 4,513 words.

## 2026-12-17 — Session: Ch. 1 revision; Ch. 2–10 drafted

- Checked Drive and Claude history for newer Glubina material. Drive's newest file (2026-07-18) is already in the repo. The F: drive can't be reached from the cloud. The author chose a working branch, `Hemingway-Glubina-Draft` (created, pushed, now the working copy).
- Author decisions, recorded in canon-decisions as 2026-12-17:
  - B1: one revision pass on Ch. 1.
  - B2: Ch. 2–10 drafted straight through.
  - B3: 2,000–4,000 words per chapter; the beat sheets drive.
  - T1: present tense for all POVs.
  - C6: follow the grid.
  - C5a and C5b: Maya and Leena placement.
  - C8: plan from the one-line beats.
  - Z1: Zamir visited the prologue site and keeps it to himself.
- Ch. 1: pass-2 review fixes plus author lines AL1 and AL2 applied in place. 4,108 words. Not locked; awaiting "approve for Draft".
- Wrote `editorial/arc-plan-ch02-10.md` (timeline, layout, invented cast, crisis logic, restraint rules).
- Drafted Ch. 2–10, each with an outline, scene files, an assembled `draft-v1.md` and notes. Pattern checker run on every scene.
- Independent reviews of Ch. 2–4 and Ch. 5–7: all fixes applied in place, 49 commits.
  - Notable fixes: the data path (relay plus wire), the hydrophone continuity, a cut "Pasha's been drinking it for months" (healing plant), "it answered" changed to "it went off", the adit (steel arches and mesh), the phone lines, a vengeance hint removed from the legend, and the survey-mark paragraph cut (near O3).
- Ch. 8–10 independent review launched (see below).
- Ch. 8–10 independent review done. All fixes applied in place (25 commits including one Ch. 6 knock-on).
  - Notable fixes: the tape-measure logic, Pasha's air clock, the springs hydrology (the galleries took the springs' water), the remaining O3 hints removed, the sub's route left uncommitted, the listening-rig wiring, and the Ch. 9 to Ch. 10 timeline.
  - Final counts (draft-v1): Ch. 1 4,108; Ch. 2 3,725; Ch. 3 3,386; Ch. 4 3,612; Ch. 5 3,431; Ch. 6 4,434; Ch. 7 3,702; Ch. 8 3,974; Ch. 9 3,650; Ch. 10 3,192. Total 37,214.
- Open for the author: Ch. 1 approval (AL3, AL4, item 10); story questions O6–O9 for Ch. 11+.

## 2026-12-18 — Ch. 1 approved for Draft; O7/O8 answered

- Author cards: Ch. 1 "Apply all three, then approve"; Pasha "You decide later" (O6 deferred to the Ch. 11 plan); sub route "Clear the slab" (O7); sub comms "Tether" (O8).
- Applied AL3, AL4 and item 10 to Ch. 1 draft-v1 in place (three commits). 4,071 words.
- Locked `chapters/chapter-01/approved-draft.md` via `tools/approve.sh chapter-01 1 draft`. Verified: `cmp` identical, 4,071 words, last line read back. Opened `chapters/chapter-01/notes/` (no notes yet).
- Ledger: Ch. 1 facts added (status approved-draft), checked against the locked text. Canon decisions: 2026-12-18 section. Open decisions: O7 and O8 closed, O6 deferred.
- `tools/assemble.sh draft` produced `manuscript/book1-draft-approved-20261218-052708.md` (prologue plus Ch. 1, 9,188 words).
- Made `tools/*.sh` executable (approve.sh calls wordcount.sh directly).
- Next: wait for the author's read of Ch. 2–10. Ch. 11 planning only on his ask, with O6 and O9 asked in the plan cards.

## 2026-12-19 (continued session)
- First draft complete (Ch. 11–20 drafted and reviewed 2026-12-18).
- Length: the author chose "Add the prize only" (L1). Ch. 17 P1–P2 add Kefir's compass trace and Ben's reasoning about the prize.
- Whole-book pass: `editorial/whole-book-pass-2026-12-19.md`. Shulganite named (Ch. 17 P3, Ch. 18 P1). About 50 unapplied review fixes applied across Ch. 11–20. Total 77,119 words.
- Open: O11 (Anna's ending) card; "lethal to extract" reading; proposed project instructions.

## 2026-12-20 — Readability and consistency pass
- Author: "Do a pass for readability and consistency." Ch. 2–20 in place (32 commits), Prologue and Ch. 1 untouched. Report: `editorial/readability-consistency-pass-2026-12-20.md`. Ledger timeline row for Ch. 11–15 corrected. Reader and EPUB (2026-12-20) rebuilt. 79,190 words.

## 2026-12-24 — Reader-test revision plan
- Plan `editorial/revision-plan-reader-test-2026-12-24.md` drafted from the four-reader test, each complaint checked against the text. Author answered four cards (RT1–RT4): the notebook hides Anna's pages; healing clues left to the reader; Timur unmentioned after Ch. 3; fix list approved.
- 16 in-place fixes in Ch. 7, 9, 10, 11, 15, 16, 17, 19, 20 (one commit each), plus a delta review of the changed passages. Prologue and Ch. 1 untouched. 78,921 words. Reader and EPUB (2026-12-24) rebuilt.
- Waiting: his read of the changes; the optional veto line in Ch. 20 (not added).

## 2026-12-24 (later) — Round-two reader fixes
- Author's card: "Truck, pages and pulse interval" (RT5–RT7). Small in-place fixes in Ch. 3, 4, 11, 16, 19, 20. Prologue and Ch. 1 have no mention of the interval, so nothing there needed changing. Ruler scene and veto line left alone. Reader and EPUB (2026-12-24) rebuilt.

## 2026-12-24 (evening) — Round-three reader fixes
- Two approved line edits in Ch. 16 (RT8). Reader and EPUB (2026-12-24) rebuilt.

## 2026-12-28 — Ch. 11 tape on rock
- Author's note: the builder's tape is screwed to rock (Ch. 8, 10) but Ch. 11 marked "the wood". Changed to "the rock" in both places it occurred (AN1). Reader and EPUB (2026-12-28) rebuilt.

## 2027-01-01 — Thirty cold reads and the top three fixes
- Thirty AI reader profiles read the 2026-12-28 text; report linked in canon-decisions. Author's card: "Top three fixes".
- Applied in place: new short scene in Ch. 20 (CR1), speaker size and Anna's guess in Ch. 10 and 11 (CR2), 90 cuts of comparisons and stock gestures across Ch. 2–20 (CR3). Prologue and Ch. 1 untouched. Reader and EPUB (2027-01-01) rebuilt.
- Not applied: the report's other recommendations and its continuity list, including the speaker box (bolted to the sub in Ch. 11, left on the ledge in Ch. 14).

## 2027-01-01 (later) — Second reading of the revised draft
- Author: "Send to the same readers to see if they feel the score has improved or dropped." Mean 3.95 to 4.08; Ch. 20 engagement 7.70 to 8.40; all 30 preferred the new passages side by side. Report: https://claude.ai/artifact/LKoZQq8NZWdTntnTJFNaAu
- Applied in place, for his review in PR #5 (relayed go-ahead from the project chat, not his own words): Pasha's voice comparison restored and "coffee can" wording (Ch. 11), first reading taken from the step (Ch. 16), the boy matches Ch. 1 (Ch. 19). Reader and EPUB (2027-01-01) rebuilt. 79,011 words.

## 2027-01-02 — The slow stretches
- Author: "I keep hearing the book is slow. Let's handle that." Plan: `editorial/pacing-plan-2027-01-02.md`.
- Ch. 2, 11, 15, 16, 17 have a new draft v2; Ch. 3, 4, 7, 9, 10, 12, 18, 19 trimmed in place, one commit per edit. Cuts of restatement and repeated description; no event removed. Prologue and Ch. 1 untouched. 79,011 to 73,198 words.
- Delta check by the same writer, not an independent reader: every changed passage read back, scene breaks, first mentions of names, and the battery, kettle and gate-timing callbacks.
- `tools/build-reader.py` now takes each chapter's highest draft. Reader and EPUB (2027-01-02) rebuilt.

## 2027-01-02 (later) — Chapter 1
- Author: "You can change Ch 1 now." Ch. 1 draft v2: 4,071 to 3,311 words, plus one short addition at intake (proposed). `approved-draft.md` untouched; both build tools now prefer a draft newer than the locked one. Book total 72,438 words. Reader and EPUB rebuilt.

## 2027-01-02 (night) — New action scenes
- Author: "I'm thinking total length. We might need more action". Four scenes proposed; he chose 1, 2 and 3 (AS1–AS3).
- Drafted in place in Ch. 2, 14 and 19, with joins in Ch. 4 and 8. Independent review by a fresh reader; fixed the slab gap, dive gear, line trap, stalled car and timeline. 72,438 to 76,140 words. Reader and EPUB rebuilt.

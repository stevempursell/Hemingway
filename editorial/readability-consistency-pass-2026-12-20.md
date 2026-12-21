# Readability and consistency pass, 2026-12-20

Author request: "Do a pass for readability and consistency." Scope: Ch. 2–20 draft-v1, edited in place (one commit per fix, logged under "In-place edits — readability and consistency pass" in each chapter's notes). Prologue and Ch. 1 are locked (approved-draft) and were not touched. No `notes/` folders acted on. No new material added; every fix is a cut, a swap of a word or phrase, or a paragraph break.

## Method
1. Mechanical sweep over all 21 files: name and term spellings (Anna/Anya, Resonator, Shulganite, White Vein, cast names, titles), US spelling, scene-break formatting.
2. Full read of Ch. 2–20 against the continuity ledger and Prologue/Ch. 1, checking the calendar (Day 1 = Monday), who-was-where, and who-knows-what.

## What changed (32 commits)
- **Formatting (FMT2):** blank lines around `***` restored in Ch. 2–5 (8 breaks; lost again after the momentum edits).
- **Regression:** Ch. 4 R5 cut ("He's been drinking it for months", healing-plant restraint) had come back. Cut again.
- **Calendar:** Gleb arrives Day 1 (Ch. 2 "last week", Ch. 7 "before you came"); board "a week on Monday" from a Tuesday pointed at Day 22 (Ch. 5, now "on Monday"); Dilya's line-holding "this morning" (Ch. 11); Zamir's tape "two days" (Ch. 12); rescue team "three days late" (Ch. 15); wave two "three weeks" (Ch. 19); Zamir "left at dawn" (Ch. 10); "the night Zamir laid out the plan" (Ch. 17).
- **Who did what:** Seryozha's hand, not Timka's (Ch. 12 call; ledger had it wrong too); Ben's crew laid the VALLEY wire and Dilya's crew found the phones (Ch. 12); the Day 5 meeting was in the old hall (Ch. 15); Zamir heard the hum through Maya's headphones in the Kitchen (Ch. 15); Anna didn't see Ben on the night of the go (Ch. 19); the napkin had four readings, was in her jacket, and went in the bin (Ch. 16).
- **Small readability:** Tolstoy's red/yellow board box and a doubled "He shrugs." (Ch. 2); Tolstoy "it/his" (Ch. 8); "headphones on the plane" (Ch. 9); Maya's choir lines split from Anna's paragraph (Ch. 10); repeated "after the little pulse" (Ch. 14); "after eleven" made night (Ch. 17); "the shelf in Ufa" (Ch. 18); "reads them" for "the contract" (Ch. 20).

## Delta review
Each change re-read in context. Orphan check: no change removes an introduction; the Ch. 16 napkin line now agrees with Ch. 1 and Ch. 4. No new numbers, no new details, nothing that touches the causal model. Word count before 79,188, after 79,190 (tools/wordcount.sh, all chapters).

## Noticed, left alone (author's call, not bugs)
- Ch. 5: Maya calls the structure "a resonator", lowercase, the day it's found. It reads as a deliberate echo of the series' term; cut it if you'd rather the word stay unspoken in Book 1.
- Ch. 20: the hum "twelve seconds in eleven minutes" counts from 11:00, while the same paragraph starts the drift at 10:59 (11 s). Within the prose's "near enough"; flagging only.

Ledger: Ch. 11–15 timeline row corrected to the text (go at dusk Day 14; Maya 05:52 Day 15; convoy Day 16), matching the arc plan.

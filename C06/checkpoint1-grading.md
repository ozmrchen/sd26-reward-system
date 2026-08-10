# Checkpoint 1 — C6 Skill-Code Labelling — Grading

**Prince · commit `01d426f` · graded 2026-08-11 · branch `checkpoint1`**

## How to use this branch

- **Do not merge it.** This branch carries feedback only. Everything you build goes on
  `main`, in your own commits — your history is part of your authenticity evidence.
- There are no in-code `FB[...]` comments in your repo, because there is no code of
  yours to comment on yet. That is the whole finding.

## Score

| | |
|---|---|
| Cells claimed (34 codes × 3 features) | **0 / 102** |
| Labels in the repo | 0 |
| Code authored by you | 0 lines — the repo contains the Club Ladder course scaffold, unmodified |

There is nothing dishonest here — you have not claimed anything that isn't yours.
But the checkpoint's job is to snapshot a labelled codebase, and there is no codebase
yet. Every day without code is a day the other two students' gap grows.

## What earned genuine credit

- **Your features document is the most rigorous in the class.** All fifteen US/FR/NFR
  citations were verified against your SRS — every one exists, quoted almost verbatim.
  Your traceability habit is exactly what the SAT wants. It now needs something to
  trace *to*.
- **Starting from the Club Ladder scaffold is a sensible choice** — its own README
  suggests forking it into a class reward system, and its structure maps onto your
  design: `sort_teams()` is your leaderboard's shape, the points label is your stats
  display, `_on_result_recorded()` is your award-points shape. **Map, don't copy:**
  every file you touch should end the week with your rename, your fields, your rules.

## The build order that earns the most, mapped to codes

Work in this order and label as you go — every step is code that is unarguably yours:

1. **Rename the domain: teams → students.** Your own data model (name, points,
   history) in place of teams/wins/losses, and your own choice of storage — keep XML or
   argue for something else *in a written why*. Earns C613–C615, C635/C636, C644,
   and C629/C638/**C645** if you write the whys as you decide, not after.
2. **Award and edit points** (your Feature 2, FR1.1/FR2.1): teacher UI, update, save.
   Earns C621–C628, C641–C643, C627/C633 — the whole 3–4 band plus functions.
3. **The leaderboard sort** (Feature 3, FR2.2): modify `sort_teams()` into *your*
   ranking — ties? equal points? Earns C632, and the tie-break decision is a written
   why.
4. **Reward redemption** — promote it into your features; it is the strongest logic
   your SRS contains (FR3.1–FR3.3, NFR3.2): check balance → deduct → **refuse when
   short**. Validation, state change and a real failure branch: this is where the 7–10
   band and C7-3's best evidence live.
5. **A settings autoload** gives you honest C631/C634 — nothing in the scaffold does.

Your SRS also needs two small fixes flagged earlier: FR1.1/FR1.2 are filed under US1
(a student story) but are teacher actions — your own features doc already regroups
them correctly under US2; make the SRS agree. And restore the deleted clause in US1
(*"e.g. answering questions and speaking Chinese"*) — it is the only place your SRS
says what earns a point, which is the first thing your code has to decide.

## The deadline reality

Checkpoint scores are re-taken after the improvement window. For Nathan and Steven
that means relabelling and refining. For you it means **existing**. Step 1 plus step 2,
labelled with whys, would already put you near 30/102 — with every cell owned, which
is more than a bigger number that isn't. Bring your AI, log it in the disclosure log,
and commit small and often: your git history is the evidence that the work happened.

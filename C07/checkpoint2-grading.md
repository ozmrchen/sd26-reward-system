# Prince — C07 checkpoint feedback — 2026-08-14

**Commit graded: `946a758` (today's push) · branch `checkpoint2` · graded against the C07-Reference-Godot pages**

## How to use this branch

- **Do not merge it.** Same rules as `checkpoint1` and `checkpoint-c06`: read this
  doc, make every fix on `main` in your own commits.
- This branch grades **C7 codes only** (naming · internal documentation ·
  validation). Your C6 grading lives on `checkpoint-c06` and is unchanged.

## Score

| | |
|---|---|
| Cells claimed (21 codes × 3 features) | **4 / 63** |
| Confirmed | 2 |
| Short | 2 |
| **Provisional standing** | **≈ 2 / 63** |
| Quick wins available (see below) | → **~12** without writing new code |

## The headline: you own the most-cited code in the reference — and claimed almost none of it

Your project is built from club-ladder, which is legitimate — the brief says so,
and the checkpoint applies no ownership discount. Here's what that means in
practice: **the C07 reference pages quote club-ladder by name eleven times.** The
exact lines the standard holds up as models for C722, C723, C732, C734, C742,
C743, C744 and C753 are sitting in your files right now, unlabelled. Labelling
what you already have is the fastest ten cells available to any student in the
class.

Two of your four labels don't survive checking, and both fail the same way: **the
comment describes the reward system you intend, but the code is still the
football ladder you started from.** C712 claims "Calculate student scores and
rank them to award prizes" — the program adds *teams* and records *wins, draws
and losses*. C713 lists a `ZoneSpinBox` and a `TopUpField` — those are the Myki
example's controls, copied from the reference page; your scenes contain neither.
The marker opens the scene tree and checks. The adaptation that makes those
sentences true is also your biggest naming opportunity — next actions, item 2.

One discipline note: the checkpoint sheet has **three boxes per code**
(`a`/`b`/`c`, one per nominated feature). None of your labels carries a suffix.
Decide your nominated features and suffix every label.

## Verdicts

| Code | Skill | Verdict | Student's line (file:line) | What's missing |
|---|---|---|---|---|
| C711 | identifies naming conventions | **EARNED** | "variables and functions snake_case; constants UPPER_SNAKE_CASE; classes and nodes PascalCase; signals snake_case, past tense" (app.gd:1–3) | — and the project genuinely follows it throughout |
| C712 | identifies functioning | **SHORT** | "Chinese reward system: Calculate student scores and rank them to award prizes." (app.gd:4) | the standard asks for "a true sentence about *your* program's purpose" — the submitted program manages teams and win/draw/loss results. The sentence becomes true the moment you do the adaptation; until then it describes a program that doesn't exist yet |
| C713 | identifies input data | **SHORT** | "points — ZoneSpinBox (SpinBox) / ranking — TopUpField (LineEdit)" (app.gd:5–8) | those controls are from the reference page's Myki example — they aren't in your scenes. List *your* inputs: the name typed into `NameField` (free text), the Win/Draw/Loss/Remove button presses, and the XML season file read at startup |
| C721 | applies naming to variables | **EARNED** | `@onready var message_label: Label = %MessageLabel` (app.gd:34) | — descriptive snake_case holds across every file (put a space before the label) |

## Unclaimed evidence — label these for free marks

The reference pages quote these exact lines as the standard. They are in your files:

- app.gd:11–12 "The rules. Loads the season, records results, adds and removes
  teams, and saves after every change." → **C722** — the reference's own header-
  comment example.
- app.gd:123–127 `strip_edges()` then `if team_name == "":` with "Type a team name
  first." → **C723** — the reference's own existence-check example, message and all.
- ladder.gd:19 "Throw away the old rows and build one row per team, in ladder
  order." → **C732** — the reference's own describes-functionality example.
- app.gd:14–25 (what `starting_season` and `save_path` store and why) and
  team_row.gd:21–22 "The team this row is showing." → **C733**.
- ladder.gd:34 / team_row.gd:40–41 "add_child() first so the @onready labels
  exist, then fill it in" → **C734** — the reference's lesson-learned pattern.
- app.gd:65–67 "Every change goes through here, so there is exactly one place that
  could forget to save…" → **C742** — the reference's own explains example.
- team.gd:25–26 "Games played is worked out, not stored. If we stored it as well
  we would have two places to keep in step…" → **C743** — likewise.
- team.gd:31–36 "what a win is worth is the competition's rule, not the team's.
  So the caller hands the rule in." → **C744** — likewise.
- Interface controls (`NameField`, `AddButton`, `MessageLabel`, `WarningLabel`,
  `WinButton`…) → **C731**; `class_name Ladder / Season / Team / TeamRow` and
  verb-named functions (`load_season`, `add_team`, `sort_teams`) → **C741**. The
  scene tree passes the audit as it stands.

## Verb-ladder check (C7-2) and combination check (C7-3)

- **Ladder:** the documentation across all five scripts sits at *explain* — real
  whys, alternatives named. But it is inherited writing. The checkpoint accepts
  it; **Part B does not** — you will rewrite the picked feature's documentation
  from scratch, on a stripped copy, from memory. Every label you add is a
  sentence you must be able to reproduce. Practise accordingly.
- **Combination:** only existence checking exists. There is **no type check
  anywhere** — season.gd:54–56 runs `int()` straight over the XML attributes, so
  `wins="banana"` silently becomes 0 — and **no range check** — `wins="-5"` loads
  happily. C724, C725, C735, C745 and C753 are all honest gaps needing code, not
  labels.

## Top 3 next actions (biggest marks for least work)

1. **Label what you already have** — the ten codes listed above, suffixed by
   feature, using the README lookup table. Roughly +10 cells without writing a
   line of code.
2. **Do the adaptation — it's the SAT build and the marks at once.** Rename the
   domain via the editor's right-click → Rename so references stay safe: `Team` →
   `Student`, wins/draws/losses → whatever your reward model actually records,
   `season` → class list. That single job makes C712 and C713 true, is itself
   naming-convention evidence across every element kind (C751 territory), and
   each "renamed X to match the reward domain" commit is C734 maintenance
   evidence. Then rewrite C713 to list the inputs your scenes really have.
3. **Write your own validation.** `is_valid_int()` before every `int()` on the
   XML attributes (C724), reject negatives on load (C725) — that's C735/C745 with
   what you already have at C723. Then replace the wins-equals-losses rule: your
   totals_warning comment already tells you "work out the rules for YOUR data —
   they are not these." What must be true across your reward data? Write that
   rule in a comment and enforce it on screen → **C753** ✍️.

*Advisory only — marks are awarded live in Part B of the Live Coding Validation,
on a comment-stripped copy of one feature: naming audit, documentation from
scratch, input validation with a test run showing a check fire. For code built
from a studied project, Part B is where ownership is demonstrated — the writing
and the checks must come from you, live.*

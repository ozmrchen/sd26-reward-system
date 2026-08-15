# Prince Wang — C07 checkpoint feedback — 2026-08-16

**Graded at `946a758`** (merge of `7ca2712` "update", authored 2026-08-14 15:04 +1000)
· **branch `checkpoint-c07`** · **date 2026-08-16** · graded under the **accept-all
policy**: the artefact is judged exactly as submitted, with no ownership or AI discounts
and no speculation about authorship. Building on the studied projects is legitimate and
carries no penalty here. Authenticity is tested only in Part B of the supervised Live
Coding Validation.

**Score: 4 labels across 4 codes → 2 EARNED + 2 SHORT + 0 NOT FOUND.
Formal cells claimed: 0/63** — no label carries an `a`/`b`/`c` suffix, so no label maps
to a nominated feature and no cell on the checkpoint sheet can be filled.

A permissive sweep (`# C7`, `#C7`, `##C7`, spaced or not, any suffix, inline or on its
own line) across all five `.gd` files, both `.tscn` files, `project.godot` and the
markdown returns **exactly four hits, all in `scripts/app.gd`**. The count is real.

> **Read this first — what actually changed since C06.**
> `git diff 2c94373 946a758` is **nine lines in one file**: the eight-line C7 header
> block at the top of `app.gd`, plus `# C721` appended to line 34. Everything else in
> this snapshot — every script, every scene, the data model — is the same artefact
> graded at C06 on 2026-08-12. No new feature, no new function, no new validation, and
> still no student, no points and no reward redemption anywhere in the code.
>
> **The headline of this report is not the four labels. It is the twenty-four label
> sites already sitting in the repo, written, running, and unclaimed** — including
> verbatim explain-grade (7–8) prose at seven separate places. He has claimed the bottom
> rung of a ladder he is already standing near the top of. The sweep below is where the
> marks are.

---

## Verdicts

All four claims, in file order. Every EARNED verdict quotes the student's actual line.

| Code | Skill | Verdict | Student's line (file:line) | What's missing |
|---|---|---|---|---|
| C711 | identifies naming conventions | **EARNED** | `# C711 — naming conventions in this project:` / `# variables and functions snake_case; constants UPPER_SNAKE_CASE;` / `# classes and nodes PascalCase; signals snake_case, past tense` — app.gd:1–3 | — The standard is "the convention written down where the marker can find it", and it is, at the top of the main script. It is also **true of the project**: `team_name`/`total_wins` snake_case, `Season`/`Team`/`Ladder`/`TeamRow` PascalCase, `TitleLabel`/`AddButton` PascalCase nodes, `result_recorded`/`remove_requested` past-tense signals. *(One clause is vacuous: there is no `const` anywhere in the project, so the UPPER_SNAKE_CASE rule has zero instances. Action 3 below fixes that with the same three lines that earn C735.)* |
| C712 ✍️ | identifies functioning | **SHORT** | `## C712 — Chinese reward system: Calculate student scores and rank them to award prizes.` — app.gd:4 | A sentence that is **true of this code**. The Earns-the-tick line is "a true sentence about *your* program's purpose" — and the file it heads loads a season, records win/draw/loss for teams, orders them and saves XML. There is no student, no score and no prize in the artefact. Half of it holds (`Team.points()` calculates, `Ladder.sort_teams()` ranks); the other half describes software that does not exist yet. **The nearest tick in the set — one line flips it.** |
| C713 | identifies input data for validation | **SHORT** | `# C713 — inputs to validate in this feature:` / `# student name — NameField (LineEdit), free text` / `# points — ZoneSpinBox (SpinBox), whole number` / `# ranking — TopUpField (LineEdit), whole number` — app.gd:5–8 | Inputs that **exist in his scene**. The standard is "every user-facing input of the picked feature named". `main.tscn` contains one input control: `NameField` (LineEdit). There is no `ZoneSpinBox` and no `TopUpField` — those two are the Myki reference page's example controls. *(The left-hand column — student name, points, ranking — is the right list for a reward system. It is a good **build spec**; it is not yet a true statement about the scene. See action 3.)* |
| C721 | applies naming to variables | **EARNED** | `@onready var message_label: Label = %MessageLabel# C721` — app.gd:34 | — Descriptive `snake_case`, type visible, and the audit holds across the project: `starting_season`, `save_path`, `points_for_win`, `total_wins`, `raw_name`, `shown_team`, `row_scene`, `a_points`. No single-letter names on data, no magic numbers left bare. **The corner to name:** `a` and `b` in `ladder.gd:55` and `ladder.gd:65–72` are single-letter parameters. They are idiomatic for a sort comparator and do not cap a 3–4 claim, but they are the one thing standing between him and C751, and the naming audit will ask about them. **Format:** `%MessageLabel# C721` has no space before the `#` — same class of slip as `#C628` at C06. Valid GDScript, but a `# C7` sweep with a space in the pattern misses it. |

**Codes never claimed (17 of 21):** C722, C723, C724, C725, C731, C732, C733, C734,
C735, C741, C742, C743, C744, C745, C751, C752, C753.

**Nothing has been over-claimed.** No label points at code that does not exist — the two
SHORTs are both "the prose is not true of this artefact yet", not "the code is missing".

---

## Unclaimed evidence — label these for free marks

Everything below **already exists and runs** in the submitted artefact. Under the
accept-all policy it is his to claim. At validation he must be able to find and defend
each one without notes — so read them, don't just paste labels.

### C7-2 — internal documentation (40% of the criterion, currently 0 earned)

Seven codes, three sites each, all prose already written. **This is the single largest
block of unclaimed marks in the project.**

**Outline (3–4) — C722, header comments:**

- `scripts/app.gd:11` — `## The rules. Loads the season, records results, adds and removes teams, and saves after every change.` → add `# C722a`
- `scripts/season.gd:4` — `## A competition: a title, and the teams playing in it…` → add `# C722b`
- `scripts/ladder.gd:4` — `## Shows the teams in order, best first…` → add `# C722c`
  *(`team.gd:4` and `team_row.gd:4` are two more if he wants spares.)*
- **To complete these against the definition** (*name, purpose, author and date*), add one
  line to each: `## app.gd — Chinese reward system · Author: Prince Wang · Updated: 2026-08-16`

**Describe (5–6) — C732 functionality, C733 data, C734 maintenance:**

- `scripts/ladder.gd:19` — `## Throw away the old rows and build one row per team, in ladder order.` → `# C732a` *(this is the reference page's own C732 example, sitting in his repo)*
- `scripts/app.gd:140` — `## Delete the saved copy and start the season again from the project's file.` → `# C732b`
- `scripts/season.gd:24` — `## Read a season from an XML file. If anything is wrong we push an error and return an empty Season…` → `# C732c`
- `scripts/app.gd:16` — `## Where the user's own copy is kept. "user://" is a folder Godot sets aside for saved data…` → `# C733a`
- `scripts/team_row.gd:21` — `## The team this row is showing.` on `var team: Team = null` → `# C733b`
- `scripts/app.gd:14` — `## The season the project ships with, used the first time the app is opened.` → `# C733c`
- `scripts/season.gd:93` — `## The & has to be replaced FIRST - do it later and we would go back and mangle the & in the replacements we had just added.` → `# C734a` *(the strongest maintenance comment in the repo: a recorded bug)*
- `scripts/ladder.gd:34` — `# add_child() first so the row's @onready labels exist, then fill it in.` → `# C734b` *(the reference page's own C734 example)*
- `scripts/season.gd:84` — `## Real files are often missing things; assuming they are not is how programs crash on somebody else's data.` → `# C734c`

**Explain (7–8) — C742 functionality, C743 data, C744 code structures:**

- `scripts/app.gd:65` — `## Every change goes through here, so there is exactly one place that could forget to save - rather than one place per button…` → `# C742a` *(verbatim the reference page's C742 model)*
- `scripts/ladder.gd:21` — `## Rebuilding every row after every change is more work than editing the one row that altered, but it is far simpler to get right…` → `# C742b` *(names the rejected alternative — the move that separates 7–8 from 5–6)*
- `scripts/ladder.gd:59` — `## Without those tie-breakers, level teams would swap places at random every time the ladder was rebuilt.` → `# C742c`
- `scripts/team.gd:25` — `## Games played is worked out, not stored. If we stored it as well we would have two places to keep in step, and one day they would disagree.` → `# C743a` *(verbatim the reference page's C743 model)*
- `scripts/app.gd:23` — `## These two lines are the ONLY place the scoring rule is stored. Nothing keeps a copy…` → `# C743b`
- `scripts/season.gd:14` — `## Every value is an ATTRIBUTE… attributes are far easier to read back… nested tags would mean tracking which tag you are inside` → `# C743c` **(the C6→C7 synergy line: this is the same passage flagged at C06 as unclaimed explain-grade C658 reasoning. One comment, marks on both criteria.)**
- `scripts/team.gd:31` — `## Points are worked out too, but a Team cannot do it alone… So the caller hands the rule in. ## The alternative is to keep a copy of the rule on every team…` → `# C744a` *(the reference page's C744 model, plus an extra paragraph weighing the alternative)*
- `scripts/ladder.gd:47` — `## sort_custom() wants something it can call with two teams, but _is_higher() needs the scoring rule as well. The little "func(a, b)" below is a function with no name…` → `# C744b`
- `scripts/team_row.gd:6` — `## The row SHOWS a team and REPORTS button presses - it never changes the team's numbers itself… It simply announces "Win was pressed"… and leaves App to decide.` → `# C744c`

**C752 (9–10) is not yet claimable, and the gaps are specific:** the data model itself
is undocumented — `scripts/team.gd:12–15` (`team_name`, `wins`, `draws`, `losses`, the
four fields the whole app is built on) and `scripts/season.gd:20–21` (`title`, `teams`)
carry no comment at all. Nor do any of the signal handlers (`app.gd:100`, `106`, `112`,
`116`; `ladder.gd:75`, `79`; `team_row.gd:58`–`71`), `ladder.gd:41` `clear()`, or
`team.gd:18` `_init()`. *Explains **ALL**, clear and concise* means no gaps. Closing
those is about fifteen one-line comments.

### C7-1 — naming conventions (25%, currently 1 of 5 codes claimed)

- `scripts/app.gd:41` — `%AddButton.pressed.connect(_on_add_pressed)` earns **C731** — add `# C731a — controls named purpose + type: AddButton, NameField, TitleLabel, MessageLabel, WarningLabel, ResetButton`. His scenes contain **zero Godot defaults** — no `Button1`, no `Label2` — across 22 named nodes in `main.tscn` and 12 in `scenes/team_row.tscn`. Four of them (`NameField`, `AddButton`, `TitleLabel`, `WarningLabel`) are the reference page's own worked example. This is an outright tick going unclaimed.
- `scripts/app.gd:122` — `func add_team(raw_name: String) -> void:` earns **C741** — add `# C741a — verb-phrase function names (add_team, load_season, sort_teams, totals_warning) and PascalCase class nouns (Team, Season, Ladder, TeamRow)`. Every function in the project is a verb phrase and every class a noun; `scripts/team.gd:1` `class_name Team` is a second site for the `b` cell.
- **C751 is two renames away.** `scripts/ladder.gd:13–14` — `signal result_recorded(team: Team, result: String)` / `signal remove_requested(team: Team)` are snake_case past tense, the reference page's exact C751 example; files (`team_row.gd`, `season.gd`) and scenes (`main.tscn`, `team_row.tscn`) are snake_case throughout. The **only** inconsistent corner in the whole project is `a`/`b` at `ladder.gd:55` and `ladder.gd:65–72`. Rename them `team_a`/`team_b` and the convention holds on every named element — then label `# C751a` on the signals.

### C7-3 — validation (35%, currently 0 checks claimed)

- `scripts/app.gd:125` — `if team_name == "":` with `message_label.text = "Type a team name first."` earns **C723** — add `# C723a — existence: nothing entered`. This is the reference page's own C723 example, verbatim, complete with `strip_edges()` on the line above (`app.gd:123`) and an error message that says what to do rather than "invalid". It fires on a real input and he can demonstrate it. *(It currently carries `# C626` from the C6 round — both labels can sit on the line.)*
- `scripts/season.gd:50` — `if team_name == "": continue  # a team with no name is not worth keeping` is an existence check on **incoming records**, and is the direct analogue of the `deck.gd` completeness pattern the C753 page cites — add `# C723b`, and keep it in mind for C753.
- `scripts/season.gd:29` — `if not FileAccess.file_exists(path):` and `scripts/season.gd:78` — `if file == null:` are two more existence guards, both reachable.
- **The reasonableness prose for C753 is already written and running.** `scripts/app.gd:78–97` — the `## Which rules does your data have to obey? … one team's win is always another team's loss, so those two totals have to match.` block above `totals_warning()` is the reference page's own C753 model, working on screen via `warning_label`. **But do not label it as it stands:** the same block ends `## Work out the rules for YOUR data, though - they are not these.` His own comment says the rule does not apply to his project. Replacing that paragraph with his own rule — *"points awarded can never be negative"*, or *"a student's total must equal the sum of their individual awards"* — converts the scaffold's instruction into his ✍️ evidence and clears the leftover TODO out of the submitted code at the same time.

**Genuinely absent — cannot be labelled, must be built:** **C725** (no range check exists
anywhere in the project), **C724** (nothing type-checks a user input; the closest is
`season.gd:42` `if parser.get_node_type() != XMLParser.NODE_ELEMENT:`, which tests the
structure of a parsed node and is arguable at best — do not rely on it),
**C735**/**C745**/**C753** (all combination codes, gated behind the above), **C752**
(gated behind the documentation gaps listed above).

---

## Verb-ladder check (C7-2) and combination check (C7-3)

### C7-2 — the verb ladder

*Identifies* → *outlines* → *describes* → *explains*. **One C7-2 code is claimed, at the
bottom rung, and it is SHORT.**

| Rung | Verb | Claimed | Actually present in the repo |
|---|---|---|---|
| 1–2 | identifies | **C712 — SHORT** (app.gd:4, sentence not true of the code) | five file headers naming what each script does |
| 3–4 | outlines | not claimed | **5 sites** — app.gd:11, season.gd:4, ladder.gd:4, team.gd:4, team_row.gd:4 |
| 5–6 | describes | not claimed | **8 sites** functionality, **4** data, **4** maintenance |
| 7–8 | explains | not claimed | **7 sites**, several naming the rejected alternative outright |
| 9–10 | explains all, clear and concise | not claimed | **not reachable yet** — data model and all handlers undocumented |

The whole 40% indicator currently rests on one 1–2 level claim that has not earned. The
prose that would carry it to 7–8 is already in the files. **This is a labelling job, not
a writing job** — with one exception: the C712 sentence has to be rewritten to match the
code, and the C753 reasonableness rule has to be rewritten to match his data.

**Clarity qualifier:** where the prose exists it is genuinely *clear and concise* — no
code-echoing noise, no `# add 1 to age`. Once the gaps are closed, the 9–10 qualifier is
within reach on documentation. The gaps are the only thing capping it.

### C7-3 — the combination codes

| Code | Needs | Status |
|---|---|---|
| C723 existence | one check on a real input | **present, unclaimed** — app.gd:125, season.gd:50, season.gd:29, season.gd:78 |
| C724 type | a check before converting | **absent on user input** — `int(_attribute(…, "0"))` at season.gd:54–56 converts without checking, which is the pattern the page warns against |
| C725 range | a value tested against limits | **absent everywhere** |
| C735 two checks working | existence + one more | **not claimable** — one range check away |
| C745 all three | existence + type + range | **not claimable** |
| C753 ✍️ all inputs + completeness + reasonableness | the lot, plus the rule written down | **the ✍️ half is written; "all inputs" fails** |

**No dead validation.** Every guard in the project is reachable and demonstrable —
`app.gd:125` fires on an empty box, `season.gd:29` fires on first run, `season.gd:50`
fires on a nameless `<team>` record. He can prove each one fires, which is exactly what
Part B asks for.

**The structural problem behind C724/C725:** his app has **one** user-facing input, and
it is free text that is never converted to a number — so type and range checks have
nowhere to live. The points-entry field his own C713 list already promises is what
unlocks the top two-thirds of this indicator.

---

## Top 3 next actions (biggest marks for least work)

1. **Claim the twenty-one C7-2 sites listed above — one sitting, no new code, 40% of the
   criterion.** C7-2 is the heaviest indicator and every one of its nine codes is ✍️;
   it currently stands at zero earned while seven explain-grade (7–8) passages sit
   unlabelled in the repo. Work down the list: `# C722a/b/c` on three headers,
   `# C732a/b/c`, `# C733a/b/c`, `# C734a/b/c`, `# C742a/b/c`, `# C743a/b/c`,
   `# C744a/b/c`. **In the same pass, fix C712** — one line, from *"Calculate student
   scores and rank them to award prizes"* to something true of the file, e.g.
   `## C712a — Chinese reward system: records results for each team, ranks them on the
   ladder and saves after every change.` Read each passage as you label it; at
   validation you defend it without notes.

2. **Suffix every label `a` and claim the C7-1 free ticks — the formal count is 0/63 on a
   missing letter.** Four labels with no suffix map to no feature and fill no cell, and
   two of them already read correctly. Nominate the feature first (*add-a-team* is the
   only complete one that exists), then: suffix all four; add `# C731a` at app.gd:41 and
   `# C741a` at app.gd:122; rename `a`/`b` → `team_a`/`team_b` at ladder.gd:55 and
   ladder.gd:65–72 and label `# C751a` on the signals at ladder.gd:13; put a space in
   `%MessageLabel# C721`; and rewrite the C713 list to the controls that actually exist
   in `main.tscn`. **That is the whole 25% naming indicator for three comment lines and
   two renames.**

3. **Add one range check and the project's first `const` — three lines take C7-3 from
   nothing to C735 — then build the points field.** In `add_team()` at app.gd:123, after
   the existence guard:

   ```gdscript
   const MAX_NAME_LENGTH := 30                              # C721b — the limit has a name

   if team_name.length() > MAX_NAME_LENGTH:                 # C725a — range
       message_label.text = "Name must be %d characters or fewer." % MAX_NAME_LENGTH
       return
   ```

   That is a range check on a real input, with a message that says how to fix it; paired
   with the existing `if team_name == "":` it earns **C735a** (two checks working) on the
   spot, and it puts a first `UPPER_SNAKE_CASE` constant in the project so the C711
   statement stops describing a rule with no instances. **Then build the points-entry
   field his own C713 list promises** — a SpinBox or LineEdit for points, validated
   existence → type (`is_valid_int()`) → range (0–100), which is **C724a + C745a** and
   the feature the whole project is named after. Finish by replacing the football
   reasonableness rule at app.gd:78–88 with his own data's rule (**C753 ✍️**) and running
   a test that shows a check fire.

---

*Advisory only — no band here is final. All three C7 indicators are marked **live in Part
B** of the 100-minute Live Coding Validation, on a comment-stripped copy of the one
feature the teacher picks: a naming audit (C7-1), the internal documentation written from
scratch (C7-2), and input validation with a test run that shows a check actually fires
(C7-3). Everything labelled above must be findable and defensible without notes on the
day.*

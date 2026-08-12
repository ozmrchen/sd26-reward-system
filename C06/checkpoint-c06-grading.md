# Prince Wang — C06 checkpoint feedback — 2026-08-12

**Graded at `2c94373`** ("Add C6xx annotation comments to scripts", authored 2026-08-11
21:38 +1000) · **branch `checkpoint-c06`** · **date 2026-08-12** · graded under the
**accept-all policy**: the artefact is judged exactly as submitted, with no ownership
or AI discounts and no speculation about authorship. Authenticity is tested only at the
supervised Live Coding Validation.

**Score: 23 labels across 20 codes → 9 EARNED + 11 SHORT + 0 NOT FOUND.
Formal cells claimed: 0/102** — no label carries an `a`/`b`/`c` suffix, so no label maps
to a nominated feature and no cell on the checkpoint sheet can be filled.

> **Read this first.** `checkpoint-c06` points at commit `2c94373` — **the identical
> commit already graded as Checkpoint 1.1 yesterday.** `git branch -av` confirms
> `main`, `origin/main`, `checkpoint-c06` and `origin/checkpoint-c06` all resolve to
> `2c94373`; the `checkpoint1.1` branch is that same commit plus the grading document.
> There is no new student work in this snapshot. Every number, verdict and action below
> is therefore unchanged from Checkpoint 1.1 — not because the grader repeated itself,
> but because the artefact did. The three actions issued at 1.1 (suffix every label,
> claim the free marks, start the build) are all still open, and this is the **final**
> checkpoint snapshot before validation.

---

## Verdicts

All 23 claims, in file order. Every EARNED verdict quotes the student's actual line.

| Code | Skill | Verdict | Student's line (file:line) | What's missing |
|---|---|---|---|---|
| C611 | instructions | **SHORT** | `@export var points_for_win := 3 # C611` — app.gd:18 | A statement that *does* something. The page asks for code that "takes input, calculates, produces output" (`trips_today += 1`); a declaration is not that. `total_wins += team.wins` (app.gd:85) is the tick. |
| C631 | global variables | **EARNED** | `@export var points_for_draw := 1 # C631` — app.gd:19 | — Script-level, outside every func, and genuinely read by `refresh()` at app.gd:65. |
| C634 | data types for globals | **SHORT** | `var season: Season = null # C634 season` — app.gd:21 | The **why**. The type is visible (`: Season`), but C634 needs "the type visible … *plus the why*" — e.g. `# C634 — Season: one object holds the title and the team list together`. The comment names the variable, not a reason. |
| C611 | instructions | **SHORT** | `@onready var ladder: Ladder = %Ladder # C611` — app.gd:23 | Same as app.gd:18 — a declaration, not an executing instruction. (Also a second unsuffixed claim of a code already claimed.) |
| C627 | GUIs | **EARNED** | `@onready var title_label: Label = %TitleLabel # C627` — app.gd:24 | — `main.tscn` runs as a real Control-node interface: `LineEdit` input, `Button` actions, `Label` output on screen. |
| C645 | why data sources | **SHORT** | `season = Season.load_xml(starting_season) # C645` — app.gd:48 | The description itself. C645 wants "a sentence or two per source" in internal documentation; this label carries no prose at all. Nothing anywhere says **why XML** rather than CSV or TXT. |
| C641 | functions | **SHORT** | `func refresh() -> void: # C641 func` — app.gd:64 | Parameters and a return value. `refresh()` is called from elsewhere (four sites) but takes nothing and returns nothing; the standard is "parameters **and** a return value, called from elsewhere". `Team.points()` (team.gd:37) is the full tick. |
| C642 | methods | **EARNED** | `season.save_xml(save_path) # C642 save_xml` — app.gd:67 | — `save_xml` is defined in his own class (`class_name Season`, season.gd:64) and called **through an object**. The best-chosen label in the set. |
| C621 | local variables | **EARNED** | `var total_wins := 0 # C621 total_wins` — app.gd:82 | — Declared inside `totals_warning()`; only that function can see it. |
| C614 | numeric data | **SHORT** | `var total_losses := 0 # C614 0` — app.gd:83 | The **type name**. `:=` inference is fine "as long as your comment names the type" — the comment says `0`, which is the value. Write `# C614 — numeric: int`. |
| C632 | iteration | **EARNED** | `for team in season.teams: # C632` — app.gd:84 | — A `for … in` over real data (`Array[Team]` loaded from the XML), and it provably ends. |
| C612 | arithmetic operators | **EARNED** | `total_wins += team.wins # C612 +-` — app.gd:85 | — `+=` is addition on real data. |
| C624 | conditional operators | **EARNED** | `if total_wins == total_losses: # C624 ==` — app.gd:87 | — `==` comparing two values inside a condition. |
| C629 | why data types | **SHORT** | `func _on_result_recorded(team: Team, result: String) -> void: # C629` — app.gd:92 | The outlined reason. C629 is a **documentation** code — a phrase like `# C629 — String: "win"/"draw"/"loss" are never calculated with`. A bare function signature states no reason. |
| C628 | data types for locals | **SHORT** *(malformed label)* | `team.record(result) #C628 team` — app.gd:93 | A local variable with its type stated. This line is a method call, not a declaration. `var team_name := raw_name.strip_edges()` (app.gd:115) is the site — add `# C628a — String: a name is never calculated with`. **Format:** `#C628` has no space after `#`; a `# C6` sweep misses it. |
| C625 | sequence | **SHORT** | `refresh() # C625 ` — app.gd:101 | A multi-line block. The page is explicit: "**Doesn't:** one isolated statement (that's C611)." Lines 99–101 *are* a real sequence (erase → message → refresh) — label the start and the end. |
| C633 | relevant GUI controls | **SHORT** | `func _on_add_pressed() -> void: # C633 pressed` — app.gd:104 | The evidence line. C633 is a control chosen to fit the data, **a signal connected**, or a property set at runtime — a handler `func` is none of the three. Move the label to `%AddButton.pressed.connect(_on_add_pressed)` at app.gd:33. |
| C626 | selection | **EARNED** | `if team_name == "": # C626` — app.gd:117 | — A guard clause with both outcomes reachable; the reference labels exactly this shape. |
| C635 | arrays | **SHORT** | `season.teams.append(Team.new(team_name)) # C635 season.teams` — app.gd:126 | The visible type. "Bare `var fares = []` does not [earn it] — no type for the marker to see." The typed declaration is `var teams: Array[Team] = []` at **season.gd:21** — the label belongs there. |
| C613 | text data | **EARNED** | `message_label.text = "Season reset." # C613 Season reset` — app.gd:136 | — A String literal in running code. |
| C612 | arithmetic operators | **EARNED** | `row.setup(ordered[i], i + 1, ordered[i].points(win_value, draw_value)) # C612 i+1` — ladder.gd:36 | — `i + 1` is addition. (Second unsuffixed claim of C612.) |
| C638 | why types + structures | **SHORT** | `# C638 lines` + `# An XML file stores data in elements…` — season.gd:66–67 | A **reason**, not a definition. The comment defines what XML is; C638 asks why *this structure* was chosen — e.g. `# C638 — Array[String]: the file is built one line at a time in order, then joined`. It also describes a *source* while sitting on a *structure*. |
| C613 | text data | **EARNED** | `static func _escape(text: String) -> String: # C613 text String` — season.gd:97 | — Parameter explicitly typed `String`, and the comment names the type. (Second unsuffixed claim of C613.) |

**Codes never claimed (14 of 34):** C615, C622, C623, C636, C643, C644, C651, C652,
C653, C654, C655, C656, C657, C658.

---

## Unclaimed evidence — label these for free marks

Everything below already exists and runs in the submitted artefact. Under the accept-all
policy it is his to claim; at validation he must be able to find and defend each one
without notes.

**Top band — the biggest single block of unclaimed marks (9–10 level):**

- `scripts/team.gd:1` earns **C651** — add `# C651a — class: the template every student/team record is made from`
- `scripts/app.gd:126` earns **C652** — add `# C652a — object: .new() creates one, and the program then uses it`
  *(this is the reference page's own worked club-ladder example, verbatim)*
- `scripts/season.gd:1`, `scripts/ladder.gd:1`, `scripts/team_row.gd:1` are three more **C651** sites for the b/c cells

**7–8 level:**

- `scripts/season.gd:41` earns **C644** — add `# C644a — XML source: read with XMLParser into Array[Team]`
- `scripts/season.gd:72` earns **C644** — add `# C644b — XML source: written back out by hand, escaped first`
- `scripts/team.gd:37` earns **C641** (the *full* tick his current C641 misses) — add `# C641a — function: typed params, typed return, called from ladder.gd:36`
- `scripts/season.gd:87` earns **C643** — add `# C643a — the underscore marks it private by convention; other code goes through load_xml()`
- `scripts/season.gd:14` earns **C658** — the header already *weighs the alternative* ("attributes are far easier to read back, because one call gets each one … nested tags would mean tracking which tag you are inside"). The Data Sources page names this exact passage as explain-grade reasoning. Add `# C658a —` in front of it.
- `scripts/app.gd:8` earns **C645** — the `user://` comment already describes why the save location was chosen. Add `# C645a —` and one clause on why **XML at all** (vs CSV).

**5–6 level:**

- `scripts/season.gd:21` earns **C635** (the correct site) — add `# C635a — Array[Team]: the season is an ordered list, only Teams allowed in`
- `scripts/team.gd:12` earns **C636** — add `# C636a — record: the fields of one team/student`
  *(again the reference page's own club-ladder example)*
- `scripts/ladder.gd:32`, `scripts/season.gd:41` (`while`), `scripts/season.gd:71` are three more **C632** sites for b/c cells

**3–4 level:**

- `scripts/season.gd:29` earns **C623** — `if not FileAccess.file_exists(path):` is the only logical operator in the project. Add `# C623a — not: the file being absent is the case we handle`
- `scripts/team.gd:44` earns **C626** — `match result:` with a catch-all, a second selection shape for the b cell

**Genuinely absent — cannot be labelled, must be built:** C622 (no `const` anywhere),
C615 (no Boolean variable; only a `-> bool` return at ladder.gd:65), C655, C656 (only
engine `extends` — the pages' non-example note is binding), C657 (one source only).

---

## Reasoning check (C629 / C638 / C645 / C658)

The verb ladder is outline → identify → describe → explain. **All four fail at the
same point: a claim whose comment names the thing instead of giving a reason is SHORT.**

| Code | Verb required | Claimed at | Verdict |
|---|---|---|---|
| C629 | **outlines** why these data types | app.gd:92 | **SHORT** — the label sits on a function signature and carries no reason at all. Not even a phrase. |
| C638 | **identifies** why types *and* structures | season.gd:66–67 | **SHORT** — the comment *defines* XML ("stores data in elements, marked by opening and closing tags") rather than identifying why `Array[String]` was chosen. A definition is not a reason. |
| C645 | **describes** why these data sources | app.gd:48 | **SHORT** — no prose accompanies the label. |
| C658 | **explains**, weighing alternatives | *not claimed* | **NOT CLAIMED** — and this is the irony of the set: **season.gd:14–18 is already explain-grade**, weighing attributes against nested tags. The highest reasoning code in the scheme is the one piece of reasoning sitting in the repo unlabelled. |

**The single missing sentence, everywhere:** why **XML at all** — as against CSV or TXT.
Every reasoning code above would move up a rung on one sentence of the form *"XML over
CSV because a season nests (a season contains teams), and nesting is the thing CSV
cannot do."*

---

## What flipped since checkpoint 1.1

- **Nothing.** `checkpoint-c06` and `checkpoint1.1` are the same commit, `2c94373`. Verdict-for-verdict, line-for-line, the grade is identical: 23 labels, 20 codes, 9 EARNED, 11 SHORT, 0/102 cells.
- **No new commits exist on any branch.** The only objects added since 1.1 are the two grading documents (`9981c10`) and the comment-stripped validation branch (`621b019`) — both teacher-side, neither student work.
- **His last authored commit remains 2026-08-11 21:38.** The overnight labelling pass that produced 1.1 is still his most recent contribution.

## Still outstanding

*(All three are the Top 3 issued at Checkpoint 1.1, carried forward untouched.)*

- **Suffixes.** Still zero `a`/`b`/`c` on 23 labels, so the formal count is still **0/102** despite 9 codes reading correctly. This is the cheapest 20-odd cells in the project and it has not moved. The five relabels (C625, C628, C633, C635, C641) and the `#C628` format fix are also outstanding.
- **The free-mark codes.** C651, C652, C636, C644, C623, C643 and the full-tick C641 are still sitting unclaimed in the scaffold — plus the explain-grade C658 reasoning at season.gd:14.
- **The build.** Nothing from the Checkpoint 1 build order has started: no teams→students rename, no award/edit points, no leaderboard of his own, and **reward redemption — the feature the whole nomination round turned on — still has no code.** The data model underneath is unchanged: `team_name / wins / draws / losses`.

## New problems this round

- **The runway is gone.** At 1.1 the advice was "≈25 cells in one evening"; that evening has now passed with no commit. This is the final checkpoint snapshot, so the labelling work no longer has a checkpoint to land in — it has to land at the validation itself.
- **The domain gap is now a validation liability, not just a nomination one.** The only student-authored change to the data is the XML title (`"Chinese reward system"`) and one team rename (`Riverside Rovers` → `Big Rovers`) at commit `0590116`. His nominated features (statistics, score management, ranking) have no code behind them, so at validation there is no student-built feature to re-label under the Prove-It's-Yours task — the scaffold is what will be in front of him.
- **The label set has no route to a second or third cell.** Every one of the 23 labels is a first-feature claim against a single feature that does not exist yet. Even suffixed `a` throughout, the b and c columns stay empty until there is a second and third feature to point at.

## Condensed verdicts

| | Codes |
|---|---|
| **EARNED (9)** | **C612** (`+=`, app.gd:85 and `i + 1`, ladder.gd:36) · **C613** (String literal app.gd:136; typed param season.gd:97) · **C621** (local in `totals_warning()`) · **C624** (`==`, app.gd:87) · **C626** (guard clause, app.gd:117) · **C627** (running Control-node GUI) · **C631** (script-level `@export`, app.gd:19) · **C632** (`for … in` over `Array[Team]`) · **C642** (`season.save_xml()` — his own class, through an object) |
| **SHORT (11)** | **C611** ×2 — declarations, not executing instructions · **C614** — comment names the value `0`, not the type `int` · **C625** — one isolated line, not a block whose order matters · **C628** — on a method call, not a typed local *(and label malformed: `#C628`)* · **C629** — on a function signature, no reason given · **C633** — on the handler, not the `.connect()` · **C634** — type visible, why missing · **C635** — type not visible at the labelled line · **C638** — defines XML instead of giving a reason · **C641** — no parameters, no return value · **C645** — no description written |
| **NOT FOUND (0)** | — nothing claimed that does not exist. He has over-claimed nothing. |
| **Free marks flagged (14 sites)** | **C651** ×4 (`class_name` × 4) · **C652** (app.gd:126) · **C636** (team.gd:12) · **C644** ×2 (XML read season.gd:41, XML write season.gd:72) · **C641** full tick (team.gd:37) · **C643** (season.gd:87) · **C635** correct site (season.gd:21) · **C623** (season.gd:29) · **C626** `match` (team.gd:44) · **C658** (season.gd:14 — already written, unlabelled) · **C645** (app.gd:8 — already written, unlabelled) |
| **Cannot be labelled — absent from the artefact** | C615, C622, C655, C656, C657 |

---

## Top 3 next actions

1. **Suffix all 23 labels `a` and fix the five relabels — one sitting, biggest marks per unit of work in the project.** The formal count is 0/102 purely on a missing letter; 9 codes already read correctly and would become cells the moment they map to a nominated feature. While in the file: move C633 to app.gd:33, move C635 to season.gd:21, extend C625 to a start/end block, move C628 to app.gd:115, move C641 to team.gd:37, and put a space in `#C628`.
2. **Claim the fourteen free-mark sites listed above — they are already written and running.** C651, C652, C636, C644 and C643 lift him from a 3–6 band ceiling into 7–10 evidence without a line of new code, and the explain-grade C658 reasoning at season.gd:14 is the single highest-value comment in the repo. Add the one missing sentence — *why XML rather than CSV* — and C629/C638/C645 all move up a rung at the same time.
3. **Build one feature, however small, before the validation — start with reward redemption.** Check the balance → deduct → refuse when short is validation, a guarded state change and a real failure branch: the best 7–10 evidence in his own design, and the feature his project is named after. Failing that, the teams→students rename with his own fields gives him something student-authored to re-label live. Small commits, often — the git history is the evidence the work happened.

---

*Advisory only — marks are awarded at the Live Coding Validation.*

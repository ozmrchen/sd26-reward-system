# Checkpoint 1.1 — C6 Skill-Code Labelling — Re-grade

**Prince · commit `2c94373` ("Add C6xx annotation comments to scripts") · graded
2026-08-12 · branch `checkpoint1.1`**

Line numbers refer to `main` as you submitted it. As before: do not merge this
branch — make every fix on `main`.

## Policy note — read this first

Checkpoint feedback grades your labelled artefact exactly as submitted — building on
the course project and using AI help are both legitimate, and neither discounts a
verdict. The place you prove the skills are yours is the supervised **Live Coding
Validation**: every claim below is one you may be asked to find, re-label and
explain there, live, without notes. Read the verdicts accordingly — a tick you
cannot defend live is not yet worth having.

## From 0 to 23 labels overnight — where that leaves you

Checkpoint 1 found zero labels. You now have 23, across 20 codes, and nine of them
read the code correctly first try — C642 on `season.save_xml(save_path)` is a
genuinely well-chosen site that many students miss. That is real movement.

Two facts frame everything below:

1. **No label carries a suffix.** The checkpoint sheet has three cells per code —
   `a`, `b`, `c`, one per *nominated feature* (not attempt numbers). Until each
   label says which feature it belongs to, your formal cell count is still **0 of
   102**. Fixing this is renaming, not rebuilding — action 1.
2. **The build has not started.** The scripts are the Club Ladder scaffold; your
   changes are the labels, one comment, and the XML data re-skin ("Chinese reward
   system", new team names). The data file's *title* says reward system, but the
   model underneath still says team / wins / draws / losses — step 1 of the
   checkpoint 1 build order (teams → students) is still the most valuable thing on
   your list, and everything your SRS promises (award points, redemption) still has
   no code.

## Verdicts

| Code | Skill | Verdict | Student's line (file:line) | What's missing |
|---|---|---|---|---|
| C611 | instructions | SHORT | `@export var points_for_win := 3 # C611` (app.gd:18) | A declaration doesn't execute. Both C611 labels (also `@onready var ladder…`, app.gd:23) sit on declarations — move one to a real statement, e.g. `total_wins += team.wins` (app.gd:85) or `message_label.text = …` (app.gd:94). |
| C612 | arithmetic operators | EARNED | `total_wins += team.wins # C612 +-` (app.gd:85) | — (the second C612 at ladder.gd:36 `i + 1` is also sound; keep one per feature, and write the operators you mean — "+-" should say `+=`) |
| C613 | text data | EARNED | `message_label.text = "Season reset." # C613 Season reset` (app.gd:136) | — (the second C613 on `_escape`'s `text: String` (season.gd:97) is also sound; keep one per feature) |
| C614 | numeric data | SHORT | `var total_losses := 0 # C614 0` (app.gd:83) | The comment must name the type — "0" is not a type. Write `# C614 — int: whole games only`. |
| C621 | local variables | EARNED | `var total_wins := 0 # C621 total_wins` (app.gd:82) | — |
| C624 | conditional operators | EARNED | `if total_wins == total_losses: # C624 ==` (app.gd:87) | — |
| C625 | sequence | SHORT | `refresh() # C625` (app.gd:101) | One line is not a sequence. Label the block whose order matters — erase, message, refresh (app.gd:99–101, the refresh must come after the erase or the save keeps the removed team) — marking start and end. |
| C626 | selection | EARNED | `if team_name == "": # C626` (app.gd:117) | — (a proper guard clause, and `add_team`'s duplicate-name check right below is spare evidence) |
| C627 | GUIs | EARNED | `@onready var title_label: Label = %TitleLabel # C627` (app.gd:24) | — |
| C628 | data types for locals | SHORT | `team.record(result) #C628 team` (app.gd:93) | This line declares nothing — it's a method call (and a perfect **C642** site, see free marks). Real C628 sites: the typed parameters one line up (`team: Team, result: String`, app.gd:92) or `var team_name := raw_name.strip_edges()` (app.gd:115) with the type named. Fix the label format too — `# C628`, with a space. |
| C629 | why data types (outlines) | SHORT | `func _on_result_recorded(team: Team, result: String) -> void: # C629` (app.gd:92) | C629 is a *documentation* code — it lives on a written why, not a function signature. One phrase is enough: `# C629 — int: you cannot win half a game` on the wins/draws/losses fields. (This signature is better claimed as C628 — see above.) |
| C631 | global variables | EARNED | `@export var points_for_draw := 1 # C631` (app.gd:19) | Meets the reference page's definition (script-level, every func sees it) — though `@export` reads as per-scene configuration, so the cleaner site is `var season: Season = null` (app.gd:21), and an autoload is the strong, undisputed site. |
| C632 | iteration | EARNED | `for team in season.teams: # C632` (app.gd:84) | — |
| C633 | relevant GUI controls | SHORT | `func _on_add_pressed() -> void: # C633 pressed` (app.gd:104) | The label sits on the handler; the evidence is the wiring. Move it one step to `%AddButton.pressed.connect(_on_add_pressed)` (app.gd:33) — and note your spare evidence: `LineEdit` fits free text, `text_submitted` is a second signal, `name_field.clear()` (app.gd:127) is a property changed at runtime. |
| C634 | data types for globals | SHORT | `var season: Season = null # C634 season` (app.gd:21) | Type stated ✓ — the why is missing. C634 needs both: `# C634 — Season: one object owns the whole competition state`. |
| C635 | arrays | SHORT | `season.teams.append(Team.new(team_name)) # C635 season.teams` (app.gd:126) | The array's type isn't visible here. The tick lives where the type is: `var teams: Array[Team] = []` (season.gd:21) — or `var lines: Array[String] = []` (season.gd:65), which you commented but didn't label. |
| C638 | why types & structures (identifies) | SHORT | `# C638 lines` + the XML comment (season.gd:66–67) | The comment defines *what* XML is — C638 wants *why this structure*: one line each, e.g. why `Array[Team]` rather than parallel arrays, why Team is a class rather than a Dictionary. Put it on season.gd:21. |
| C641 | functions | SHORT | `func refresh() -> void: # C641 func` (app.gd:64) | No parameters, no return. The full tick — typed parameters, typed return, result used — is already in your project: `func points(win_value: int, draw_value: int) -> int` (team.gd:37), called at ladder.gd:36. Label it there. |
| C642 | methods | EARNED | `season.save_xml(save_path) # C642 save_xml` (app.gd:67) | — Well chosen: a method on the project's own class, called through an object. |
| C645 | why data sources (describes) | SHORT | `season = Season.load_xml(starting_season) # C645` (app.gd:48) | C645 is prose-or-nothing — a label on a call is not a description. Write a sentence or two on *why XML* (see the reasoning section — most of the material is already in season.gd's header). |

No labels were NOT FOUND — every claim has code near it. Unclaimed and honestly so:
C615, C622 (no `const` exists anywhere yet — the scaffold has none), C623, C636,
C643, C644, C651–C654, C657, C658 — but see below: about seven of those are free.

## Unclaimed evidence — label these for free marks

The scaffold you chose is loaded with top-band evidence nobody has claimed:

- **C651 classes** — four of them: `class_name Season` (season.gd:1), `class_name
  Team` (team.gd:1), `class_name Ladder` (ladder.gd:1), `class_name TeamRow`
  (team_row.gd:1). Label one.
- **C652 objects** — `season.teams.append(Team.new(team_name))` (app.gd:126, the
  line you labelled C635) is the reference page's *own club-ladder example* for
  objects. Also `Season.new()` (season.gd:27).
- **C636 records** — `var team_name := ""` / `wins` / `draws` / `losses`
  (team.gd:12–15): the class-as-record, again the page's own example.
- **C644 data sources (uses)** — the XML read loop (`while parser.read() == OK:`,
  season.gd:41) and the hand-built XML writer (`save_xml`, season.gd:64) — XML
  both directions is something the course pages single out. Unclaimed entirely.
- **C623 logical operators** — `if not parser.has_attribute(attribute_name):`
  (season.gd:88) — the only logical operator in the project; label it.
- **C641 full tick** — `points(win_value, draw_value) -> int` (team.gd:37), per the
  verdict above.
- **C643 access modifiers** — `_is_higher`, `_attribute`, `_escape`, `_on_*`: the
  underscore convention used consistently; label one and *name* the convention.
- **C615 Boolean** — thin here: the best visible site is the `-> bool` return of
  `_is_higher` (ladder.gd:65). A real Boolean of your own would be stronger.

## Reasoning check (C629 / C638 / C645 / C658)

| Code | Verb | Verdict |
|---|---|---|
| C629 outlines | why data types | SHORT — claimed on a function signature; needs a written phrase per type |
| C638 identifies | why types & structures | SHORT — the comment defines XML, it doesn't give reasons |
| C645 describes | why data sources | SHORT — no prose at the claim site |
| C658 explains | why all, weighing alternatives | unclaimed |

One observation worth money: **season.gd's header (lines 14–18) already weighs
alternatives** — attributes versus nested tags, with the reason. That is
explain-grade reasoning about the XML *structure*, sitting in your file unlabelled.
What no documentation anywhere answers is *why XML at all* — one sentence weighing
XML against CSV ("the season nests: a title above a list of teams — CSV is flat")
plus that header gets your reasoning codes moving. Be ready to defend all of it
live.

## Top 3 next actions (biggest marks for least work)

1. **Suffix every label, tonight.** Decide which nominated feature each site
   belongs to and write `C6xxa` / `b` / `c` accordingly — until then the sheet
   scores 0 of 102 no matter how good the sites are. While you're in there: the
   five relabels above (C611 → a statement, C628 → the typed parameters, C633 → the
   connect, C635 → the typed declaration, `#C628` → `# C628`).
2. **Claim the free marks.** Seven codes — C623, C636, C643, C644, C651, C652, plus
   the C641 move — are labels on lines that already exist. With action 1, that is
   the difference between 0 and ~25 cells in one evening.
3. **Start the build — the checkpoint 1 order stands, and it starts with the
   rename.** Teams → students is your step 1: your own fields (name, points,
   history), your own rules, written whys as you decide (that is where C629, C638,
   C645 stop being SHORT). Your SRS's award-points and redemption features still
   have no code, and no amount of labelling the scaffold changes that. Small
   commits, often — the history is your evidence the work happened.

**Note for the teacher:** scripts are the club-ladder scaffold with labels, one
comment, and the XML data re-skinned; no C7 labels present.

*Advisory only — marks are awarded at the Live Coding Validation.*

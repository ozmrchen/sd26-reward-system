# Club Ladder — a beginner Godot course

A sports ladder tracker built in **Godot 4.7**. Add teams, record a win, draw or
loss, and the ladder re-sorts and saves itself. Everything is stored in an
**XML file**, so the same app can track a football season, a chess club or a
house competition without changing a line of code.

![The finished app](docs/images/finished-app.png)

The course assumes **no Godot and almost no programming**. It starts from an
empty project and covers six things every data-handling app has to do:

| | Where it shows up |
|---|---|
| Read structured data from a file | XML in `seasons/` |
| Build a screen from that data | one row per team |
| Create and delete records while running | Add Team, and the row's **X** |
| Change a value and see the screen update | Win / Draw / Loss |
| Save to disk, still there tomorrow | `user://ladder.xml` |
| Sort into an order | best team first |

## Running

Open the folder in Godot 4.7 or newer and press <kbd>F5</kbd>.

## Changing the competition

Seasons live in `seasons/` as XML:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<season title="2026 Junior League">
    <team name="Riverside Rovers" wins="0" draws="0" losses="0"/>
    <team name="Hilltop United" wins="2" draws="1" losses="0"/>
</season>
```

Every value is an **attribute** (`name="value"`), not text between tags. That is
deliberate: attributes take one call each to read back, while
`<team><name>Riverside</name></team>` means tracking which tag you are inside
while the text arrives separately. Same data, much harder first lesson.

Point the `App` node's **Starting Season** at any XML file in the Inspector.
**Points For Win** and **Points For Draw** change what results are worth — set
them to 2 and 1 for basketball, or 1 and 0 to count wins only.

> [!IMPORTANT]
> Godot does not import `.xml` files — it ignores them, so no `.import` file
> appears next to them. They work fine when you run from the editor, but they
> are **left out of exported builds** unless you add `*.xml` to
> **Project → Export → Resources → Filters to export non-resource files**.

## The data check

Results are recorded one team at a time, which means the app will happily accept
a league where every team has won three games and lost none. That is deliberate —
it keeps recording a result down to one button press.

So the app checks instead. `App.totals_warning()` adds up wins and losses across
every team and shows an amber line when the two disagree, because in a
competition where teams play each *other* one team's win is always another team's
loss.

The point is not the rule, it is the question: **which rules does your data have
to obey?** Fork this into a class reward system where points are handed out one
student at a time and this particular rule stops applying entirely — you would
check something else, or nothing.

## Where the results are saved

The season the project ships with is never written to. On first run the app
copies it to `user://ladder.xml` and edits that from then on, which on macOS is:

```
~/Library/Application Support/Godot/app_userdata/ClubLadder/ladder.xml
```

That keeps a student's results out of the repository, and **Reset Season**
deletes the file so the next load falls back to the shipped one.

## The course

Eight chapters, roughly 20 minutes each, building the app from an empty project.

| # | Chapter | Concept |
|---|---------|---------|
| 1 | Scenes and nodes | how a Godot project is put together |
| 2 | Building a row | reusable scenes, lining up columns |
| 3 | A class for data | `class_name`, `RefCounted`, stored vs worked out |
| 4 | Showing one team | `@onready`, `setup()`, data → labels |
| 5 | Building the ladder | instancing, containers, `sort_custom()` |
| 6 | Signals | row → ladder → app, and who owns the rules |
| 7 | Reading XML | `XMLParser`, attributes, coping with missing data |
| 8 | Saving, and make it yours | `user://`, escaping, `@export`, checking your data, exercises |

## Project layout

```
main.tscn              the whole window
scenes/team_row.tscn   one row, instanced once per team
scripts/team.gd        a team: its record, its points
scripts/season.gd      reads and writes the XML file
scripts/team_row.gd    one row: shows a team, reports button presses
scripts/ladder.gd      sorts the teams and builds the rows
scripts/app.gd         the rules, adding, removing, checking and saving
seasons/*.xml          the competitions
```

Five short scripts, comments and all. None of them is longer than a screen or
two, and each has one job.

## Extension exercises

For students who finish early, roughly in order of difficulty:

1. Show goals for and against, and use goal difference as a tie-breaker.
2. Add a **form** column showing the last five results as `W D L W W`.
3. Undo the most recent result.
4. Record a match between *two* teams at once, instead of one team at a time.
5. Split one season into divisions, each its own `<division>` in the XML.
6. Add a fixture list — `<match home="..." away="..." played="false"/>` — and
   fill in results against it rather than free-form.

## Credit

Game code MIT, course prose CC BY 4.0.

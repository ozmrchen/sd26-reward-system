# Property inventory

**Every non-default property in `main.tscn` and `scenes/team_row.tscn`.**

This exists because the previous course shipped five properties the chapters
never mentioned — a font colour, a card border, three copied button states and a
whole decorative panel. Students who finished it compared their screen to the
screenshots, found differences, and concluded they had failed.

**The rule: every row below must end up either taught in a chapter or deleted
from the scene.** There is no third option. If a chapter writer decides a row is
not worth teaching, delete it from the `.tscn` and strike it from this file.

Measured against **Godot 4.7.1 stable** (`4.7.1.stable.official.a13da4feb`).
Every "default" claim below was read out of `ClassDB` / `ThemeDB` on that build,
not remembered.

---

## How to read this

- **Colours are given as hex**, because that is what the Inspector's colour
  picker wants. The `.tscn` stores floats; both are shown.
- **Vector2 properties show `x` and `y`**, never "width"/"height" — there is no
  box labelled *width* anywhere in the Inspector.
- **Content Margin and Corner Radius are four boxes each**, listed as one row
  with all four values.
- Properties Godot writes by itself are in [§5](#5-layout-bookkeeping--never-instruct-these).
  Do not instruct those.

---

## 1. The palette — five colours, whole project

| Hex | `.tscn` float value | Used for |
|---|---|---|
| `#1D2028` | `Color(0.114, 0.125, 0.157, 1)` | window background (`Background`) |
| `#282B36` | `Color(0.157, 0.169, 0.212, 1)` | column-header bar |
| `#343845` | `Color(0.204, 0.22, 0.271, 1)` | a team row |
| `#8F99B1` | `Color(0.561, 0.6, 0.694, 1)` | muted text — headers, position, messages |
| `#F0C419` | `Color(0.941, 0.769, 0.098, 1)` | amber highlight — points, and the data warning |
| `#FFFFFF` | *(not set — Godot's default)* | main text: team names and W/D/L figures |

That last row is deliberate and is explained in [§2.1](#21-labels-with-font-color-unset--6-labels-all-correct).

---

## 2. The three checks that were specifically asked for

### 2.1 Labels with Font Color unset — 6 labels, all correct

Godot's default `Label` font colour is `#FFFFFF` (confirmed:
`ThemeDB.get_default_theme().get_color("font_color", "Label")` → `(1,1,1,1)`).
On a **light** panel that renders as blank text, which is the classic trap.

**This project is dark**, so white is the right colour and the default is doing
useful work. These six labels have no `theme_override_colors/font_color`:

| Scene | Node | Sits on | Renders as |
|---|---|---|---|
| `main.tscn` | `TitleLabel` | `#1D2028` window | white — correct |
| `team_row.tscn` | `NameLabel` | `#343845` row | white — correct |
| `team_row.tscn` | `PlayedLabel` | `#343845` row | white — correct |
| `team_row.tscn` | `WinsLabel` | `#343845` row | white — correct |
| `team_row.tscn` | `DrawsLabel` | `#343845` row | white — correct |
| `team_row.tscn` | `LossesLabel` | `#343845` row | white — correct |

> **For the chapter writer:** do not silently leave this out. A student who sets
> Font Color on `PositionLabel` and `PointsLabel` (which do have it) will ask why
> `NameLabel` does not. **One sentence covers all six:** *"Leave Font Color alone
> on these — Godot makes label text white by default, and white is exactly what
> we want on a dark row. If you ever put a label on a pale background you must
> set it, or your text will be white on white and look like nothing rendered."*
>
> That one sentence teaches the trap **and** justifies the six blanks.

### 2.2 Buttons overriding only the Normal stylebox — none. Clean.

**No button in either scene has any `theme_override_styles/*` at all.** All six
(`AddButton`, `ResetButton`, `WinButton`, `DrawButton`, `LossButton`,
`RemoveButton`) use the default theme, which supplies all five states:

```
Button/normal   -> StyleBoxFlat      Button/disabled -> StyleBoxFlat
Button/hover    -> StyleBoxFlat      Button/focus    -> StyleBoxFlat
Button/pressed  -> StyleBoxFlat
```

So the "override Normal and everything else goes near-black" failure cannot
happen here. **If a chapter adds button styling, it must copy the stylebox into
Hover, Pressed and Focus as well** — otherwise this section stops being true.

### 2.3 A `Panel` left on Mouse Filter = Stop — no bare `Panel` nodes exist

There is no `Panel` node in either scene. Four nodes sit at the default **Stop**:

| Node | Type | Default | Verified harmless because |
|---|---|---|---|
| `App` | `Control` | Stop | it is the root; children get input first |
| `HeaderRow` | `PanelContainer` | Stop | nothing underneath it needs clicking |
| `TeamRow` | `PanelContainer` | Stop | its Buttons are children, drawn above, and get input first |
| `ButtonSpacer` | `Control` | Stop | transparent, nothing underneath it |

**This was tested, not assumed.** Synthetic `InputEventMouseButton` events were
pushed at each button's on-screen centre at the real 940×720 window size:

```
clicked %WinButton    W/D/L [0, 0, 0] -> [1, 0, 0]
clicked %DrawButton   W/D/L [1, 0, 0] -> [1, 1, 0]
clicked %LossButton   W/D/L [1, 1, 0] -> [1, 1, 1]
after AddButton click, teams = 7 | Clicktest FC joined the competition.
```

Clicks reach every button through the `PanelContainer` at Stop. **No
`mouse_filter` change is needed anywhere, and no chapter should instruct one on
these four nodes.** The widespread "set every child to Ignore" advice would be
cargo cult here.

The one node that *does* change it is `Background` — see the table below.

---

## 3. `main.tscn`

### 3.1 Sub-resource: `StyleBoxFlat` (id `StyleBoxFlat_header`)

Attached to `HeaderRow` → Theme Overrides → Styles → **Panel**.

| Inspector field | Value | Default |
|---|---|---|
| Content Margin — Left / Top / Right / Bottom | `10` / `6` / `10` / `6` | `-1` (all four) |
| BG Color | `#282B36` | `#999999` |
| Corner Radius — Top Left / Top Right / Bottom Right / Bottom Left | `8` / `8` / `8` / `8` | `0` (all four) |

Border Width and Border Color are **not** set — left at `0` / `#CCCCCC`. Nothing
to teach; nothing will render.

### 3.2 Nodes

| Node | Type | Property | Value | Verdict |
|---|---|---|---|---|
| `App` | `Control` | *(script)* `scripts/app.gd` | — | **teach** |
| `Background` | `ColorRect` | Mouse Filter | `Ignore` (`2`) — default is **Stop** | **teach (1 line)** — see note A |
| | | Color | `#1D2028` | **teach** |
| `Margin` | `MarginContainer` | Theme Overrides → Constants → Margin Left / Top / Right / Bottom | `28` / `24` / `28` / `24` | **teach** |
| `Rows` | `VBoxContainer` | Theme Overrides → Constants → Separation | `14` (default `4`) | **teach** |
| `TitleLabel` | `Label` | Scene unique name (`%`) | on | **teach** |
| | | Theme Overrides → Font Sizes → Font Size | `34` (default `16`) | **teach** |
| | | Text | `Season` | **teach as placeholder** — script overwrites it |
| `AddRow` | `HBoxContainer` | Separation | `10` (default `4`) | **teach** |
| `NameField` | `LineEdit` | Scene unique name (`%`) | on | **teach** |
| | | Custom Minimum Size | `x = 300`, `y = 0` | **teach** |
| | | Font Size | `20` (default `16`) | **teach** |
| | | Placeholder Text | `New team name` | **teach** |
| `AddButton` | `Button` | Scene unique name (`%`) | on | **teach** |
| | | Font Size | `20` | **teach** |
| | | Text | `Add Team` | **teach** |
| `HeaderRow` | `PanelContainer` | Theme Overrides → Styles → Panel | `StyleBoxFlat_header` (§3.1) | **teach** |
| `Columns` | `HBoxContainer` | Separation | `8` (default `4`) | **teach** |
| `PositionHeader` | `Label` | Custom Minimum Size | `x = 40`, `y = 0` | **teach** |
| | | Font Color | `#8F99B1` | **teach** |
| | | Text | `#` | **teach** |
| | | Horizontal Alignment | `Center` (`1`) | **teach** |
| `NameHeader` | `Label` | Custom Minimum Size | `x = 220`, `y = 0` | **teach** |
| | | Font Color | `#8F99B1` | **teach** |
| | | Text | `TEAM` | **teach** |
| | | *(Horizontal Alignment deliberately left `Left`)* | — | note B |
| `PlayedHeader`<br>`WinsHeader`<br>`DrawsHeader`<br>`LossesHeader` | `Label` ×4 | Custom Minimum Size | `x = 48`, `y = 0` | **teach — one table row for all four** |
| | | Font Color | `#8F99B1` | **teach** |
| | | Text | `P` / `W` / `D` / `L` | **teach** |
| | | Horizontal Alignment | `Center` (`1`) | **teach** |
| `PointsHeader` | `Label` | Custom Minimum Size | `x = 56`, `y = 0` | **teach** |
| | | Font Color | `#F0C419` | **teach** |
| | | Text | `PTS` | **teach** |
| | | Horizontal Alignment | `Center` (`1`) | **teach** |
| `ButtonSpacer` | `Control` | Custom Minimum Size | `x = 220`, `y = 0` | ⚠️ **DELETE-WORTHY** — see §6 |
| `Scroll` | `ScrollContainer` | Container Sizing → Vertical: Fill **+ Expand** | `3` (default `1`) | **teach** |
| | | Horizontal Scroll Mode | `Disabled` (`0`, default `Auto`) | **teach** |
| `Ladder` | `VBoxContainer` | Scene unique name (`%`) | on | **teach** |
| | | Container Sizing → Horizontal: Fill **+ Expand** | `3` (default `1`) | **teach** |
| | | Separation | `6` (default `4`) | **teach** |
| | | *(script)* `scripts/ladder.gd` | — | **teach** |
| | | Row Scene (`@export`) | `scenes/team_row.tscn` | **teach** |
| `MessageLabel` | `Label` | Scene unique name (`%`) | on | **teach** |
| | | Font Color | `#8F99B1` | **teach** |
| | | Font Size | `18` | **teach** |
| | | *(Text deliberately empty)* | — | note C |
| `WarningLabel` | `Label` | Scene unique name (`%`) | on | **teach** |
| | | Font Color | `#F0C419` | **teach** |
| | | Font Size | `18` | **teach** |
| | | *(Text deliberately empty)* | — | note C |
| `ResetButton` | `Button` | Scene unique name (`%`) | on | **teach** |
| | | Container Sizing → Horizontal: **Shrink Begin** | `0` (default `Fill`) | **teach** |
| | | Font Size | `18` | **teach** |
| | | Text | `Reset Season` | **teach** |

**Note A — `Background` Mouse Filter.** Not strictly required: nothing sits
underneath it that needs clicking. Keep it anyway, because it is the cheapest
honest hook for the Stop/Pass/Ignore idea, which every Godot UI lesson needs
somewhere: *"a decorative backdrop should never swallow a click, so set its
Mouse Filter to Ignore."* One line, and it inoculates against the real version of
this bug. Safe to delete if a writer would rather teach mouse filtering elsewhere
— but then **delete it from the scene too**.

**Note B — `NameHeader` alignment.** Every other header is centred; `TEAM` is
left-aligned to match `NameLabel` under it. Worth one clause so a student who
centres it does not think they were right.

**Note C — empty Text.** `MessageLabel` and `WarningLabel` ship blank on purpose;
the script fills them. A student will see two "missing" labels in the editor and
nothing on screen at first run. Say so, or it reads as a mistake.

---

## 4. `scenes/team_row.tscn`

### 4.1 Sub-resource: `StyleBoxFlat` (id `StyleBoxFlat_row`)

Attached to `TeamRow` → Theme Overrides → Styles → **Panel**.

| Inspector field | Value | Default |
|---|---|---|
| Content Margin — Left / Top / Right / Bottom | `10` / `8` / `10` / `8` | `-1` (all four) |
| BG Color | `#343845` | `#999999` |
| Corner Radius — Top Left / Top Right / Bottom Right / Bottom Left | `8` / `8` / `8` / `8` | `0` (all four) |

Border Width / Border Color not set. Same as the header box except Top/Bottom
margin is `8` rather than `6` — worth a word, since the two boxes otherwise look
identical and a student may reasonably copy one to the other.

### 4.2 Nodes

| Node | Type | Property | Value | Verdict |
|---|---|---|---|---|
| `TeamRow` | `PanelContainer` | Theme Overrides → Styles → Panel | `StyleBoxFlat_row` (§4.1) | **teach** |
| | | *(script)* `scripts/team_row.gd` | — | **teach** |
| `Columns` | `HBoxContainer` | Separation | `8` (default `4`) | **teach** |
| `PositionLabel` | `Label` | Scene unique name (`%`) | on | **teach** |
| | | Custom Minimum Size | `x = 40`, `y = 0` | **teach** |
| | | Font Color | `#8F99B1` | **teach** |
| | | Font Size | `20` | **teach** |
| | | Text | `1` | **teach as placeholder** |
| | | Horizontal Alignment | `Center` (`1`) | **teach** |
| | | Vertical Alignment | `Center` (`1`) | **teach** — note D |
| `NameLabel` | `Label` | Scene unique name (`%`) | on | **teach** |
| | | Custom Minimum Size | `x = 220`, `y = 0` | **teach** |
| | | Font Size | `20` | **teach** |
| | | Text | `Team` | **teach as placeholder** |
| | | Vertical Alignment | `Center` (`1`) | **teach** |
| | | *(Font Color unset → `#FFFFFF`)* | — | §2.1 |
| `PlayedLabel`<br>`WinsLabel`<br>`DrawsLabel`<br>`LossesLabel` | `Label` ×4 | Scene unique name (`%`) | on | **teach — one table row for all four** |
| | | Custom Minimum Size | `x = 48`, `y = 0` | **teach** |
| | | Font Size | `20` | **teach** |
| | | Text | `0` | **teach as placeholder** |
| | | Horizontal Alignment | `Center` (`1`) | **teach** |
| | | Vertical Alignment | `Center` (`1`) | **teach** |
| | | *(Font Color unset → `#FFFFFF`)* | — | §2.1 |
| `PointsLabel` | `Label` | Scene unique name (`%`) | on | **teach** |
| | | Custom Minimum Size | `x = 56`, `y = 0` | **teach** |
| | | Font Color | `#F0C419` | **teach** |
| | | Font Size | `22` — **note, not 20** | **teach** |
| | | Text | `0` | **teach as placeholder** |
| | | Horizontal Alignment | `Center` (`1`) | **teach** |
| | | Vertical Alignment | `Center` (`1`) | **teach** |
| `WinButton` | `Button` | Scene unique name (`%`) | on | **teach** |
| | | Custom Minimum Size | `x = 52`, `y = 0` | **teach** |
| | | Tooltip Text | `Record a win` | **teach** |
| | | Font Size | `18` | **teach** |
| | | Text | `Win` | **teach** |
| `DrawButton` | `Button` | Scene unique name (`%`) | on | **teach** |
| | | Custom Minimum Size | `x = 56`, `y = 0` — **wider than Win/Loss** | **teach** |
| | | Tooltip Text | `Record a draw` | **teach** |
| | | Font Size | `18` | **teach** |
| | | Text | `Draw` | **teach** |
| `LossButton` | `Button` | Scene unique name (`%`) | on | **teach** |
| | | Custom Minimum Size | `x = 52`, `y = 0` | **teach** |
| | | Tooltip Text | `Record a loss` | **teach** |
| | | Font Size | `18` | **teach** |
| | | Text | `Loss` | **teach** |
| `RemoveButton` | `Button` | Scene unique name (`%`) | on | **teach** |
| | | Custom Minimum Size | `x = 36`, `y = 0` | **teach** |
| | | Tooltip Text | `Remove this team from the competition` | **teach** |
| | | Font Size | `18` | **teach** |
| | | Text | `X` | **teach** |

**Note D — Vertical Alignment.** The Buttons make the row taller than the text,
so without `Center` every figure sits against the top of the row and looks
misaligned. This is *not* cosmetic fussiness; it is visible immediately.

### 4.3 The column widths are an arithmetic set — teach them as one table

The header and the row line up **exactly**, and that is not luck:

```
header : 40 + 220 + 48 + 48 + 48 + 48 + 56 + 220           + (7 gaps x 8) = 784
row    : 40 + 220 + 48 + 48 + 48 + 48 + 56 + 52+56+52+36   + (10 gaps x 8) = 784
```

Measured at run time, header column `x` against row column `x`:

| | Position | Name | P | W | D | L | PTS |
|---|---|---|---|---|---|---|---|
| header `x` | 0 | 48 | 276 | 332 | 388 | 444 | 500 |
| row `x` | 0 | 48 | 276 | 332 | 388 | 444 | 500 |

Both `Columns` nodes need the same Separation (`8`) and both styleboxes the same
Content Margin Left/Right (`10`), or the columns drift. **Give the widths as one
table with a row per column**, not as seven separate instructions.

---

## 5. Layout bookkeeping — never instruct these

Godot writes these itself. They appear in the `.tscn` but are **not** things a
student types, and a chapter that lists them will confuse rather than help.

| Property | Where it appears | What actually causes it |
|---|---|---|
| `layout_mode = 3` | `App` | being the scene root with anchors |
| `layout_mode = 1` | `Background`, `Margin` | being an anchored child of a plain `Control` |
| `layout_mode = 2` | every node inside a container | being a container's child — automatic, no UI |
| `anchors_preset = 15`<br>`anchor_right = 1.0`<br>`anchor_bottom = 1.0`<br>`grow_horizontal = 2`<br>`grow_vertical = 2` | `App`, `Background`, `Margin` | **one click**: Anchor preset → **Full Rect** |

So for `App`, `Background` and `Margin` the whole instruction is *"set the anchor
preset to Full Rect"* — the green circle-with-a-cross button in the toolbar
(`ControlLayout` icon), **not** the green dotted square beside it, which is
Container Sizing.

---

## 6. Flagged for deletion

### `ButtonSpacer` (`Control`, in `Margin/Rows/HeaderRow/Columns`)

**Recommendation: delete the node.** It looks like it aligns the header over the
buttons. It does not. It is visually inert.

**Measured**, by removing it and re-reading every header column's run-time `x`:

| | Position | Name | P | W | D | L | PTS | header min width |
|---|---|---|---|---|---|---|---|---|
| with `ButtonSpacer` | 0 | 48 | 276 | 332 | 388 | 444 | 500 | 784 |
| without | 0 | 48 | 276 | 332 | 388 | 444 | 500 | **556** |

Every header label lands on the identical pixel either way. `HBoxContainer`
packs its children from the left and none of them has Expand, so an extra
220 px of empty space on the **right-hand end** moves nothing. The only thing
that changes is the header's *minimum* width — and since the header labels are
left-packed, they stay aligned with the rows even when the window is dragged
narrower than that.

**Why it matters that this goes:** a student who never hears about
`ButtonSpacer` builds a pixel-identical app, so it cannot cause the "I must have
failed" reaction. But it *will* appear in any screenshot of the Scene dock. A
node visible in a picture and absent from the text is exactly the problem this
document exists to stop. Delete it, or spend a sentence on it — **but not
neither.**

If a writer prefers to keep it, the honest line is: *"an empty `Control` used as
a spacer, so the header's minimum width matches a row's"* — which is true, and
is a real (if small) idea.

---

## 7. Removed during this pass

Deleted from the scenes already, because they were **provably no-ops** — the app
renders identically with and without them. Recorded here so nothing is hidden.

| Scene | Node(s) | Property removed | Why it was a no-op |
|---|---|---|---|
| `main.tscn` | `PositionHeader`, `NameHeader`, `PlayedHeader`, `WinsHeader`, `DrawsHeader`, `LossesHeader`, `PointsHeader` | `theme_override_font_sizes/font_size = 16` (×7) | `16` **is** the default font size (`ThemeDB … get_font_size("font_size","Label")` → `16`, and `project.godot` sets no theme). Seven overrides that changed nothing — and seven instructions a chapter would have had to carry. |
| `main.tscn` | `Scroll` (`ScrollContainer`) | `theme_override_styles/panel = StyleBoxEmpty` + its whole sub-resource | `ScrollContainer`'s default `panel` **already is** a `StyleBoxEmpty` (`ThemeDB … get_stylebox("panel","ScrollContainer")` → `StyleBoxEmpty`). The override replaced an empty box with an empty box. |

That is **8 property rows and 1 sub-resource** the chapters no longer have to
account for, at zero visual cost.

---

## 8. Totals

| | `main.tscn` | `team_row.tscn` | Total |
|---|---|---|---|
| Property rows to account for | 63 | 68 | **131** |
| → **taught-worthy** | 62 | 68 | **130** |
| → ⚠️ **delete-worthy** | 1 | 0 | **1** |
| Script / resource assignments | 3 | 1 | 4 |
| Already removed (§7) | 8 | 0 | 8 |
| Layout bookkeeping — do not instruct (§5) | 5 groups | 0 | 5 |

The 131 collapse to far fewer *instructions*, because repeated nodes share a
table: the four `48`-wide headers are one row, the four W/D/L labels are one row,
and the column widths are one table (§4.3). A realistic count for the chapters is
roughly **55–60 distinct instructions**.

### Nothing is orphaned

Every node carrying a `%` Scene-unique-name badge is genuinely referenced from a
script — checked node by node against `app.gd` and `team_row.gd`. There are no
leftover `%` badges to explain and no decorative nodes beyond `ButtonSpacer`.

class_name TeamRow
extends PanelContainer

## One line of the ladder: a team's position, name, record and points, plus the
## buttons that record a result.
##
## The row SHOWS a team and REPORTS button presses - it never changes the team's
## numbers itself. Press Win and this row adds nothing up, re-sorts nothing and
## saves nothing. It simply announces "Win was pressed, on this team" and leaves
## App to decide what that means.
##
## That split is what lets one row serve any competition. The row would look the
## same whether a win is worth three points or one, because it never had an
## opinion about it.

## Emitted when Win, Draw or Loss is pressed. "result" is "win", "draw" or "loss".
signal result_recorded(team: Team, result: String)
## Emitted when the row's remove button is pressed.
signal remove_requested(team: Team)

## The team this row is showing.
var team: Team = null

@onready var position_label: Label = %PositionLabel
@onready var name_label: Label = %NameLabel
@onready var played_label: Label = %PlayedLabel
@onready var wins_label: Label = %WinsLabel
@onready var draws_label: Label = %DrawsLabel
@onready var losses_label: Label = %LossesLabel
@onready var points_label: Label = %PointsLabel


func _ready() -> void:
	%WinButton.pressed.connect(_on_win_pressed)
	%DrawButton.pressed.connect(_on_draw_pressed)
	%LossButton.pressed.connect(_on_loss_pressed)
	%RemoveButton.pressed.connect(_on_remove_pressed)


## Fill in what this row shows. Call this AFTER add_child(), because the
## @onready labels above do not exist until the node enters the tree.
##
## The position and the points are handed in already worked out. A row is not
## asked to know where it sits on the ladder or what a win is worth - it is
## given both numbers and it displays them.
func setup(shown_team: Team, position: int, points: int) -> void:
	team = shown_team

	position_label.text = "%d" % position
	name_label.text = team.team_name
	played_label.text = "%d" % team.played()
	wins_label.text = "%d" % team.wins
	draws_label.text = "%d" % team.draws
	losses_label.text = "%d" % team.losses
	points_label.text = "%d" % points


func _on_win_pressed() -> void:
	result_recorded.emit(team, "win")


func _on_draw_pressed() -> void:
	result_recorded.emit(team, "draw")


func _on_loss_pressed() -> void:
	result_recorded.emit(team, "loss")


func _on_remove_pressed() -> void:
	remove_requested.emit(team)

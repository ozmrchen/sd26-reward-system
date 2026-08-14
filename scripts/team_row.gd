class_name TeamRow
extends PanelContainer


signal result_recorded(team: Team, result: String)
signal remove_requested(team: Team)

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
	result_recorded.emit(team, "win") # C628 win


func _on_draw_pressed() -> void:
	result_recorded.emit(team, "draw") # C628 draw


func _on_loss_pressed() -> void:
	result_recorded.emit(team, "loss") # C628 loss


func _on_remove_pressed() -> void:
	remove_requested.emit(team)

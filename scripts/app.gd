extends Control


@export_file("*.xml") var starting_season := "res://seasons/junior-league.xml"
@export var save_path := "user://ladder.xml"
@export var points_for_win := 3
@export var points_for_draw := 1

var season: Season = null

@onready var ladder: Ladder = %Ladder
@onready var title_label: Label = %TitleLabel
@onready var name_field: LineEdit = %NameField
@onready var message_label: Label = %MessageLabel
@onready var warning_label: Label = %WarningLabel


func _ready() -> void:
    ladder.result_recorded.connect(_on_result_recorded)
    ladder.remove_requested.connect(_on_remove_requested)
    %AddButton.pressed.connect(_on_add_pressed)
    name_field.text_submitted.connect(_on_name_submitted)
    %ResetButton.pressed.connect(_on_reset_pressed)

    load_season()


func load_season() -> void:
    if FileAccess.file_exists(save_path):
        season = Season.load_xml(save_path)
    else:
        season = Season.load_xml(starting_season)

    title_label.text = season.title
    refresh()


func refresh() -> void:
    ladder.build(season.teams, points_for_win, points_for_draw) 
    warning_label.text = totals_warning()
    season.save_xml(save_path)


func totals_warning() -> String:
    var total_wins := 0
    var total_losses := 0
    for team in season.teams:
        total_wins += team.wins
        total_losses += team.losses
    if total_wins == total_losses:
        return ""
    return "Check your data: %d wins recorded, but %d losses." % [total_wins, total_losses]


func _on_result_recorded(team: Team, result: String) -> void:
    team.record(result)
    message_label.text = "%s: %s recorded." % [team.team_name, result]
    refresh()


func _on_remove_requested(team: Team) -> void:
    season.teams.erase(team)
    message_label.text = "%s left the competition." % team.team_name
    refresh()


func _on_add_pressed() -> void:
    add_team(name_field.text)


func _on_name_submitted(submitted_text: String) -> void:
    add_team(submitted_text)


func add_team(raw_name: String) -> void:
    var team_name := raw_name.strip_edges()

    if team_name == "":
        message_label.text = "Type a team name first."
        return

    for existing in season.teams:
        if existing.team_name.to_lower() == team_name.to_lower():
            message_label.text = "%s is already in the competition." % existing.team_name
            return

    season.teams.append(Team.new(team_name))
    name_field.clear()
    message_label.text = "%s joined the competition." % team_name
    refresh()


func _on_reset_pressed() -> void:
    DirAccess.remove_absolute(save_path)
    load_season()
    message_label.text = "Season reset."

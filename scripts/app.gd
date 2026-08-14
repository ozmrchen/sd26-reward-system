# C711 — naming conventions in this project:
# variables and functions snake_case; constants UPPER_SNAKE_CASE;
# classes and nodes PascalCase; signals snake_case, past tense
## C712 — Chinese reward system: Calculate student scores and rank them to award prizes.
# C713 — inputs to validate in this feature:
# student name — NameField (LineEdit), free text
# points — ZoneSpinBox (SpinBox), whole number
# ranking — TopUpField (LineEdit), whole number
extends Control

## The rules. Loads the season, records results, adds and removes teams, and
## saves after every change.

## The season the project ships with, used the first time the app is opened.
@export_file("*.xml") var starting_season := "res://seasons/junior-league.xml"
## Where the user's own copy is kept. "user://" is a folder Godot sets aside for
## saved data, outside the project, so it survives the app being reinstalled -
## and so a student's results are not accidentally committed to the repository.
@export var save_path := "user://ladder.xml"
## What a win and a draw are worth. Change these for a different sport - 2 and 1
## for basketball, or 1 and 0 to count wins only.
##
## These two lines are the ONLY place the scoring rule is stored. Nothing keeps
## a copy: the values travel to whoever needs them, so there is nothing that can
## fall out of step with what is set here.
@export var points_for_win := 3 # C611
@export var points_for_draw := 1 # C631

var season: Season = null # C634 season

@onready var ladder: Ladder = %Ladder # C611
@onready var title_label: Label = %TitleLabel # C627
@onready var name_field: LineEdit = %NameField
@onready var message_label: Label = %MessageLabel# C721
@onready var warning_label: Label = %WarningLabel


func _ready() -> void:
    ladder.result_recorded.connect(_on_result_recorded)
    ladder.remove_requested.connect(_on_remove_requested)
    %AddButton.pressed.connect(_on_add_pressed)
    # Pressing Enter in the text box should do the same as clicking Add.
    name_field.text_submitted.connect(_on_name_submitted)
    %ResetButton.pressed.connect(_on_reset_pressed)

    load_season()


## Use the saved copy if there is one, otherwise start from the season file that
## came with the project. This one "if" is the whole reason the ladder is still
## there tomorrow.
func load_season() -> void:
    if FileAccess.file_exists(save_path):
        season = Season.load_xml(save_path)
    else:
        season = Season.load_xml(starting_season) # C645

    title_label.text = season.title
    refresh()


## Rebuild the ladder on screen, check the figures make sense, and write the
## season to disk.
##
## Every change goes through here, so there is exactly one place that could
## forget to save - rather than one place per button, three of which you will
## remember and the fourth you will not.
##
## The scoring rule is handed to the Ladder on the way past. It is stored in
## exactly one place, the two @export values above, so there is no second copy
## anywhere that could fall out of step with them.
func refresh() -> void: # C641 func
    ladder.build(season.teams, points_for_win, points_for_draw) 
    warning_label.text = totals_warning()
    season.save_xml(save_path) # C642 save_xml


## Which rules does your data have to obey?
##
## Results are recorded one team at a time, so nothing here stops you entering a
## league where every team has won three and lost none. In a competition where
## teams play each OTHER, one team's win is always another team's loss, so those
## two totals have to match. Worth saying on screen rather than quietly showing
## figures that cannot be true.
##
## Work out the rules for YOUR data, though - they are not these. Turn this into
## a class reward system where points are handed out one student at a time and
## nothing has to balance at all.
func totals_warning() -> String:
    var total_wins := 0 # C621 total_wins
    var total_losses := 0 # C614 0
    for team in season.teams: # C632
        total_wins += team.wins # C612 +-
        total_losses += team.losses
    if total_wins == total_losses: # C624 ==
        return ""
    return "Check your data: %d wins recorded, but %d losses." % [total_wins, total_losses]


func _on_result_recorded(team: Team, result: String) -> void: # C629
    team.record(result) #C628 team
    message_label.text = "%s: %s recorded." % [team.team_name, result]
    refresh()


func _on_remove_requested(team: Team) -> void:
    season.teams.erase(team)
    message_label.text = "%s left the competition." % team.team_name
    refresh() # C625 


func _on_add_pressed() -> void: # C633 pressed
    add_team(name_field.text)


func _on_name_submitted(submitted_text: String) -> void:
    add_team(submitted_text)


## Add a team, but only if the name is worth adding. Checking data on the way in
## is far easier than trying to repair it once it is stored.
func add_team(raw_name: String) -> void:
    var team_name := raw_name.strip_edges()

    if team_name == "": # C626
        message_label.text = "Type a team name first."
        return

    for existing in season.teams:
        if existing.team_name.to_lower() == team_name.to_lower():
            message_label.text = "%s is already in the competition." % existing.team_name
            return

    season.teams.append(Team.new(team_name)) # C635 season.teams
    name_field.clear()
    message_label.text = "%s joined the competition." % team_name
    refresh()


## Delete the saved copy and start the season again from the project's file.
func _on_reset_pressed() -> void:
    DirAccess.remove_absolute(save_path)
    load_season()
    message_label.text = "Season reset." # C613 Season reset

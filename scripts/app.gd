extends Control


@export_file("*.xml") var starting_season := "res://seasons/junior-league.xml" # C611 starting-season # C645 xml comper with CSV pefer XML 
@export var save_path := "user://ladder.xml" # C611 save_path
@export var points_for_win := 3 # C614 3
@export var points_for_draw := 1

var season: Season = null

@onready var ladder: Ladder = %Ladder # C611 ladder
@onready var title_label: Label = %TitleLabel # C627 title_label
@onready var name_field: LineEdit = %NameField
@onready var message_label: Label = %MessageLabel
@onready var warning_label: Label = %WarningLabel


func _ready() -> void: # C629 use function to build season 
	ladder.result_recorded.connect(_on_result_recorded)
	ladder.remove_requested.connect(_on_remove_requested)
	%AddButton.pressed.connect(_on_add_pressed)
	name_field.text_submitted.connect(_on_name_submitted)
	%ResetButton.pressed.connect(_on_reset_pressed)

	load_season()# C636 load


func load_season() -> void: # C629 use function to load season 
	if FileAccess.file_exists(save_path):
		season = Season.load_xml(save_path)
	else:
		season = Season.load_xml(starting_season)

	title_label.text = season.title
	refresh()


func refresh() -> void: # C629 use function to refresh
	ladder.build(season.teams, points_for_win, points_for_draw) 
	warning_label.text = totals_warning()
	season.save_xml(save_path)# C638 An XML file stores data in elements, marked by opening and closing tags.Elements can hole other elements so the data is nested ruther than flat.


func totals_warning() -> String:# C642 string
	var total_wins := 0 # C614 0
	var total_losses := 0 # C614 0
	for team in season.teams: # C632 for
		total_wins += team.wins # C612 +=
		total_losses += team.losses # C612 +=
	if total_wins == total_losses: # C625 ==
		return ""
	return "Check your data: %d wins recorded, but %d losses." % [total_wins, total_losses] # C613 "Check your data: %d wins recorded, but %d losses."


func _on_result_recorded(team: Team, result: String) -> void:# C642 String
	team.record(result)
	message_label.text = "%s: %s recorded." % [team.team_name, result] # C612 =
	refresh()


func _on_remove_requested(team: Team) -> void:# C641 func
	season.teams.erase(team)
	message_label.text = "%s left the competition." % team.team_name# C644 left the competition.
	refresh()


func _on_add_pressed() -> void:# C641 func
	add_team(name_field.text)


func _on_name_submitted(submitted_text: String) -> void: # C622 submitted_text
	add_team(submitted_text) # C622 submitted_text


func add_team(raw_name: String) -> void: # C622 raw_name
	var team_name := raw_name.strip_edges()

	if team_name == "": # C625 ==
		message_label.text = "Type a team name first." # C613 "Type a ateam name first."
		return # C623 return 

	for existing in season.teams: # C632 for
		if existing.team_name.to_lower() == team_name.to_lower():
			message_label.text = "%s is already in the competition." % existing.team_name# C644 is already in the competition.
			return

	season.teams.append(Team.new(team_name))# C642 append
	name_field.clear()
	message_label.text = "%s joined the competition." % team_name# C644 joined the competition.
	refresh() # C623 refresh


func _on_reset_pressed() -> void:# C641 func
	DirAccess.remove_absolute(save_path)
	load_season() # C623  load_season
	message_label.text = "Season reset." # C613 "Season reset"

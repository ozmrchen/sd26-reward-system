# C711 chinese clasrom reward system app.gd to build a reward system help students get active in class
# C712 the chinese clasrom reward system to build a reward system help students get active in class
extends Control# C712



@export_file("*.xml") var starting_season := "res://seasons/junior-league.xml"# C711 main script 
@export var save_path := "user://ladder.xml"# C711 ladder 
@export var points_for_win := 3# C711
@export var points_for_draw := 1

var season: Season = null

@onready var ladder: Ladder = %Ladder# C721 ladder can be use
@onready var title_label: Label = %Title# C751 string a team and add term into the textLabel # C721 the itle be labelded
@onready var name_field: LineEdit = %NameField# C721 name the filed
@onready var message_label: Label = %MessageLabel
@onready var warning_label: Label = %WarningLabel


func _ready() -> void:
	ladder.result_recorded.connect(_on_result_recorded)# C722
	ladder.remove_requested.connect(_on_remove_requested)# C722
	%AddButton.pressed.connect(_on_add_pressed)# C722
	name_field.text_submitted.connect(_on_name_submitted)
	%ResetButton.pressed.connect(_on_reset_pressed)

	load_season()


func load_season() -> void:# C734 load function
	if FileAccess.file_exists(save_path):
		season = Season.load_xml(save_path)
	else:
		season = Season.load_xml(starting_season)

	title_label.text = season.title
	refresh()# C735


func refresh() -> void:# C732 refresh the system
	ladder.build(season.teams, points_for_win, points_for_draw) 
	warning_label.text = totals_warning()
	season.save_xml(save_path)# C735


func totals_warning() -> String:# C732 String on the world title and text
	var total_wins := 0# C744 use data and o to calculate the points that they get if they win
	var total_losses := 0# C744 use data and o to calculate the points that they get if they loss
	for team in season.teams:
		total_wins += team.wins# C744 use data to add they together calculate who wins
		total_losses += team.losses
	if total_wins == total_losses:
		return ""
	return "Check your data: %d wins recorded, but %d losses." % [total_wins, total_losses]# C745 


func _on_result_recorded(team: Team, result: String) -> void:# C732 String on result recorded
	team.record(result)# C743 use the data to return it to get loss or win
	message_label.text = "%s: %s recorded." % [team.team_name, result]# C743 use the data to manage the text label and recorded
	refresh()# C735 # C745


func _on_remove_requested(team: Team) -> void:# C741 function to remove the requested
	season.teams.erase(team)
	message_label.text = "%s left the competition." % team.team_name# C743 use the data to manage the text label and compare
	refresh()# C745


func _on_add_pressed() -> void:# C741 the function to add pressed
	add_team(name_field.text)


func _on_name_submitted(submitted_text: String) -> void:# C742 the function is to submitted the name and string the text
	add_team(submitted_text)# C751 submitted the name and make a new team


func add_team(raw_name: String) -> void:# C742 the function is to add the team and string on the raw name 
	var team_name := raw_name.strip_edges()# C751 string a team and add term into the text

	if team_name == "":
		message_label.text = "Type a team name first."# C751 type name into the text that can add a new team
		return# C725

	for existing in season.teams:
		if existing.team_name.to_lower() == team_name.to_lower():# C724
			message_label.text = "%s is already in the competition." % existing.team_name
			return# C725

	season.teams.append(Team.new(team_name))
	name_field.clear()# C724
	message_label.text = "%s joined the competition." % team_name
	refresh()#  C725


func _on_reset_pressed() -> void:# C741 function to reset
	DirAccess.remove_absolute(save_path)
	load_season()# C731 the button label the interface control
	message_label.text = "Season reset."# C724

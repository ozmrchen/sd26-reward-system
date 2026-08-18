class_name Ladder# C712
extends VBoxContainer# C712


signal result_recorded(team: Team, result: String)# C753
signal remove_requested(team: Team)

@export var row_scene: PackedScene # C713


func build(teams: Array[Team], win_value: int, draw_value: int) -> void:# C753
	clear()

	var ordered := sort_teams(teams, win_value, draw_value)# C753
	for i in range(ordered.size()):
		var row: TeamRow = row_scene.instantiate()# C713
		add_child(row)
		row.setup(ordered[i], i + 1, ordered[i].points(win_value, draw_value))# C723
		row.result_recorded.connect(_on_result_recorded)# C723
		row.remove_requested.connect(_on_remove_requested)# C723


func clear() -> void:# C742 the function is to clear the data that can add new data in
	for child in get_children():
		remove_child(child)# C733 remove the data child
		child.queue_free()


static func sort_teams(teams: Array[Team], win_value: int, draw_value: int) -> Array[Team]:# C734 static function
	var ordered: Array[Team] = teams.duplicate()# C713
	ordered.sort_custom(func(a, b): return _is_higher(a, b, win_value, draw_value))# C733 order the data
	return ordered


static func _is_higher(a: Team, b: Team, win_value: int, draw_value: int) -> bool:# C734 static function # C752 static the function and compare who is higher
	var a_points := a.points(win_value, draw_value)
	var b_points := b.points(win_value, draw_value)
	if a_points != b_points:
		return a_points > b_points
	if a.played() != b.played():
		return a.played() < b.played()# C733 return played
	return a.team_name.naturalnocasecmp_to(b.team_name) < 0


func _on_result_recorded(team: Team, result: String) -> void:# C752 recorded the result
	result_recorded.emit(team, result)# C731 recorded


func _on_remove_requested(team: Team) -> void:# C752 remove the requested on the team
	remove_requested.emit(team)# C731 reove the requested

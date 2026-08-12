class_name Team
extends RefCounted



var team_name := ""
var wins := 0
var draws := 0
var losses := 0


func _init(name_in := "", wins_in := 0, draws_in := 0, losses_in := 0) -> void:
	team_name = name_in
	wins = wins_in
	draws = draws_in
	losses = losses_in


func played() -> int:
	return wins + draws + losses


func points(win_value: int, draw_value: int) -> int:
	return wins * win_value + draws * draw_value


func record(result: String) -> void:
	match result:
		"win":
			wins += 1
		"draw":
			draws += 1
		_:
			losses += 1

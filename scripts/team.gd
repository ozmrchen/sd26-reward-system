class_name Team
extends RefCounted

## One team in the competition. A Team knows its own record - how many games it
## has won, drawn and lost - and can work out its own points and games played.
##
## A Team is plain data. It has no idea it is being shown on screen; TeamRow
## does that. Keeping the data apart from the display is what lets us sort,
## save and load teams without touching the interface at all.


var team_name := ""
var wins := 0
var draws := 0
var losses := 0


func _init(name_in := "", wins_in := 0, draws_in := 0, losses_in := 0) -> void:
	team_name = name_in
	wins = wins_in
	draws = draws_in
	losses = losses_in


## Games played is worked out, not stored. If we stored it as well we would have
## two places to keep in step, and one day they would disagree.
func played() -> int:
	return wins + draws + losses


## Points are worked out too, but a Team cannot do it alone: what a win is worth
## is the competition's rule, not the team's. So the caller hands the rule in.
##
## The alternative is to keep a copy of the rule on every team and remember to
## update all of them whenever it changes - which is the same trap as storing
## played(), one size larger.
func points(win_value: int, draw_value: int) -> int:
	return wins * win_value + draws * draw_value


## Add one result to this team's record. Anything that is not a win or a draw
## counts as a loss.
func record(result: String) -> void:
	match result:
		"win":
			wins += 1
		"draw":
			draws += 1
		_:
			losses += 1

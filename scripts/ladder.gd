class_name Ladder
extends VBoxContainer

## Shows the teams in order, best first. The Ladder works out the ORDER and
## builds the rows. It does not decide what a win is worth and it does not save
## anything: when a row reports a button press, the Ladder passes that report
## straight up to App without acting on it.
##
## So there is a chain of command - the row reports, the Ladder relays, App
## decides. Each script has one job, and none of them needs to know how the
## others do theirs.

signal result_recorded(team: Team, result: String)
signal remove_requested(team: Team)

@export var row_scene: PackedScene


## Throw away the old rows and build one row per team, in ladder order.
##
## Rebuilding every row after every change is more work than editing the one row
## that altered, but it is far simpler to get right: there is no way for the
## screen to drift out of step with the data.
##
## App hands the scoring rule in, because App is where it is set. The Ladder
## uses it to order the teams and to work out the number each row displays; it
## never keeps a copy of its own.
func build(teams: Array[Team], win_value: int, draw_value: int) -> void:
    clear()

    var ordered := sort_teams(teams, win_value, draw_value)
    for i in range(ordered.size()):
        var row: TeamRow = row_scene.instantiate()
        # add_child() first so the row's @onready labels exist, then fill it in.
        add_child(row)
        row.setup(ordered[i], i + 1, ordered[i].points(win_value, draw_value)) # C612 i+1
        row.result_recorded.connect(_on_result_recorded)
        row.remove_requested.connect(_on_remove_requested)


func clear() -> void:
    for child in get_children():
        remove_child(child)
        child.queue_free()


## Sort a COPY of the list, so the caller's array keeps the order it had.
##
## sort_custom() wants something it can call with two teams, but _is_higher()
## needs the scoring rule as well. The little "func(a, b)" below is a function
## with no name, written where it is used: it takes the two teams sort_custom()
## offers and passes them on together with the rule.
static func sort_teams(teams: Array[Team], win_value: int, draw_value: int) -> Array[Team]:
    var ordered: Array[Team] = teams.duplicate()
    ordered.sort_custom(func(a, b): return _is_higher(a, b, win_value, draw_value))
    return ordered


## True if team a belongs ABOVE team b on the ladder.
##
## Points decide it. Teams level on points are split by games played (fewer
## games is better - you got the same points from less football), and if that is
## also equal, alphabetically. Without those tie-breakers, level teams would
## swap places at random every time the ladder was rebuilt.
static func _is_higher(a: Team, b: Team, win_value: int, draw_value: int) -> bool:
    var a_points := a.points(win_value, draw_value)
    var b_points := b.points(win_value, draw_value)
    if a_points != b_points:
        return a_points > b_points
    if a.played() != b.played():
        return a.played() < b.played()
    return a.team_name.naturalnocasecmp_to(b.team_name) < 0


func _on_result_recorded(team: Team, result: String) -> void:
    result_recorded.emit(team, result)


func _on_remove_requested(team: Team) -> void:
    remove_requested.emit(team)

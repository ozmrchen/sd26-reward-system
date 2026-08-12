class_name Ladder
extends VBoxContainer


signal result_recorded(team: Team, result: String)
signal remove_requested(team: Team)

@export var row_scene: PackedScene


func build(teams: Array[Team], win_value: int, draw_value: int) -> void:
    clear()

    var ordered := sort_teams(teams, win_value, draw_value)
    for i in range(ordered.size()):
        var row: TeamRow = row_scene.instantiate()
        add_child(row)
        row.setup(ordered[i], i + 1, ordered[i].points(win_value, draw_value))
        row.result_recorded.connect(_on_result_recorded)
        row.remove_requested.connect(_on_remove_requested)


func clear() -> void:
    for child in get_children():
        remove_child(child)
        child.queue_free()


static func sort_teams(teams: Array[Team], win_value: int, draw_value: int) -> Array[Team]:
    var ordered: Array[Team] = teams.duplicate()
    ordered.sort_custom(func(a, b): return _is_higher(a, b, win_value, draw_value))
    return ordered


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

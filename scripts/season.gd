class_name Season
extends RefCounted


var title := "Season"
var teams: Array[Team] = []


static func load_xml(path: String) -> Season:
    var season := Season.new()

    if not FileAccess.file_exists(path):
        push_error("Season file not found: %s" % path)
        return season

    var parser := XMLParser.new()
    if parser.open(path) != OK:
        push_error("Could not open %s" % path)
        return season

    while parser.read() == OK:
        if parser.get_node_type() != XMLParser.NODE_ELEMENT:
            continue

        match parser.get_node_name():
            "season":
                season.title = _attribute(parser, "title", "Season")
            "team":
                var team_name := _attribute(parser, "name", "")
                if team_name == "":
                    continue
                season.teams.append(Team.new(
                    team_name,
                    int(_attribute(parser, "wins", "0")),
                    int(_attribute(parser, "draws", "0")),
                    int(_attribute(parser, "losses", "0")),
                ))

    return season


func save_xml(path: String) -> void:
    var lines: Array[String] = [] 
    lines.append('<?xml version="1.0" encoding="UTF-8"?>')
    lines.append('<season title="%s">' % _escape(title))

    for team in teams:
        lines.append('\t<team name="%s" wins="%d" draws="%d" losses="%d"/>'
            % [_escape(team.team_name), team.wins, team.draws, team.losses])

    lines.append("</season>")

    var file := FileAccess.open(path, FileAccess.WRITE)
    if file == null:
        push_error("Could not write %s (error %d)" % [path, FileAccess.get_open_error()])
        return
    file.store_string("\n".join(lines) + "\n")


static func _attribute(parser: XMLParser, attribute_name: String, fallback: String) -> String:
    if not parser.has_attribute(attribute_name):
        return fallback
    return parser.get_named_attribute_value(attribute_name).strip_edges()


static func _escape(text: String) -> String:
    return text \
        .replace("&", "&amp;") \
        .replace("<", "&lt;") \
        .replace(">", "&gt;") \
        .replace('"', "&quot;") \
        .replace("'", "&apos;")

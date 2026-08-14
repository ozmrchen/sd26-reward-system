class_name Season
extends RefCounted


var title := "Season" #C621 "Season"   # C627 title
var teams: Array[Team] = []# C627 teams # C635 array


static func load_xml(path: String) -> Season:# C636 load # C638 An XML file stores data in elements, marked by opening and closing tags.Elements can hole other elements so the data is nested ruther than flat.
	var season := Season.new()

	if not FileAccess.file_exists(path):
		push_error("Season file not found: %s" % path) # C621 "Season file not found: %s"
		return season

	var parser := XMLParser.new()
	if parser.open(path) != OK:
		push_error("Could not open %s" % path) # C621 "Could not open %s" 
		return season

	while parser.read() == OK:
		if parser.get_node_type() != XMLParser.NODE_ELEMENT:
			continue

		match parser.get_node_name():
			"season":# C634 season
				season.title = _attribute(parser, "title", "Season")
			"team":# C634 team
				var team_name := _attribute(parser, "name", "")# C634 name
				if team_name == "": # C625 ==
					continue
				season.teams.append(Team.new(
					team_name,
					int(_attribute(parser, "wins", "0")), # C631 wins
					int(_attribute(parser, "draws", "0")), # C631 draws
					int(_attribute(parser, "losses", "0")),
				)) # C625 int(_attribute(parser, "wins", "0")),int(_attribute(parser, "draws", "0")),int(_attribute(parser, "losses", "0")),

	return season


func save_xml(path: String) -> void:
	var lines: Array[String] = [] 
	lines.append('<?xml version="1.0" encoding="UTF-8"?>')# C638 An XML file stores data in elements, marked by opening and closing tags.Elements can hole other elements so the data is nested ruther than flat.
	lines.append('<season title="%s">' % _escape(title)) # C625 lines.append

	for team in teams: # C632 for
		lines.append('\t<team name="%s" wins="%d" draws="%d" losses="%d"/>' # C635 append
			% [_escape(team.team_name), team.wins, team.draws, team.losses])

	lines.append("</season>") # C631 season # C635 append
 
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		push_error("Could not write %s (error %d)" % [path, FileAccess.get_open_error()]) # C621 "Could not write %s (error %d)"
		return
	file.store_string("\n".join(lines) + "\n")# C636 store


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
		.replace("'", "&apos;") # C625 .replace

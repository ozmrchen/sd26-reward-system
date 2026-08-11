class_name Season
extends RefCounted

## A competition: a title, and the teams playing in it. A Season also knows how
## to read itself from an XML file and write itself back out again.
##
## The file looks like this:
##
##     <?xml version="1.0" encoding="UTF-8"?>
##     <season title="2026 Junior League">
##         <team name="Riverside Rovers" wins="0" draws="0" losses="0"/>
##     </season>
##
## Every value is an ATTRIBUTE (name="value") rather than text between an
## opening and closing tag. That is a deliberate choice: attributes are far
## easier to read back, because one call gets each one. Storing the same data as
## <team><name>Riverside Rovers</name></team> would work, but reading it means
## tracking which tag you are inside while text arrives separately.

var title := "Season"
var teams: Array[Team] = []


## Read a season from an XML file. If anything is wrong we push an error and
## return an empty Season, so the program carries on instead of crashing.
static func load_xml(path: String) -> Season:
    var season := Season.new()

    if not FileAccess.file_exists(path):
        push_error("Season file not found: %s" % path)
        return season

    var parser := XMLParser.new()
    if parser.open(path) != OK:
        push_error("Could not open %s" % path)
        return season

    # XMLParser does not hand us the whole file at once. We ask for the next
    # piece with read(), then check what kind of piece we were given. We only
    # care about opening tags, so everything else is skipped.
    while parser.read() == OK:
        if parser.get_node_type() != XMLParser.NODE_ELEMENT:
            continue

        match parser.get_node_name():
            "season":
                season.title = _attribute(parser, "title", "Season")
            "team":
                var team_name := _attribute(parser, "name", "")
                if team_name == "":
                    continue  # a team with no name is not worth keeping
                season.teams.append(Team.new(
                    team_name,
                    int(_attribute(parser, "wins", "0")),
                    int(_attribute(parser, "draws", "0")),
                    int(_attribute(parser, "losses", "0")),
                ))

    return season


## Write this season out as XML. Godot can read XML but has no writer, so we
## build the text ourselves, one line at a time.
func save_xml(path: String) -> void:
    var lines: Array[String] = [] 
    # C638 lines 
    # An XML file stores data in elements, marked by opening and closing tags.Elements can hold other elements so the data is nested rather than flat.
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


## Read one attribute off the current tag, or return the fallback if the file
## does not have it. Real files are often missing things; assuming they are not
## is how programs crash on somebody else's data.
static func _attribute(parser: XMLParser, attribute_name: String, fallback: String) -> String:
    if not parser.has_attribute(attribute_name):
        return fallback
    return parser.get_named_attribute_value(attribute_name).strip_edges()


## Five characters mean something special in XML. A team called "Smith & Sons"
## would produce a broken file if we wrote that & straight out, so each one is
## swapped for its "entity". The & has to be replaced FIRST - do it later and we
## would go back and mangle the & in the replacements we had just added.
static func _escape(text: String) -> String: # C613 text String
    return text \
        .replace("&", "&amp;") \
        .replace("<", "&lt;") \
        .replace(">", "&gt;") \
        .replace('"', "&quot;") \
        .replace("'", "&apos;")

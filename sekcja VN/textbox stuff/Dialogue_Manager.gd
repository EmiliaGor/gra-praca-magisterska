extends Node

var dialogue_data = {}

func _ready():
	# Automatically called when the node enters the scene tree. Loads the dialogue JSON file.
	load_dialogue_file("res://dialogue/dialogue.json")

func load_dialogue_file(path: String):
	# Opens and parses the dialogue JSON file into a dictionary.
	var file = FileAccess.open(path, FileAccess.READ)
	if file:
		var text = file.get_as_text()
		var parsed = JSON.parse_string(text)
		if parsed is Dictionary:
			dialogue_data = parsed
		else:
			push_error("Dialogue JSON is not valid.")
	else:
		push_error("Could not load dialogue file at: " + path)

func get_dialogue(sekcja: String, scena: String) -> Array:
	# Returns the dialogue lines for a given NPC and story stage (chapter).
	if sekcja in dialogue_data:
		var npc_dialogue = dialogue_data[sekcja]
		if scena in npc_dialogue:
			print("Loaded dialogue for", sekcja, "stage", scena)
			return npc_dialogue[scena]
	print("No dialogue found for", sekcja, "stage", scena)
	return []

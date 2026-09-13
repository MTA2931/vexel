extends Node

var score := 0
var total_coins := 0
@onready var score_label: Label = $"../CanvasLayer/ScoreLabel"
@onready var level_label: Label = $"../CanvasLayer/LevelLabel"

func _ready():
	print(get_path())
	print(get_parent().get_children())
	score_label.text = "Score: " + str(GameData.score)
	level_label.text = "Level: " + str(GameData.current_level)
	total_coins = get_tree().get_nodes_in_group("coins").size()

func add_score():
	GameData.score += 1
	GameData.level_score += 1
	score_label.text = "Score: " + str(GameData.score)
	if GameData.level_score >= total_coins:
		next_level()

func next_level():
	var current_scene = get_tree().current_scene.scene_file_path
	var file_name = current_scene.get_file()
	var level_name = file_name.get_basename()
	var parts = level_name.split("_")

	if parts.size() != 2:
		return

	var next_level_number = int(parts[1]) + 1
	GameData.level_score = 0
	GameData.current_level = next_level_number
	var next_path = current_scene.get_base_dir() + "/level_" + str(next_level_number) + ".tscn"

	if ResourceLoader.exists(next_path):
		get_tree().change_scene_to_file(next_path)
	else:
		print("YOU WIN !!!")

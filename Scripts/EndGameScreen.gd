extends Control

@onready var final_score_label = $FinalScoreLabel

func _ready() -> void:
	final_score_label.text = "Score: %d" % Global.score

	
func _on_return_to_game_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")


func _on_quit_game_button_pressed() -> void:
	get_tree().quit()

extends Node2D

const EGG = preload("res://Scenes/Egg.tscn")
@onready var score_label = $CanvasLayer/ScoreLabel
@onready var heart = $Heart

var lives := 3
var milestones = [10, 20, 50, 100]
var egg_speed = 300

signal milestone_reached(score: int)


func _ready() -> void:
	Global.score = 0
	milestone_reached.connect(_on_milestone_reached)

func _on_timer_timeout() -> void:
	var new_egg = EGG.instantiate()
	var random_x = randf_range(0, get_viewport_rect().size.x)
	new_egg.position = Vector2(random_x, -100)
	new_egg.scale *= 2
	add_child(new_egg)

func add_score(points: int = 1):
	Global.score += points
	score_label.text = "%d" % Global.score
	
	# popping the milestones, and checking score to see if reached
	while milestones.size() > 0 and Global.score >= milestones[0]:
		# if reached increase speed
		milestone_reached.emit(milestones.pop_front())
		
func _on_milestone_reached(_score: int):
	egg_speed += 100.0

func remove_life(fail: int = 1):
	lives -= fail
	
	
	# Check if at 0 then show end screen
	if lives == 2:
		heart.play("Half")
	elif lives == 1:
		heart.play("Quarter")
	elif lives == 0:
		heart.play("Empty")
		get_tree().change_scene_to_file("res://Scenes/EndGameScreen.tscn")
	
	
	
	

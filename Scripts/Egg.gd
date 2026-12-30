extends Area2D


@onready var egg_sprite = $AnimatedSprite2D
@onready var crack = $Crack
@onready var picked = $PickedUp

@export var ground_y: float = 320.0  # set to your ground's Y position
var is_falling := false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y += get_tree().current_scene.egg_speed * delta
	if global_position.y >= ground_y - 30:
		break_egg()
	

func _on_body_shape_entered(_body_rid: RID, body: Node2D, _body_shape_index: int, _local_shape_index: int) -> void:
	if body.name == "Player" and not is_falling:		
		is_falling = true  # prevents scoring twice
		get_tree().current_scene.add_score(1)
		set_deferred("monitoring", false)
		set_physics_process(false)
		set_process(false)
		hide()
		# play sound
		picked.play()
		await picked.finished
		queue_free()

func break_egg() -> void:
	if is_falling:
		return
	is_falling = true
	# play crack sound
	crack.play()
	get_tree().current_scene.remove_life(1)
	set_deferred("monitoring", false)
	set_physics_process(false)
	set_process(false)
	egg_sprite.play("Fall")
	await egg_sprite.animation_finished
	queue_free()

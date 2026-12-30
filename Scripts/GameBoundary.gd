extends StaticBody2D

func _ready():
	var size = get_viewport_rect().size
	add_wall(Vector2.RIGHT, Vector2.ZERO)        # left
	add_wall(Vector2.LEFT, Vector2(size.x, 0))   # right
	add_wall(Vector2.UP, Vector2(0, size.y))     # bottom

func add_wall(normal: Vector2, pos: Vector2):
	var shape = WorldBoundaryShape2D.new()
	shape.normal = normal
	var collision = CollisionShape2D.new()
	collision.shape = shape
	collision.position = pos
	add_child(collision)

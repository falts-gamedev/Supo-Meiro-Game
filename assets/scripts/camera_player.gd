extends Camera3D
@export var target: Node3D
@export var smooth: float = 5
@export var min_x: float = 0
@export var max_x: float = 408

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not target.dead:
		position.x = clamp(lerpf(position.x, target.position.x, smooth * delta), min_x, max_x)

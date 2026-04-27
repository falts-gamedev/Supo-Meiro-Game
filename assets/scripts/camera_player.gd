extends Camera3D
@onready var player = $"../../entities/player"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not player.dead:
		position.x = lerpf(position.x, player.position.x, 5 * delta)

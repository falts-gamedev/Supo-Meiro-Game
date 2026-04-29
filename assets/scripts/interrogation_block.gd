extends StaticBody3D

@export var item_path: String = "none"
@export var times: int = 1
var interacted_texture_path = "res://assets/textures/EmptyBlock.png"
var interacted = false

func _ready() -> void:
	var mater = $MeshInstance3D.get_surface_override_material(0).duplicate()
	$MeshInstance3D.set_surface_override_material(0, mater)
	
func _on_player_detect_body_entered(body: Node3D) -> void:
	if body.name == "player":
		interact()

func interact():
	if !interacted:
		$AnimationPlayer.play("interact")
		interacted = true
		for i in range(times):
			spawn_item()
			await get_tree().create_timer(0.01).timeout
			
		#$MeshInstance3D.albedo_texture = load(interacted_texture_path)

func spawn_item():
	if item_path == "none":
		return
	var item = load(item_path)
	if item == null:
		printerr("Item de ",self, " não foi encontrado.")
		return
	var entitiesNode = get_tree().get_first_node_in_group("entitiesNodeParent")
	
	var item_inst = item.instantiate() as Node3D
	entitiesNode.add_child(item_inst)
	item_inst.position = position
	item_inst.position.y = position.y + 1
	
	item_inst.linear_velocity.y += 5
	if %player:
		if (%player.global_position.x - global_position.x) < 0:
			item_inst.linear_velocity.x += 5
		else:
			item_inst.linear_velocity.x += -5
	else:
		item_inst.linear_velocity.x += 5
	

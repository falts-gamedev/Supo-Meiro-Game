extends Area3D

func turn_hurtbox(mode: bool):
	set_collision_mask_value(6, mode)

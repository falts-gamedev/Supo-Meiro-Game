extends StaticBody3D

func destroy():
	await get_tree().create_timer(0.1).timeout
	$CollisionShape3D.set_deferred("disabled", true)
	$MeshInstance3D.visible = false
	$particle.restart()
	$breaksound.play()
	await $particle.finished
	queue_free()

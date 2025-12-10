extends Area3D

var SPEED := 20
var can_move := true
var damaged := false

func _ready() -> void:
	position.x = randf_range(-10, 10)
	var random_scale = randf_range(1,3)
	scale = Vector3(random_scale, random_scale, random_scale)

func _physics_process(delta: float) -> void:
	if can_move:
		position.z += SPEED * delta
		rotate_x(1.5 * delta)
		rotate_z(1.5 * delta)
		if position.z > 10:
			queue_free()

func _on_area_entered(area: Area3D) -> void:
	if "destroy" in area:
			area.destroy()
	if not damaged:
		damaged = true
		$AudioStreamPlayer3D.play()
		can_move = false
		$meteor_detailed.material_overlay.set_shader_parameter("progress",1.0)
		await get_tree().create_timer(0.4).timeout
		queue_free()


func _on_body_entered(_Player: CharacterBody3D) -> void:
	get_tree().quit()

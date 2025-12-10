extends Area3D

var SPEED := 5

func _ready() -> void:
	var random_scale = randi_range(1,3)
	scale = Vector3(random_scale,random_scale,random_scale)
	rotate_y(randf_range(0,TAU))
	$Meshes.get_children().pick_random().show()
	
	position.y = -2

func _physics_process(delta: float) -> void:
	position.z += SPEED * delta

func set_xz_pos(x: float, z: float):
	position.x = x
	position.z = z


func _on_visible_on_screen_notifier_3d_screen_exited() -> void:
	queue_free()

func _on_body_entered(_player: CharacterBody3D) -> void:
	get_tree().quit()

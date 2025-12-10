extends Node3D

func _ready() -> void:
	$MeshInstance3D.mesh.material.albedo_color = "#799dff"

func _physics_process(delta: float) -> void:
	$MeshInstance3D.rotate_y(2 * delta)
	$MeshInstance3D.position.x += 1 * delta

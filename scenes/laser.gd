extends Area3D

var SPEED := 20
var can_move := true

func _ready() -> void:
	scale = Vector3(0.1,0.1,0.1)
	$AudioStreamPlayer3D.play()
	var tween = get_tree().create_tween()
	tween.tween_property(self, "scale", Vector3.ONE, 0.3)

func _physics_process(delta: float) -> void:
	if can_move:
		position.z -= SPEED * delta
		if position.z <= -200:
			queue_free()

func destroy():
	can_move = false
	$Red.material_overlay.set_shader_parameter("progress", 1.0)
	await get_tree().create_timer(0.4).timeout
	queue_free()

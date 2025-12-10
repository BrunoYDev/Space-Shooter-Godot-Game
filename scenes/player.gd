extends CharacterBody3D

const SPEED = 5.0
var direction: float

signal shoot_laser(pos: Vector3)

func _physics_process(delta: float) -> void:
	move_player(delta)
	shoot()

func move_player(delta: float):
	direction = Input.get_axis("left","right");
	velocity.x = direction * SPEED
	$craft_speederB.rotation.z = move_toward($craft_speederB.rotation.z, -direction/2, delta * 2)
	velocity.y = sin(Time.get_ticks_msec() / 500.0) / 5.0 + sin(Time.get_ticks_msec() / 700.0) / 10.0
	move_and_slide()

func shoot():
	if Input.is_action_just_pressed("shoot"):
		shoot_laser.emit(global_position)

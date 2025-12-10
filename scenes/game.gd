extends Node3D

var laser_scene: PackedScene = preload("res://scenes/laser.tscn")
var meteor_scene: PackedScene = preload("res://scenes/meteor.tscn")
var obstacle_scene: PackedScene = preload("res://scenes/obstacle.tscn")

var game_size = {
	'left': -20,
	'right': 20,
	'front': -20,
	'back': -80,
}

func _ready() -> void:
	for i in randi_range(50,60):
		var obstacle = obstacle_scene.instantiate()
		obstacle.set_xz_pos(
			randf_range(game_size['left'], game_size['right']),
			randf_range(game_size['front'], game_size['back'])
		)
		$Obstacles.add_child(obstacle)

func _on_player_shoot_laser(pos: Vector3) -> void:
	var laser: Area3D = laser_scene.instantiate()
	laser.position = pos + Vector3(0,0,-0.8)
	$Lasers.add_child(laser)

func _on_meteor_timer_timeout() -> void:
	var meteor: Area3D = meteor_scene.instantiate()
	meteor.position.z = -100
	$Obstacles.add_child(meteor)


func _on_obstacle_timer_timeout() -> void:
	for i in randi_range(3,6):
		var obstacle = obstacle_scene.instantiate()
		obstacle.set_xz_pos(
			randf_range(game_size['left'], game_size['right']),
			randf_range(game_size['front'], game_size['back'])
		)
		$Obstacles.add_child(obstacle)

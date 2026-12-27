extends Node2D

@export var enemy_scene: PackedScene
@export var spawn_delay: float = 2.0
@export var spawn_distance: float = 500.0

func _ready() -> void:
	var timer = Timer.new()
	timer.wait_time = spawn_delay
	timer.autostart = true
	timer.timeout.connect(spawn_enemy)
	add_child(timer)

func spawn_enemy() -> void:
	var player = get_tree().get_first_node_in_group("player") as Node2D
	if player == null or enemy_scene == null or Global.EnemyCount >= 30:
		return

	var enemy = enemy_scene.instantiate()
	var offset = Vector2.from_angle(randf() * TAU) * spawn_distance
	
	Global.EnemyCount += 1
	enemy.global_position = player.global_position + offset
	add_child(enemy)

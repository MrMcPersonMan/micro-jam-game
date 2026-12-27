extends Node2D
class_name spawner

const enemy_scene1 = preload("res://scenes/enemies/cowEnemy.tscn")
const enemy_scene2 = preload("res://scenes/enemies/ostrich.tscn")
const enemy_scene3 = preload("res://scenes/enemies/whale.tscn")
>>>>>>> 44df97e976ad090516d579421ca652b6562ec627
@export var spawn_delay: float = 2.0
@export var spawn_distance: float = 500.0

@export var whaleFrequencyCurve:Curve
@export var ostrichFrequencyCurve:Curve
var timer:Timer

func _ready() -> void:
	timer = Timer.new()
	timer.wait_time = spawn_delay
	timer.autostart = true
	timer.timeout.connect(spawn_enemy)
	add_child(timer)

func map_to_unit_rational(x: float, k: float = 1.0) -> float:
	x = maxf(x, 0.0)
	return x / (x + k)

func spawn_enemy() -> void:
	print("spawning enemy")
	var player = get_tree().get_first_node_in_group("player") as Node2D
	if player == null or enemy_scene1 == null or Global.EnemyCount >= 30:
		return
	
	var enemy
	var offset
	
	var randomVal = randf()
	var amountForWhale = whaleFrequencyCurve.sample(map_to_unit_rational(Global.score,30))
	var amountForOst = ostrichFrequencyCurve.sample(map_to_unit_rational(Global.score,30))
	print("randNum: ",randomVal," amount for whale: ",amountForWhale," amount for ostrich: ",amountForOst)
	
	
	if  amountForWhale > randomVal:
		print("whale")
		enemy = enemy_scene3.instantiate()
		offset = Vector2.from_angle(randf() * TAU) * spawn_distance
	elif amountForOst > randomVal:
		print("ostrich")
		enemy = enemy_scene2.instantiate()
		offset = Vector2.from_angle(randf() * TAU) * spawn_distance
	else:
		print("cow")
		enemy = enemy_scene1.instantiate()
		offset = Vector2.from_angle(randf() * TAU) * spawn_distance	
	
	
	Global.EnemyCount += 1
	enemy.global_position = player.global_position + offset
	add_child(enemy)

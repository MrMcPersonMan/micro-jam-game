extends Area2D

var SPEED = 2.5
var damage = 5
var direction: Vector2

func _ready() -> void:
	var player = get_tree().get_first_node_in_group("player") as Node2D
	$Dissapearance.start()
	#set_collision_layer_value(4,true)

	look_at(player.global_position)

func _physics_process(_delta: float) -> void:
	global_position += direction * SPEED

func hit(_playerPosition):
	queue_free()
	print("projectile hit")
	
	return damage
	

func _on_dissapearance_timeout() -> void:
	queue_free()


		

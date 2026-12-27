extends Area2D

var SPEED = 25
var damage = 5
var direction: Vector2

func _ready() -> void:
	var player = get_tree().get_first_node_in_group("player") as Node2D
	$Dissapearance.start()
	set_collision_layer_value(4,true)

	look_at(player.global_position)

func _physics_process(_delta: float) -> void:
	global_position += direction * SPEED

func hit(playerPosition):
	queue_free()
	
	return 5
	

func _on_dissapearance_timeout() -> void:
	queue_free()


		

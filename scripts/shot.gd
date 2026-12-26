extends Area2D

var SPEED = 15
var direction:Vector2

func _ready() -> void:
	$Dissapearance.start()

func _physics_process(delta: float) -> void:
	global_position += direction * SPEED


	


func _on_dissapearance_timeout() -> void:
	queue_free()

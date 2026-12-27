extends Area2D

var SPEED = 15
var direction: Vector2
var damage = 10

func _ready() -> void:
	$Dissapearance.start()
	body_entered.connect(_on_body_entered)
	look_at(get_global_mouse_position())

func _physics_process(_delta: float) -> void:
	global_position += direction * SPEED
func _on_body_entered(body: Node2D) -> void:
	if body.has_method("take_hit"):
		body.take_hit(direction, damage)
		queue_free()

func _on_dissapearance_timeout() -> void:
	queue_free()


		

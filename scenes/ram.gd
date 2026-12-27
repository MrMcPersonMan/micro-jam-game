extends Area2D

var SPEED = 12
var direction: Vector2
var already_hit = []

func _ready() -> void:
	rotation = direction.angle()
	$Disappear.start()
	$Disappear.timeout.connect(queue_free)
	body_entered.connect(_on_body_entered)

func _physics_process(_delta: float) -> void:
	global_position += direction * SPEED

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("take_hit") and not already_hit.has(body):
		already_hit.append(body)

		body.take_hit(direction, 20, 3.0)


func _on_disappear_timeout() -> void:
	queue_free()


func _on_dissapear_timeout():
	pass # Replace with function body.

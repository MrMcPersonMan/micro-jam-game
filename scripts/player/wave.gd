extends Area2D
var damage = 15
var acceleration = Vector2(0.25,0.25)
func _ready() -> void:
	$death.start()
	
func _process(delta: float) -> void:
	
	scale += acceleration
	modulate.a -= 0.012
	acceleration *= 0.99

func _on_body_entered(body: Node2D) -> void:
	var direction = (body.global_position-global_position).normalized()
	if body.has_method("take_hit"):
		body.take_hit(direction,damage, 1.5)
		


func _on_death_timeout() -> void:
	queue_free()

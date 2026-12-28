extends Area2D
var damage = 10
var direction: Vector2
var enemies
var speed = 1
var currentEnemy
func _ready() -> void:
	currentEnemy = findTarget()
	$look.start()
	$die.start()
	
func _process(delta: float) -> void:
	if not currentEnemy:
		currentEnemy = findTarget()
	if currentEnemy == null:
		queue_free()
	direction = (currentEnemy.global_position-global_position).normalized()
	global_position += direction*speed
	
func pythagorous(x,y):
	var value = sqrt(int(x)**2+int(y)**2)
	return(value)

func findTarget():
	enemies = get_tree().get_nodes_in_group("enemy")
	var minDist = 100000
	var count = 0
	var index = -1
	for enemy in enemies:
		var distance = pythagorous(enemy.global_position.y - position.y, enemy.global_position.x - position.x)
		if distance  < minDist:
			minDist = distance
			index = count
		count += 1
	
	if index == -1:
		return null
	if enemies[index]:
		return(enemies[index])
	else:
		return null

func _on_die_timeout() -> void:
	queue_free()


func _on_look_timeout() -> void:
	currentEnemy = findTarget()


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		if body.has_method("take_hit"):
			body.take_hit(direction, damage)
			queue_free()

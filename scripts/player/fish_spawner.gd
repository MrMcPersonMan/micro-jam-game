extends Node2D
var spawning = false
const FISH = preload("uid://baxa056ilvt6e")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_player_pisces_sig() -> void:
	spawning = !spawning
	if spawning:
		$timer.start()
		
	else:
		$timer.stop()
	

func _on_timer_timeout() -> void:
	spawnFish()

func spawnFish():
	var fih = FISH.instantiate()
	fih.global_position = global_position
	get_tree().root.add_child(fih)
	

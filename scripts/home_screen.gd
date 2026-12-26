extends Node2D
signal story
signal start
signal credits
signal settings
const MAIN = preload("res://scenes/mainLoop/main.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	show()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_pressed() -> void:
	var game = MAIN.instantiate()
	get_tree().get_root().add_child(game)
	queue_free()

func _on_story_pressed() -> void:
	story.emit()


func _on_credits_pressed() -> void:
	credits.emit()
	


func _on_settings_pressed() -> void:
	settings.emit()

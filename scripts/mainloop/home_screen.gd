extends Node2D
signal story

signal credits
signal settings
const MAIN = preload("res://scenes/mainLoop/main.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.menu.connect(menu)
	show()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func menu(why:Global.Why):
	show()
	var game = get_node("../root")
	game.queue_free()
	$MenuMusic.play()


func _on_play_pressed() -> void:
	$MenuMusic.stop()
	var game = MAIN.instantiate()
	Global.start.emit()
	get_tree().get_root().add_child(game)
	hide()

func _on_story_pressed() -> void:
	story.emit()


func _on_credits_pressed() -> void:
	credits.emit()
	


func _on_settings_pressed() -> void:
	settings.emit()

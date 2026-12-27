extends Node2D
signal story

signal credits
signal settings
const MAIN = preload("res://scenes/mainLoop/main.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.menu.connect(menu)
	Global.reset.connect(reset)
	show()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func menu():
	$score.text = "last score: "+str(Global.score)
	if Global.score >= Global.highScore:
		Global.highScore = Global.score
		$"high score".text = "high score: "+str(Global.highScore)
	show()
	var game = get_parent().get_child(2)
	game.queue_free()
	$MenuMusic.play()


func reset():
	var game = get_parent().get_child(2)
	print("deleting: ",game)
	game.queue_free()
	var game2 = MAIN.instantiate()
	Global.start.emit()
	get_tree().get_root().add_child(game2)
	get_tree().paused = false

func _on_play_pressed() -> void:
	$MenuMusic.stop()
	var game = MAIN.instantiate()
	Global.start.emit()
	get_tree().get_root().add_child(game)
	get_tree().paused = false
	hide()

func _on_story_pressed() -> void:
	story.emit()


func _on_credits_pressed() -> void:
	credits.emit()
	


func _on_settings_pressed() -> void:
	settings.emit()

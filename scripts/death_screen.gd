extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	Global.death.connect(start)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start():
	position = Vector2($"../player".global_position.x -1152/4, $"../player".global_position.y -648/4)
	$Score.text = "Score: " + str(Global.score)
	show()
func _on_main_menu_pressed() -> void:
	Global.menu.emit()


func _on_replay_pressed() -> void:
	Global.reset.emit()

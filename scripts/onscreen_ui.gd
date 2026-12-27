extends Control

@onready var bar1 = $ProgressBar
@onready var bar2 = $ProgressBar2
@onready var label = $Label
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	bar1.value = Global.playerHealth
	bar1.max_value = Global.playerMaxHealth
	
	bar2.value = Global.playerXp
	bar2.max_value = Global.playerLevel*10 + 10
	
	label.text = "level:" + str(Global.playerLevel)


func _on_button_pressed() -> void:
	Global.pause.emit()

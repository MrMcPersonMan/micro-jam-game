extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Global.upgradeScreen.connect(display)
	var upgrades:Array[SpecialAbility] = Global.getUpgrades()

func display():
	show()

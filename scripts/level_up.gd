extends Control

@export var nullAbility:SpecialAbility
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	Global.upgradeScreen.connect(display)




func display():
	show()
	
	var possibleUpgrades = Global.getUpgrades()
	
	if len(possibleUpgrades) < 4:
		for i in range(4 - len(possibleUpgrades)):
			possibleUpgrades.append(nullAbility)
			
	possibleUpgrades.shuffle()
	
	$"button template".setup(possibleUpgrades.pop_back())
	$"button template2".setup(possibleUpgrades.pop_back())
	$"button template3".setup(possibleUpgrades.pop_back())
	$"button template4".setup(possibleUpgrades.pop_back())
	
func resume():
	hide()
	Global.finishedUpgrade.emit()


	

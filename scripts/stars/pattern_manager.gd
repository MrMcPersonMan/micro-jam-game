extends Node

const LEFT = Vector2i(-1,0)
const RIGHT = Vector2i(1,0)
const UP = Vector2i(0,-1)
const DOWN = Vector2i(0,1)



var grid:Node

func _ready() -> void:
	Global.unlockAbility.connect(newAbility)
	grid = get_parent()


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("castSpell"):
		handlePattern(grid.directionList)
		grid.reset()

func newAbility(ability:SpecialAbility):
	Global.unlockedPatterns.append(ability)

func handlePattern(list:Array):
	
	for abil in Global.unlockedPatterns:
		if abil.patternList == list:
			abil.execute()
			return
		else:
			print(abil.patternList," does not equal ",list)

	Global.incorrect.emit()
	print("incorrect")

func checkPattern(pattern:Array):
	for abil in Global.unlockedPatterns:
		if abil.patternList == pattern:
			Global.currentlyCorrect = abil
			print("currently allowed")
			return
		else:
			print(abil.patternList," is not ",pattern)
	Global.currentlyCorrect = null
	print("currently not allowed")

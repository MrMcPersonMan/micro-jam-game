extends Node

const LEFT = Vector2i(-1,0)
const RIGHT = Vector2i(1,0)
const UP = Vector2i(0,-1)
const DOWN = Vector2i(0,1)

var patterns:Dictionary[Array,Global.Ability] = {}

var grid:Node

func _ready() -> void:
	Global.unlockAbility.connect(newAbility)
	grid = get_parent()


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("castSpell"):
		handlePattern(grid.directionList)
		grid.reset()

func newAbility(ability:Global.Ability):
	var key = Global.allPatterns.find_key(ability)
	patterns.set(key,ability)

func handlePattern(list):
	print(list)
	
	if list in patterns:
		Global.doAbility.emit(patterns[list])
		print(patterns[list])
	else:
		Global.incorrect.emit()
		print("incorrect")
	

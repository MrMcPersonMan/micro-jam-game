extends Resource

class_name SpecialAbility

enum DIR{LEFT, RIGHT, UP, DOWN}

var conversionDict = {
	DIR.LEFT:Vector2i(-1,0),
	DIR.RIGHT:Vector2i(1,0),
	DIR.UP:Vector2i(0,-1),
	DIR.DOWN:Vector2i(0,1),
}

@export var name:String

@export var combo:Array[DIR]

@export var ability:Global.Ability

@export var callable:Callable = Callable()

func run():
	pass

var patternList:
	get:
		return combo.map(func(n): return conversionDict[n]) as Array[Vector2i]
		
func execute():
	run()
	if not callable.is_null():
		callable.call()
	Global.doAbility.emit(ability)

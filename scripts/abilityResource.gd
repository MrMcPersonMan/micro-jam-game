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
@export var reverseCombo:Array[DIR]

@export var ability:Global.Ability

@export_multiline() var description:String = ""

@export var image:Texture2D
@export var icon:Texture2D

var onCooldown:bool = false

var patternList:
	get:
		return combo.map(func(n): return conversionDict[n]) as Array[Vector2i]

var patternList2:
	get:
		return reverseCombo.map(func(n): return conversionDict[n]) as Array[Vector2i]

func execute():
	print("executing: ",self)
	Global.requestAbility.emit(self)

extends Node2D
class_name  Star
const offsetRange = 15



@onready var marker = $rotater/offset
@onready var outline = $rotater/offset/Sprite2D2
@onready var rotater = $rotater
@onready var star = $rotater/offset/Sprite2D
@onready var layer := get_parent() as TileMapLayer
var touchingPlayer:bool = false
var partOfPath:bool=false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	outline.hide()
	marker.position = Vector2(randf()*2*offsetRange - offsetRange,randf()*2*offsetRange - offsetRange)
	resetCol()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("place") and touchingPlayer:
		if layer:
			collour(layer.newPoint(position,marker.global_position))
	
	#move stars slightly will mess up lines
	#rotater.rotate(delta * 0.1)
	#marker.rotate(delta * -0.1)


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.get_parent() is Player:
	
		touchingPlayer = true
		outline.show()

func collour(connected:bool):
	if connected:
		print("editing material")
		star.set_instance_shader_parameter("color", layer.connectedCol)

func resetCol():
	star.set_instance_shader_parameter("color", layer.baseCol)



func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.get_parent() is Player:
		touchingPlayer = false
		outline.hide()

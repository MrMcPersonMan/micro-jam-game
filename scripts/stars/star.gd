extends Node2D

const offsetRange = 30

@onready var marker = $rotater/offset
@onready var outline = $rotater/offset/Sprite2D2
@onready var rotater = $rotater
var touchingPlayer:bool = false
var partOfPath:bool=false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	outline.hide()
	marker.position = Vector2(randf()*2*offsetRange - offsetRange,randf()*2*offsetRange - offsetRange)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("place") and touchingPlayer:
		var layer := get_parent() as TileMapLayer
		if layer:
			layer.newPoint(position,marker.global_position)
	
	#move stars slightly will mess up lines
	#rotater.rotate(delta * 0.1)
	#marker.rotate(delta * -0.1)


func _on_area_2d_area_entered(_area: Area2D) -> void:
	
	touchingPlayer = true
	outline.show()





func _on_area_2d_area_exited(_area: Area2D) -> void:
	touchingPlayer = false
	outline.hide()

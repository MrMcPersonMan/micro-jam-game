extends Node2D


var touchingPlayer:bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("place") and touchingPlayer:
		var layer := get_parent() as TileMapLayer
		if layer:
			layer.newPoint(position)


func _on_area_2d_area_entered(_area: Area2D) -> void:
	
	touchingPlayer = true





func _on_area_2d_area_exited(_area: Area2D) -> void:
	touchingPlayer = false

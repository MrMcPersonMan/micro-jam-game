extends Sprite2D
var shown = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if shown == true:
		
		scale *= 1.025
		modulate.a -= 0.02
		





func _on_dissapearance_timeout() -> void:
	hide()
	shown = false
	scale.x = 1
	scale.y = 1
	modulate = "ffffff"
	

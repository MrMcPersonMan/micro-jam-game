extends Control

var myAbility:SpecialAbility

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Button3.pressed.connect(_on_button)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func setup(ability:SpecialAbility):
	myAbility = ability
	$Label.text = ability.name
	$description.text = ability.description


func _on_button() -> void:
	print("clicked")
	Global.unlockAbility.emit(myAbility)
	Global.finishedUpgrade.emit()
	get_parent().resume()
	


func _on_button_3_pressed() -> void:
	_on_button()

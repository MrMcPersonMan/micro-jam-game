extends Control



@onready var bar1 = $ProgressBar
@onready var bar2 = $ProgressBar2
@onready var label = $Label

const template = preload("res://scenes/upgrade_template.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.unlockAbility.connect(addAbility)
	Global.death.connect(death)
	
func death():
	hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	bar1.value = Global.playerHealth
	bar1.max_value = Global.playerMaxHealth
	
	bar2.value = Global.playerXp
	bar2.max_value = Global.playerLevel*15 + 20
	
	label.text = "level:" + str(Global.playerLevel)
	
	if Input.is_action_just_pressed("pause"):
		_on_button_button_down()
		
	if Global.currentlyCorrect:
		$TextureRect.texture = Global.currentlyCorrect.icon
		$TextureRect.show()
	else:
		$TextureRect.hide()




func _on_button_button_down() -> void:
	
	Global.gamePaused = not Global.gamePaused

func addAbility(ability:SpecialAbility):
	print("adding: ",ability)
	var newNode = template.instantiate()
	newNode.setup(ability.name,ability.description,ability.image,ability)
	$Panel/VBoxContainer/ScrollContainer/VBoxContainer.add_child(newNode)
	

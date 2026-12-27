extends Panel
class_name UpgradeTemplate

var myAbility:SpecialAbility

func setup(nname:String,description:String,tex:Texture2D,abil:SpecialAbility) -> void:
	Global.requestAbility.connect(request)
	$Label.text = nname
	$Label2.text = description
	print("adding texture: ",tex)
	$TextureRect.texture = tex
	myAbility = abil

func request(ability:SpecialAbility):
	
	if not ability == myAbility:
		print(ability," is not ",myAbility)
		return
	
	if myAbility.onCooldown:
		return
	
	print("actually doing ",ability)
	get_parent().move_child(self, -1)
	$ProgressBar.show()
	myAbility.onCooldown = true
	$Timer.start()
	Global.doAbility.emit(myAbility.ability)

func _process(_delta: float) -> void:
	if myAbility.onCooldown:
		$ProgressBar.value = $Timer.time_left/$Timer.wait_time
	


func _on_timer_timeout() -> void:
	print("broadcasting reset hint ")
	myAbility.onCooldown = false
	Global.resetHint.emit()
	$ProgressBar.hide()
	

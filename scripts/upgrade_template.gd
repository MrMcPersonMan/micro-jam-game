extends Panel
class_name UpgradeTemplate



func setup(nname:String,description:String,tex:Texture2D) -> void:
	$Label.text = nname
	$Label2.text = description
	print("adding texture: ",tex)
	$TextureRect.texture = tex

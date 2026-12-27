extends Panel
class_name UpgradeTemplate



func setup(nname:String,description:String,pattern:Array) -> void:
	$Label.text = nname
	$Label2.text = description
	#$Line2D.setup(pattern)

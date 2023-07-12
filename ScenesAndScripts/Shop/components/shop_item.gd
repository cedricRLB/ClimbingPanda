extends TextureButton

@export var price : int
@export var texture : Texture
@export var itemName : String

func _ready():
	$Name.text = itemName
	if price == 0:
		$HBoxContainer/Price.text = "FreeTrad"
	else:
		$HBoxContainer/Price.text = Misc.formatPrice(price)
	$HBoxContainer/Curency.texture = texture

func _on_pressed():
	pass # Replace with function body.

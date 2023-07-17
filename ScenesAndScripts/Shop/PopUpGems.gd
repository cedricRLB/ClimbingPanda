extends Control

func init(ammount,arr_labelChest,texture,price2):
	$FondPopUp/RarityLabel.text = arr_labelChest[0]
	$FondPopUp/RarityLabel/ChestLabel.text = arr_labelChest[1]
	$FondPopUp/TextureItem.texture = load(texture)
	$FondPopUp/Open/Price.text = Misc.formatPrice(ammount)
	$FondPopUp/Open/Price2.text = str(price2)+" $"

func exit():
	self.hide()

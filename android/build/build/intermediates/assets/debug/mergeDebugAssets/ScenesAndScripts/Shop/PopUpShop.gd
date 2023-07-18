extends Control

func init(price,arr_labelChest,texture):
	$FondPopUp/RarityLabel.text = arr_labelChest[0]
	$FondPopUp/RarityLabel/ChestLabel.text = arr_labelChest[1]
	$FondPopUp/TextureItem.texture = load(texture)
	$FondPopUp/Open/Price.text = str(price)
	if price > Balance.getGems():
		$FondPopUp/Open.disabled = true;
		$FondPopUp/Open.modulate = "666666"
	else :
		$FondPopUp/Open.disabled = false;
		$FondPopUp/Open.modulate = "ffffff"

func exit():
	self.hide()

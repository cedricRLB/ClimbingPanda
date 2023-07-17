extends Control


# Called when the node enters the scene tree for the first time.
func initPopup(price,arr_labelChest,textureChest):
	$PopUpShop.init(price,arr_labelChest,textureChest)
	$PopUpShop.show()

func initPopupGems(ammount,arr_labelChest,textureChest,price):
	$PopUpGems.init(ammount,arr_labelChest,textureChest,price)
	$PopUpGems.show()

extends Control

var ChestPrices = [50,150,500]
var ChestLabels = [["CommonTrad","ChestTrad"],["RareTrad","ChestTrad"],["LegendaryTrad","ChestTrad"]]
var ChestTextures = ["res://icon.svg","res://icon.svg","res://icon.svg"]

var GemsAmmounts = [500,2000,10000]
var GemsLabels = [["FirstGemOffer","GemsTrad"],["SecondGemOffer","GemsTrad"],["ThirdGemOffer","GemsTrad"]]
var GemsTextures = ["res://icon.svg","res://icon.svg","res://icon.svg"]
var GemsPrice = [0.99,2.99,9.99]

func _ready():
	$ChestContainer/Chest1/Price.text = Misc.formatPrice(ChestPrices[0])
	$ChestContainer/Chest2/Price.text = Misc.formatPrice(ChestPrices[1])
	$ChestContainer/Chest3/Price.text = Misc.formatPrice(ChestPrices[2])
	
	$OffersContainer/Pannel1/Icon/Ammount.text = Misc.formatPrice(GemsAmmounts[0])
	$OffersContainer/Pannel2/Icon/Ammount.text = Misc.formatPrice(GemsAmmounts[1])
	$OffersContainer/Pannel3/Icon/Ammount.text = Misc.formatPrice(GemsAmmounts[2])
	$OffersContainer/Pannel1/Price/Label.text = str(GemsPrice[0])+" $"
	$OffersContainer/Pannel2/Price/Label.text = str(GemsPrice[1])+" $"
	$OffersContainer/Pannel3/Price/Label.text = str(GemsPrice[2])+" $"

func _process(delta):
	pass


func _on_chest_pressed(nbChest):
	get_parent().get_parent().initPopup(ChestPrices[nbChest-1],ChestLabels[nbChest-1],ChestTextures[nbChest-1])

func _on_gem_pressed(nbGems):
	get_parent().get_parent().initPopupGems(GemsAmmounts[nbGems-1],GemsLabels[nbGems-1],GemsTextures[nbGems-1],GemsPrice[nbGems-1])

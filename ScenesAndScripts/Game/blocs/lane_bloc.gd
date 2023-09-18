extends Node2D

var texture0 = preload("res://Ressources/img/Game/BB1.png")
var texture1 = preload("res://Ressources/img/Game/BB2.png")
var texture2 = preload("res://Ressources/img/Game/BB3.png")

var tex_1 = preload("res://Ressources/img/icons/coin@3x.png")
var tex_2 = preload("res://Ressources/img/Game/rocket.png")
var tex_3 = preload("res://Ressources/img/Game/shield.png")


var rand = RandomNumberGenerator.new()
var coinProb = 100
var boostProb = 105
var shieldProb = 110
var itemPresent = 0 #0: null, 1: coin, 2: rocket, 3: shield

func _ready():
	rand.randomize()
	$Sprite2D.texture = get("texture"+str(randi() % 3))
	var res = randi() % 1000
	if (res < coinProb):
		itemPresent = 1
	elif ( res < boostProb):
		itemPresent = 2
	elif ( res < shieldProb):
		itemPresent = 3
	else:
		self.remove_child($Coin)
	if(itemPresent != 0):
		$Coin/Sprite2D.texture = get("tex_"+str(itemPresent))


func _on_area_2d_body_entered(body):
	match (itemPresent):
		1: 
			Balance.addCoins(1)
		2:
			get_parent().get_parent().get_parent().Boost()
		3:
			get_parent().get_parent().get_parent().Shield()
	$Coin.visible = false
	

extends Node2D

var texture0 = preload("res://Ressources/img/Game/BB1.png")
var texture1 = preload("res://Ressources/img/Game/BB2.png")
var texture2 = preload("res://Ressources/img/Game/BB3.png")

var rand = RandomNumberGenerator.new()
var coinProb = 50
var coin = false

func _ready():
	rand.randomize()
	$Sprite2D.texture = get("texture"+str(randi() % 3))
	if (randi() % coinProb == 0):
		coin = true
	else:
		self.remove_child($Coin)


func _on_area_2d_body_entered(body):
	$Coin.visible = false
	Balance.addCoins(1)
	print("coin")

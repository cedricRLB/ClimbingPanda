extends Control


func _ready():
	$Coins/CoinTag.text = str(Balance.getCoins())


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

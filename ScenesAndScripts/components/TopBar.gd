extends Control


func _ready():
	$Coins/CoinTag.text = Misc.formatPrice(Balance.getCoins())

func _achat():
	$Coins/CoinTag.text = Misc.formatPrice(Balance.getCoins())

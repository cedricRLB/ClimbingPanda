extends Control


func _ready():
	$Coins/CoinTag.text = Misc.formatPrice(Balance.getCoins())
	$Gems/GemTag.text = Misc.formatPrice(Balance.getGems())

func actualiseScore(score):
	$Score/Label.text = str(score)

func _process(delta):
	$Coins/CoinTag.text = Misc.formatPrice(Balance.getCoins())
	$Gems/GemTag.text = Misc.formatPrice(Balance.getGems())

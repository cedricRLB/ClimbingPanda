extends Control


func _ready():
	$Coins/CoinTag.text = Misc.formatPrice(Balance.getCoins())
	$Gems/GemTag.text = Misc.formatPrice(Balance.getGems())
	$ScoreBoard/Score.text = str(Profile.getBestScore())
	refreshUserName()

func _achat():
	$Coins/CoinTag.text = Misc.formatPrice(Balance.getCoins())


func _on_options_button_pressed():
	get_parent().DisplayPopUp()

func refreshUserName():
	$ScoreBoard/Username.text = Profile.getUsername()


func _on_score_board_pressed():
	if ServiceManager.play_service != null :
		ServiceManager.play_service.showLeaderBoard("CgkIxor6qvEPEAIQBA")

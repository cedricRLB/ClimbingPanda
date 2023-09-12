extends Control

func init(score, isPB):
	$Panel/Label2/Score.text = str(score)
	if isPB:
		$Panel/NB.show()
	else:
		$Panel/NB.hide()


func _on_replay_pressed():
	get_node("/root/Main").to_game()


func _on_quit_pressed():
	get_node("/root/Main").to_home()

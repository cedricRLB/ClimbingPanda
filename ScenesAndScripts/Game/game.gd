extends Control

var score = 0

func setScore(scoreIn):
	score = scoreIn
	$Control.actualiseScore(scoreIn)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_b_left_pressed():
	$Node2D.moveLeft()


func _on_b_right_pressed():
	$Node2D.moveRight()

func gameOver():
	if (Profile.getBestScore() < score):
		if ServiceManager.play_service != null:
			if ServiceManager.play_service.isSignedIn():
				ServiceManager.play_service.submitLeaderBoardScore("CgkIxor6qvEPEAIQBA", score)
		Profile.setBestScore(score)

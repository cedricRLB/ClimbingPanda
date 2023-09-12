extends Control

var score = 0
var isPB = false

func setScore(scoreIn):
	score = scoreIn
	$Control.actualiseScore(scoreIn)


func init():
	isPB = false
	score = 0
	$EndPanel.hide()


func _on_b_left_pressed():
	$Node2D.moveLeft()


func _on_b_right_pressed():
	$Node2D.moveRight()

func gameOver():
	if (Profile.getBestScore() < score):
		print("scoring")
		if ServiceManager.play_service != null:
			print("loggedin")
			if ServiceManager.play_service.isSignedIn():
				ServiceManager.play_service.submitLeaderBoardScore("CgkIxor6qvEPEAIQBA", score)
		Profile.setBestScore(score)
		isPB = true
	$EndPanel.init(score, isPB)
	$EndPanel.show()

func startGame():
	$Node2D.init()
	init()

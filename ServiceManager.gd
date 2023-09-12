extends Node

# Declare member variables here. Examples:
# var a = 2
# var b = "text"
var play_service
# Called when the node enters the scene tree for the first time.
func _ready():
	if Engine.has_singleton("GodotPlayGamesServices"):
		play_service = Engine.get_singleton("GodotPlayGamesServices")
		
		play_service.initWithSavedGames(true, "test", true, true, "545819362630-n4mipvakcscce1d3tthk47opk7gpuk2b.apps.googleusercontent.com")
		
		play_service.connect("_on_sign_in_success",_on_sign_in_success)
		play_service.connect("_on_sign_in_failed",_on_sign_in_failed)
		play_service.connect("_on_sign_out_success", _on_sign_out_success) # no params
		play_service.connect("_on_sign_out_failed", _on_sign_out_failed) # no params
		play_service.connect("_on_leaderboard_score_submitted", _on_leaderboard_score_submitted)
		play_service.connect("_on_leaderboard_score_submitting_failed", _on_leaderboard_score_submitting_failed)
		play_service.connect("_on_leaderboard_score_retrieved", _on_leaderboard_score_retrieved) # playerstats: String (JSON)
		play_service.connect("_on_leaderboard_score_retrieve_failed", _on_leaderboard_score_retrieve_failed) 


func _on_sign_in_success(userprofile):
	print("Sign in succesfull")
	get_tree().get_root().get_node("Main/Scene/MainMenu/PopUp").actualiseConnectionButton()
	play_service.submitLeaderBoardScore("CgkIxor6qvEPEAIQBA", Profile.getBestScore())

func _on_sign_in_failed(error):
	print("Error: " + str(error))
	get_tree().get_root().get_node("Main/Scene/MainMenu/PopUp").actualiseConnectionButton()

func _on_ShowLeaderboard_button_down():
	play_service.showLeaderBoard("CgkIxor6qvEPEAIQBA")

func _on_Submit_To_Leaderboard_button_down():
	play_service.submitLeaderBoardScore("CgkIxor6qvEPEAIQBA", 55)

func _on_leaderboard_score_submitted(id):
	print("leaderboard submit success: " + id)

func _on_leaderboard_score_submitting_failed(id):
	print("leaderboard submit failed: " + id)

func _on_leaderboard_score_retrieved(leaderboardId : String, playerScore : String):
	var json = JSON.new()
	var score_dictionary = json.parse(playerScore)
	print("leaderboard succesfully retrieved")

func _on_leaderboard_score_retrieve_failed(leaderboardId : String):
	print("error in leaderboard retrieving id: "+str(leaderboardId))

func _on_sign_out_success():
	print("Sign out succesfull")
	get_tree().get_root().get_node("Main/Scene/MainMenu/PopUp").actualiseConnectionButton()
  
func _on_sign_out_failed():
	get_tree().get_root().get_node("Main/Scene/MainMenu/PopUp").actualiseConnectionButton()

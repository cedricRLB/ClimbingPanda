extends Control

var LoadingScene = preload("res://ScenesAndScripts/components/LoadingScreen.tscn")
var previousScene = "res://ScenesAndScripts/MainMenu/MainMenu.tscn"

var Game = "res://ScenesAndScripts/Game/game.tscn"

func _ready():
	to_scene(previousScene);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func to_scene(scene):
	if previousScene != scene:
		previousScene = scene
	var loader = LoadingScene.instantiate()
	add_child(loader)
	get_node("LoadingScreen").load_scene(scene)

func to_game():
	to_scene(Game)

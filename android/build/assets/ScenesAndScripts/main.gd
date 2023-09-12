extends Control

var LoadingScene = preload("res://ScenesAndScripts/components/LoadingScreen.tscn")
var previousScene = "res://ScenesAndScripts/MainMenu/MainMenu.tscn"

var Game = "res://ScenesAndScripts/Game/game.tscn"
var Main = "res://ScenesAndScripts/MainMenu/MainMenu.tscn"

func _ready():
	var loader = LoadingScene.instantiate()
	add_child(loader)
	to_scene(previousScene);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func to_scene(scene):
	if previousScene != scene:
		previousScene = scene
	get_node("LoadingScreen").load_scene(scene)

func to_game():
	to_scene(Game)

func to_home():
	to_scene(Main)

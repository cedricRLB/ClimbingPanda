extends Control

var Tab = "Play"
var Tabs = ["Open","Play","Collect"]

var base_size = 0 

func _ready():
	pass


func _on_button_coffre_pressed():
	get_parent().ToScene("Shop")


func _on_button_play_pressed():
	get_parent().ToScene("Play")


func _on_button_livre_pressed():
	get_parent().ToScene("Inventory")

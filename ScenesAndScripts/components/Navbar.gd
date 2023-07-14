extends Control

var Tabs = ["ButtonCoffre","ButtonPlay","ButtonLivre"]

func _ready():
	ActualiseBar("ButtonPlay")


func _on_button_coffre_pressed():
	get_parent().ToScene("Shop")
	ActualiseBar("ButtonCoffre")


func _on_button_play_pressed():
	get_parent().ToScene("Play")
	ActualiseBar("ButtonPlay")


func _on_button_livre_pressed():
	get_parent().ToScene("Inventory")
	ActualiseBar("ButtonLivre")

func ActualiseBar(selectedTab):
	for tab in Tabs:
		if tab != selectedTab:
			get_node("Navbar/"+tab+"/Arrows").hide()
			get_node("Navbar/"+tab+"/Icon").modulate = "ffffff64"
		else:
			get_node("Navbar/"+tab+"/Arrows").show()
			get_node("Navbar/"+tab+"/Icon").modulate = "ffffffff"

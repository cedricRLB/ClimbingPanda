extends Control

var Tab = "Play"
var Tabs = ["Open","Play","Collect"]

var base_size = 0 

func _ready():
	adjustContainerContent()

func adjustContainerContent():
	var node = get_node("HBoxContainer/"+Tab+"CTR")
	base_size = node.size.x
	var tweenOpen = get_tree().create_tween().bind_node(self).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_OUT)
	tweenOpen.tween_property(get_node("HBoxContainer/"+Tab+"CTR"), "custom_minimum_size", Vector2(base_size*1.2, 0), 0.5)

func _on_open_btn_pressed():
	unadjust()
	if Tab != "Open":
		Tab = "Open"
		adjustContainerContent()


func _on_play_btn_pressed():
	unadjust()
	if Tab != "Play":
		Tab = "Play"
		adjustContainerContent()


func _on_collect_btn_pressed():
	unadjust()
	if Tab != "Collect":
		Tab = "Collect"
		adjustContainerContent()

func unadjust():
	var node = get_node("HBoxContainer/"+Tab+"CTR")
	var tweenOpen = get_tree().create_tween().bind_node(self).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_OUT)
	tweenOpen.tween_property(get_node("HBoxContainer/"+Tab+"CTR"), "custom_minimum_size", Vector2(base_size, 0), 0.5)

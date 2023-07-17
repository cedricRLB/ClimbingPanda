extends Control

var scene = "Play";
var screenSize = 0;

func _ready():
	$AnimationPlayer.play("BGToPlay")
	ToScene("Play")
	screenSize = $Play/Inventory.position.x

func _process(delta):
	pass

func ToScene(Scene):
	if Scene != scene:
		scene = Scene;
		var tween = create_tween()
		var x = $Play.position.x
		match(Scene):
			"Play":
				$AnimationPlayer.play("BGToPlay")
				x = 0
			"Inventory":
				$AnimationPlayer.play_backwards("BGToPlay")
				x = -$Play/Inventory.position.x
			"Shop":
				$AnimationPlayer.play_backwards("BGToPlay")
				x = -$Play/Shop.position.x
		tween.tween_property($Play, "position",Vector2( x, $Play.position.y),0.2)

func DisplayPopUp():
	$PopUp.show()

func _on_pop_up_user_name_changed():
	$TopBar.refreshUserName()



func _on_top_bar_mouse_entered():
	print("inside")

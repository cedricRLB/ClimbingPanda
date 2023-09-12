extends CharacterBody2D

var space = [135,270,405]
var lane = 1
var canMove = true
var y = 0

func _ready():
	y = self.position.y

func goRight():
	if canMove && lane != 2:
		lane += 1
		var tween = get_tree().create_tween()
		tween.tween_property(self, "position", Vector2(space[lane],y), 0.1)
		canMove = false
		$Timer.start()

func goLeft():
	if canMove && lane != 0:
		lane -= 1
		var tween = get_tree().create_tween()
		tween.tween_property(self, "position", Vector2(space[lane],y), 0.1)
		canMove = false
		$Timer.start()

func Die():
	get_parent().gameOver()
	canMove = false


func _on_timer_timeout():
	canMove = true

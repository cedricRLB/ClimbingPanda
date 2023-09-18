extends Node2D

var laneMain = preload("res://ScenesAndScripts/Game/blocs/lane_bloc.tscn")
var obstacle1 = preload("res://ScenesAndScripts/Game/obstacleOneLane.tscn")

var cameraSpeed = 1
var score = 0
var probObstacle = 10

var yStack = 0
var rand = RandomNumberGenerator.new()
var speed = 1.5
var ratio = 0.999
var speedSave = 1.5
var isBoosted = false

func _ready():
	init()

func init():
	rand.randomize()
	addRow(3)
	addRow(3)
	addRow(3)
	addRow(3)
	addRow(3)
	$Timer.start()


func addRow(nb):
	for x in 3:
		nb += addBloc(x, nb)
	yStack -= 300

func addBloc(x, nb):
	var bloc
	var valRes = 0
	if (randi() % 100 < probObstacle && nb < 2 ):
		bloc = obstacle1.instantiate()
		valRes += 1
	else :
		bloc = laneMain.instantiate()
	bloc.position.y = yStack
	$Scene.get_node("Lane"+str(x)).add_child(bloc)
	return valRes

func removeRow():
	for x in 3:
		var node = $Scene.get_node("Lane"+str(x))
		node.remove_child(node.get_child(0))

func _process(delta):
	if (-$Scene.position.y >= yStack+200 && -$Scene.position.y-200 <= yStack+800):
		addRow(0)
		removeRow()
		score += 1
		get_parent().setScore(score)

func _on_timer_timeout(): 
	var tween = get_tree().create_tween()
	tween.tween_property($Scene, "position", Vector2(0, $Scene.position.y+1000), speed)
	print("$")
	$Timer.wait_time = speed
	if speed > 0.5:
		speed *= ratio

func _unhandled_key_input(event):
	if event.pressed and event.keycode == KEY_RIGHT:
		moveRight()
	if event.pressed and event.keycode == KEY_LEFT:
		moveLeft()

func moveRight():
	$Panda.goRight()

func moveLeft():
	$Panda.goLeft()

func gameOver():
	var tween = get_tree().get_processed_tweens()
	for t in tween:
		t.stop()
	speed = 0
	$Timer.stop()
	get_parent().gameOver()

func Boost():
	if isBoosted == false:
		speedSave = speed
		speed = 0.4
		$TimerBoost.start()
		_on_timer_timeout()
		$Timer.start()
		isBoosted = true
		$Panda.invincible()


func _on_timer_boost_timeout():
	speed = speedSave
	isBoosted = false
	$Panda.uninvincible()
	_on_timer_timeout()
	$Timer.start()

func Shield():
	$Panda.GiveShield()

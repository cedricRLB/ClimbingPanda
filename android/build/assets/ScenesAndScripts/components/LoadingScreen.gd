extends Control

@onready var progress_bar:TextureProgressBar = $ColorRect/TextureProgressBar
var progress = []
var scene_load_status = 0
var activeScene

# Called when the node enters the scene tree for the first time.
func _ready():
	$ColorRect/TextureProgressBar.value = 0;

func setProgress(val):
	$ColorRect/TextureProgressBar.value = val;

func Appear():
	$ColorRect.show()
	$AnimationPlayer.play("Appear")

func Disapear():
	$AnimationPlayer.play_backwards("Appear")
	$Timer.start()

func load_scene(scene):
	print("ok")
	Appear()
	ResourceLoader.load_threaded_request(scene)
	activeScene = scene

func _process(delta):
	if (activeScene != null):
		scene_load_status = ResourceLoader.load_threaded_get_status(activeScene, progress)
		progress_bar.value = progress[0] * 100
		if scene_load_status == ResourceLoader.THREAD_LOAD_LOADED:
			scene_load_status = "ok"
			var scene = ResourceLoader.load_threaded_get(activeScene).instantiate()
			for n in get_parent().get_node("Scene").get_children():
				get_parent().get_node("Scene").remove_child(n)
				n.queue_free()
			get_parent().get_node("Scene").add_child(scene)
			Disapear()


func _on_timer_timeout():
	$ColorRect.hide()

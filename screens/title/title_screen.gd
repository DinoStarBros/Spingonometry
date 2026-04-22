extends Control

var num_fall_txt_scn : PackedScene = preload("res://effects_juices/title_numbers_fall/title_number_fall.tscn")

func _ready() -> void:
	SceneManager.fade_in()
	%numFallSpawnTimer.timeout.connect(_numfall_timer_timeout)
	
	
	%play.pressed.connect(_on_play_pressed)
	%how2play.pressed.connect(_how2play_pressed)
	%quit.pressed.connect(_on_quit_pressed)
	%returnFromH2P.pressed.connect(_returnFromH2P_pressed)

func _on_play_pressed() -> void:
	#Global.change_scene("res://screens/spingonometry/spingonometry.tscn")
	Global.change_scene("res://screens/difficulty_select/difficulty_select.tscn")

func _how2play_pressed() -> void:
	%h2pPanel.show()

func _on_quit_pressed() -> void:
	get_tree().quit()

func _returnFromH2P_pressed() -> void:
	%h2pPanel.hide()

func _numfall_timer_timeout() -> void:
	for n in randi_range(1, 3):
		spawn_num_fall_txt()

func spawn_num_fall_txt() -> void:
	var num_fall_txt : TitleNumberFall = num_fall_txt_scn.instantiate()
	num_fall_txt.global_position.y = -200
	num_fall_txt.global_position.x = randf_range(0, 1920)
	add_child(num_fall_txt)
	
	%numFallSpawnTimer.start(randf_range(.5, 2))

#The text-based scene at path "res://screens/title/title_screen.tscn" is large on disk (27.69 MiB), likely because it has embedded binary data.
#This slows down scene saving and loading.
#Consider saving its binary subresource(s) to a binary `.res` file or saving the scene as a binary `.scn` file.
#This warning can be disabled in the Editor Settings (FileSystem > On Save > Warn on Saving Large Text Resources).

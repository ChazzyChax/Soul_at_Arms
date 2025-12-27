extends Node2D

@export var button_click_sfx : AudioStream

@onready var btn_click_player: AudioStreamPlayer = %btn_click_player


func _on_back_button_pressed():
	btn_click_player.play()
	Fader.fade_out()
	await Fader.on_transition_finished
	get_tree().change_scene_to_file("uid://co4km08wdqu20") #main menu
	Fader.fade_in()
	await Fader.on_transition_finished

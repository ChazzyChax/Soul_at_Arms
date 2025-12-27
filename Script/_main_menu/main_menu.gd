extends Node2D

@export var music : AudioStream
@export var button_click_sfx : AudioStream

@onready var start_btn: Button = %StartButton
@onready var options_btn: Button = %OptionsButton
@onready var library_btn: Button = %LibraryButton
@onready var quit_btn: Button = %QuitButton
@onready var btn_click_player: AudioStreamPlayer = %btn_click_player


func _ready():
	AudioManager.play_music(music)
	btn_click_player.stream = button_click_sfx


func _on_start_button_pressed():
	#change to game_play scene
	btn_click_player.play()
	Fader.fade_out()
	await Fader.on_transition_finished
	get_tree().change_scene_to_file("uid://cwewsaxm6od1u")
	Fader.fade_in()
	await Fader.on_transition_finished


func _on_options_button_pressed():
	#change to Options menu scene
	btn_click_player.play()
	Fader.fade_out()
	await Fader.on_transition_finished
	get_tree().change_scene_to_file("uid://d1qsfbc6mckta")
	Fader.fade_in()
	await Fader.on_transition_finished


func _on_library_button_pressed():
	#change to Library scene
	btn_click_player.play()
	Fader.fade_out()
	await Fader.on_transition_finished
	get_tree().change_scene_to_file("uid://bqjr7x6wyt5qa")
	Fader.fade_in()
	await Fader.on_transition_finished


func _on_quit_button_pressed():
	btn_click_player.play()
	Fader.fade_out()
	await Fader.on_transition_finished
	AudioManager.stop_music(music)
	get_tree().quit()
	

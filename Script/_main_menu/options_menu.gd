extends Node2D

@export var button_click_sfx : AudioStream

@onready var MUSIC_BUS_ID = AudioServer.get_bus_index("Music")
@onready var SFX_BUS_ID = AudioServer.get_bus_index("SFX")
@onready var btn_click_player: AudioStreamPlayer = %btn_click_player
@onready var sfx_slider: HSlider = %SFXSlider
@onready var music_slider: HSlider = %MusicSlider


func _ready():
	sfx_slider.value = AudioManager.sfx_volume
	music_slider.value = AudioManager.music_volume
	

func _on_music_slider_value_changed(value):
	AudioServer.set_bus_volume_db(MUSIC_BUS_ID, linear_to_db(value))
	AudioServer.set_bus_mute(MUSIC_BUS_ID, value < 0.05)
	

func _on_sfx_slider_value_changed(value):
	AudioServer.set_bus_volume_db(SFX_BUS_ID, linear_to_db(value))
	AudioServer.set_bus_mute(SFX_BUS_ID, value < 0.05)


func _on_back_button_pressed():
	btn_click_player.play()
	Fader.fade_out()
	await Fader.on_transition_finished
	get_tree().change_scene_to_file("uid://co4km08wdqu20") #main menu
	Fader.fade_in()
	await Fader.on_transition_finished


func _on_save_button_pressed():
	btn_click_player.play()
	AudioManager.save_player_audio_settings()

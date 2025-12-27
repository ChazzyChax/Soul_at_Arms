extends Node

@onready var music_bus_index = AudioServer.get_bus_index("Music")
@onready var sfx_bus_index = AudioServer.get_bus_index("SFX")

var music_audio_player_count : int = 2
var current_music_player : int = 0
var music_players :Array[AudioStreamPlayer] = []
var music_bus : String = "Music"
var music_fade_duration : float = 0.5
var sfx_bus : String = "SFX"
var music_volume: float = 1.00
var sfx_volume: float = 1.00


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	for i in music_audio_player_count:
		var m_player = AudioStreamPlayer.new()
		add_child(m_player)
		m_player.bus = music_bus
		music_players.append(m_player)
		
	if FileAccess.file_exists("user://settings.cfg"):
		load_player_audio_settings()
		

func play_music(_audio: AudioStream) -> void:
	if _audio == music_players[current_music_player].stream:
		return

	#current_music_player ++ 1
	
	if current_music_player > 1:
		current_music_player = 0
		
	var current_player : AudioStreamPlayer = music_players[current_music_player]
	current_player.stream = _audio
	current_player.play()
	
	var old_player = music_players[1]
	if current_music_player == 1:
		old_player = music_players[0]
		
	old_player.stop()
	
	
func save_player_audio_settings() -> void:
	var config = ConfigFile.new()
	config.set_value("Audio","Music_Volume", AudioServer.get_bus_volume_linear(music_bus_index))
	config.set_value("Audio","SFX_Volume", AudioServer.get_bus_volume_linear(sfx_bus_index))
	config.save("user://settings.cfg")
	
	
func load_player_audio_settings() -> void:
	var config = ConfigFile.new()
	var err = config.load("user://settings.cfg")
	
	if err != OK:
		return

	music_volume = config.get_value("Audio", "Music_Volume")
	sfx_volume = config.get_value("Audio","SFX_Volume")
	
	AudioServer.set_bus_volume_linear(music_bus_index,music_volume)
	AudioServer.set_bus_volume_linear(sfx_bus_index,sfx_volume)


func stop_music(_audio: AudioStream) -> void:
	var current_player : AudioStreamPlayer = music_players[current_music_player]
	current_player.stream = _audio
	current_player.stop()

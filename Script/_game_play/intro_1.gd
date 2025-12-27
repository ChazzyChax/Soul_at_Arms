extends DialogicBackground

@onready var cloud_anim_player: AnimationPlayer = %CloudAnimationPlayer

@onready var bg_texture: TextureRect = %Per_Wadjet
@onready var bg_anim_player: AnimationPlayer = %BgAnimationPlayer

@onready var femi_hand: TextureRect = %Femi_hand
@onready var femi_hand_player: AnimationPlayer = %FemiHandAnimationPlayer

@onready var khepri_hand: TextureRect = %Khepri_hand
@onready var khepri_hand_player: AnimationPlayer = %KhepriHandAnimationPlayer


func _ready():
	femi_hand.modulate.a = 0
	khepri_hand.modulate.a = 0
	Dialogic.signal_event.connect(_on_dialogic_signal)
	cloud_anim_player.play("intro_clouds")
	Fader.fade_in()


func _on_dialogic_signal(event: String):
	if(event == "play_dead_hand_zoom"):
		bg_anim_player.play("zoom_to_hand")
		#await bg_anim_player.animation_finished
	
	if(event == "play_femi_hand_in"):
		femi_hand_player.play("femi_hand_in")
		
	if(event == "play_khepri_hand_in"):
		khepri_hand_player.play("khepri_hand_in")
		
	if(event == "fade_out"):
		Fader.fade_out()
	
	if(event == "fade_in"):
		Fader.fade_in()

extends CanvasLayer

@onready var fader_rect: ColorRect = $black
@onready var anim_player: AnimationPlayer = $FaderAnimPlayer

signal on_transition_finished


func _ready():
	fader_rect.visible = false
	anim_player.animation_finished.connect(_on_animation_finished)
	
func _on_animation_finished(anim_name):
	if anim_name == "fade_to_black":
		on_transition_finished.emit()
		anim_player.play("fade_fr_black")
	elif anim_name == "fade_fr_black":
		fader_rect.visible = false
		
func fade_out():
	fader_rect.visible = true
	anim_player.play("fade_to_black")
	
func fade_in():
	fader_rect.visible = true
	anim_player.play("fade_fr_black")

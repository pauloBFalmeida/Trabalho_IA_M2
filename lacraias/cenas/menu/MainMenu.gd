extends Control

export(float) var duracao_flash = 2.3

onready var sprite_flash = get_node("SpriteBGFlash")
onready var tween_flash = get_node("TweenFlash")

func _ready():
	get_tree().set_pause(false)
	
	var btn_jogar = get_node("ButtonJogar")
	btn_jogar.grab_focus()
	
	# start tween flash
	tween_flash.connect("tween_complete", self, "_on_tween_complete")
	_tween_flash(1.0, 0.6)



func _on_ButtonSair_pressed():
	get_tree().quit()

func _on_ButtonJogar_pressed():
	get_parent().ir_jogo()

func _tween_flash(_in, _out):
	tween_flash.interpolate_property(
		sprite_flash, 
		"visibility/opacity", 
		_in, 
		_out, 
		duracao_flash, 
		Tween.TRANS_QUAD, 
		Tween.EASE_IN_OUT
	)
	tween_flash.start()

func _on_tween_complete(object, key):
	if sprite_flash.get_opacity() < 0.8:
		_tween_flash(0.6, 1.0)
	else:
		_tween_flash(1.0, 0.6)
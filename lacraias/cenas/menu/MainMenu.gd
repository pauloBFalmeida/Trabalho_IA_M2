extends Control

onready var tela_carregamento = get_node("TelaCarregamento")

func _ready():
	get_tree().set_pause(false)
	
	tela_carregamento.hide()
	
	var btn_jogar = get_node("ButtonJogar")
	btn_jogar.grab_focus()


func _on_ButtonSair_pressed():
	get_tree().quit()

func _on_ButtonJogar_pressed():
	#tela_carregamento.show()
	
	# yield(get_tree(), "idle_frame")
	
	get_tree().change_scene("res://cenas/game/Game.tscn")

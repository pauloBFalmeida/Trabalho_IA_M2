extends Node

onready var tela_carregamento = get_node("TelaCarregamento")

func _ready():
	tela_carregamento.hide()

func ir_jogo():
	tela_carregamento.show()
	
	for i in range(5):
		yield(get_tree(), "idle_frame")
	
	get_tree().change_scene("res://cenas/game/Game.tscn")
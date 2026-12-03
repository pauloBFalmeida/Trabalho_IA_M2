extends Node

var current_scene = null

onready var tela_carregamento = get_node("TelaCarregamento")

func _ready():
	Globais.main = self
	tela_carregamento.hide()
	current_scene = get_node("MainMenu")

func ir_jogo():
	_change_to(Globais.game_scene)

func ir_menu():
	_change_to(Globais.menu_scene)


func _change_to(path):
	tela_carregamento.show()

	# remove the old scene, if any
	if current_scene != null:
		current_scene.queue_free()
		current_scene = null
		for i in range(3):
			yield(get_tree(), "idle_frame")

	var packed = load(path)
	current_scene = packed.instance()
	add_child(current_scene)

	tela_carregamento.hide()
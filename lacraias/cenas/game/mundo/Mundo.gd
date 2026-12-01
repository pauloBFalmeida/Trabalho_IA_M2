## Mundo
##
extends Spatial

export(NodePath) var personagem_path

func get_personagem():
	return get_node(personagem_path)

func _ready():
	var _abelha  = get_node("InimigoAbelha")
	var _abelha1 = get_node("InimigoAbelha1")
	
	_abelha.add_abelha(_abelha1)
	_abelha1.add_abelha(_abelha)
	

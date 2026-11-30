## Arvore
extends StaticBody

onready var sombra_plane = get_node("PlaneSombra")
onready var anim_player = get_node("AnimationPlayer")

var arvore_caindo = false

func _ready():
	add_to_group("arvores")
	
	# rotaciona a sompra pra nao ficar sempre igual
	sombra_plane.rotate_z(rand_range(PI, -PI))
	
	# altura da sombra um pouco aleatoria para nao colidir com outras
	var altura_offset = -0.001 + rand_range(-0.0001, -0.0005)
	var pos = sombra_plane.get_translation()
	pos.y += altura_offset
	sombra_plane.set_translation(pos)

func derrubar():
	anim_player.play("Caindo")
	arvore_caindo = true

func _on_AnimationPlayer_finished():
	if not arvore_caindo:
		return
	
	print("FIM")
	arvore_caindo = false

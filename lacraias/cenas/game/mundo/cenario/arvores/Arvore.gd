## Arvore
extends StaticBody

export var pode_derrubar = false

onready var sombra_plane = get_node("PlaneSombra")
var anim_player
var area_hit

var arvore_em_pe = true
var arvore_caindo = false

func _ready():
	if pode_derrubar:
		add_to_group("arvores")
		anim_player = get_node("AnimationPlayer")
		area_hit = get_node("AreaHit")
	
	# rotaciona a sompra pra nao ficar sempre igual
	sombra_plane.rotate_z(rand_range(PI, -PI))
	
	## -- sobre escrito pela animacao idle --
	# # altura da sombra um pouco aleatoria para nao colidir com outras
	# var altura_offset = -0.001 + rand_range(-0.0001, -0.0005)
	# var pos = sombra_plane.get_translation()
	# pos.y += altura_offset
	# sombra_plane.set_translation(pos)

func derrubar():
	if not pode_derrubar:
		return
	if not arvore_em_pe:
		return
	
	anim_player.play("Caindo")
	arvore_caindo = true
	arvore_em_pe = false

func _on_AnimationPlayer_finished():
	if not arvore_caindo:
		return
	
	arvore_caindo = false

func _on_arvore_bater_chao():
	area_hit.dar_dano()
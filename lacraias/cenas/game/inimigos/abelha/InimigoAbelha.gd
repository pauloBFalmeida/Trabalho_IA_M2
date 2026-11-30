## Inimigo Abelha
##
##
extends "res://cenas/game/inimigos/Inimigo.gd"


# Abelhas
# ---------------------------------------------------------

var ultima_posicao_abelha = Vector3(0,0,0)

func _ready_abelha():
	add_user_signal("abelha_recebeu_dano", [
		{"name": "posicao", "type": TYPE_VECTOR3}
	])

func add_abelha(_abelha):
	_abelha.connect("abelha_recebeu_dano", self, "_on_abelha_recebeu_dano")

func _on_abelha_recebeu_dano(abelha_posicao):
	# se nao existir mais o cerebro, entao nao faca (is_instance_valid)
	if cerebro_ref == null:
		return
	
	var _cerebro = cerebro_ref.get_ref()
	if _cerebro:
		_cerebro.ir_ate_abelha()
		ultima_posicao_abelha = abelha_posicao
	else:
		cerebro_ref = null
	

func chegou_ate_abelha():
	var dist = ultima_posicao_abelha - get_translation()
	if dist.length_squared() < 0.1:
		return true
	return false

func andar_ate_abelha(delta):
	# move
	var direcao = (ultima_posicao_abelha - get_translation()).normalized()
	var mover = direcao * velocidade * delta
	move(mover)
	# olha
	_olhar(direcao)

# Ready
# ---------------------------------------------------------

func _ready():
	_ready_abelha()
	._ready() # ready da classe pai



# ---------------------------------------------------------
# Vida
# ---------------------------------------------------------

func receber_dano(dano):
	vida -= dano
	
	# abelha avisa as outras
	emit_signal("abelha_recebeu_dano", get_translation())
	
	if vida <= 0:
		_matar()
		return
	
	_anim_atencao()
	_empurrao()
	
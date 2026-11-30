## Cerebro Abelha
## extends Cerebro
##
extends "res://cenas/game/inimigos/Cerebro.gd"

# -- Estados --
const IR_ATE_ABELHA = 10


var esta_indo_abelha = false

func ir_ate_abelha():
	esta_indo_abelha = true


# Troca de Estados
# ---------------------------------------------------------

func _verifica_prox_estado():
	if esta_imovel:
		return IDLE
	
	if inimigo.jogador_dentro_range(ATACAR_RANGE):
		return ATACAR
	if inimigo.jogador_no_cone_visao(PERSEGUIR_RANGE) or inimigo.jogador_dentro_range(MUITO_PROXIMO_RANGE):
		return PERSEGUIR
	if esta_indo_abelha:
		if inimigo.chegou_ate_abelha():
			return IDLE
		return IR_ATE_ABELHA
	# default
	return IDLE

# Acao de cada Estado
# ---------------------------------------------------------

func _acao_estado(delta):
	if estado_atual == IDLE:
		pass
	elif estado_atual == PERSEGUIR:
		inimigo.andar_ate_jogador(delta)
	elif estado_atual == ATACAR:
		inimigo.atacar_jogador()
	elif estado_atual == IR_ATE_ABELHA:
		inimigo.andar_ate_abelha(delta)

# Externo
# ---------------------------------------------------------

func deve_mostrar_visao():
	return (
		(
			estado_atual == IDLE
			or
			estado_atual == IR_ATE_ABELHA
		)
		and
		not esta_imovel
	)
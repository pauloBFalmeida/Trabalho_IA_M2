## Cerebro Besouro
## extends Cerebro
##
extends "res://cenas/game/inimigos/Cerebro.gd"


# Troca de Estados
# ---------------------------------------------------------

func _verifica_prox_estado():
	if esta_imovel:
		return IDLE
	
	if inimigo.jogador_dentro_range(ATACAR_RANGE):
		return ATACAR
	if inimigo.jogador_no_cone_visao(PERSEGUIR_RANGE) or inimigo.jogador_dentro_range(MUITO_PROXIMO_RANGE):
		return PERSEGUIR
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

# Externo
# ---------------------------------------------------------

func deve_mostrar_visao():
	return (
		estado_atual == IDLE
		and
		not esta_imovel
	)
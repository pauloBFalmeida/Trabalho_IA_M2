extends Area

export var dano_jogador = 20
export var dano_inimigo = 50

var inimigos_dentro = []
var jogador_dentro = null

func dar_dano():
	for inimigo in inimigos_dentro:
		inimigo.receber_dano(dano_inimigo)
	if jogador_dentro != null:
		jogador_dentro.receber_dano(dano_jogador)

func _on_AreaHit_body_enter( body ):
	if body.is_in_group("inimigos"):
		inimigos_dentro.append(body)
	elif body.is_in_group("jogadores"):
		jogador_dentro = body


func _on_AreaHit_body_exit( body ):
	if body.is_in_group("inimigos"):
		inimigos_dentro.erase(body)
	elif body.is_in_group("jogadores"):
		jogador_dentro = null
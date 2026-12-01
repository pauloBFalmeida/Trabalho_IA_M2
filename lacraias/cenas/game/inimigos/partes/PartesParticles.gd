extends Particles

const MAT_BESOURO_1 = preload("res://cenas/game/inimigos/partes/mat_parte_besouro_1.tres")
const MAT_BESOURO_2 = preload("res://cenas/game/inimigos/partes/mat_parte_besouro_2.tres")

const MAT_ARANHA_1 = preload("res://cenas/game/inimigos/partes/mat_parte_aranha_1.tres")

const MAT_ABELHA_1 = preload("res://cenas/game/inimigos/partes/mat_parte_abelha_1.tres")
const MAT_ABELHA_2 = preload("res://cenas/game/inimigos/partes/mat_parte_abelha_2.tres")

func set_posicao(posicao):
	set_translation(posicao)

func set_tipo(tipo_inimigo):
	if tipo_inimigo == Globais.INIMIGO_BESOURO:
		set_material(MAT_BESOURO_1)
	elif tipo_inimigo == Globais.INIMIGO_ARANHA:
		set_material(MAT_ARANHA_1)
	elif tipo_inimigo == Globais.INIMIGO_ABELHA:
		set_material(MAT_ABELHA_1)
	
	set_emitting(true)

func _on_TimerEmitir_timeout():
	set_emitting(false)

func _on_TimerMorrer_timeout():
	queue_free()

extends Node

# -- Tipos de Inimigos --
const INIMIGO_BESOURO = 1
const INIMIGO_ARANHA = 2
const INIMIGO_ABELHA = 3

const game_scene = "res://cenas/game/Game.tscn"
const menu_scene = "res://cenas/menu/MainMenu.tscn"

var main

func ir_menu():
	main.ir_menu()

func ir_jogo():
	main.ir_jogo()

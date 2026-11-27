# Script anexado ao nó Hitbox (Area2D) do inimigo
extends Area2D

func _on_body_entered(body):
	if body.is_in_group("jogador"):
		# Executa a função de morte no script do jogador
		body.morrer()

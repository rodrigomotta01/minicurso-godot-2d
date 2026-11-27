# Script anexado ao nó ZonaMorte (Area2D)
extends Area2D

func _on_body_entered(body):
	# Verifica se o corpo que entrou na área pertence ao grupo "jogador"
	if body.is_in_group("jogador"):
		body.morrer()

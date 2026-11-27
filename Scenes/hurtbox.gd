# Script anexado ao nó Hurtbox (Area2D - cabeça do inimigo)
extends Area2D

func _on_body_entered(body):
	if body.is_in_group("jogador"):
		# Dá um impulso de pulo no jogador ao pular na cabeça do inimigo
		body.velocity.y = body.FORCA_PULO
		# Derrota/remove o inimigo da cena
		owner.queue_free()

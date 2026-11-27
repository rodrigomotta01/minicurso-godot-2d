extends Area2D

func _on_body_entered(body):
	# Verifica se quem encostou na moeda foi o Jogador
	if body.is_in_group("jogador"):
		#body.adicionar_moeda(1)
		queue_free() # Remove a moeda da fase com segurança 

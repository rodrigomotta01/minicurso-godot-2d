extends Area2D

func _on_body_entered(body):
	if body.is_in_group("jogador"):
		# Redireciona para a tela de vitória quando o jogador entra na área
		get_tree().change_scene_to_file("res://Scenes/vitoria.tscn")

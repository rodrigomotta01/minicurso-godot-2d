extends CharacterBody2D

const VELOCIDADE = 30.0
var direcao = 1 # 1 = direita, -1 = esquerda
var gravidade = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var ray_cast = $RayCast2D
@onready var sprite = $AnimatedSprite2D

func _ready():
	# Inicia a animação de patrulha/movimento do inimigo
	sprite.play("andar")

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravidade * delta

	# Se o sensor não encontrar chão à frente OU bater numa parede, inverte o caminho
	if not ray_cast.is_colliding() or is_on_wall():
		direcao *= -1
		ray_cast.position.x *= -1 # Vira o sensor para o outro lado
		sprite.flip_h = (direcao < 0)

	velocity.x = direcao * VELOCIDADE
	move_and_slide()

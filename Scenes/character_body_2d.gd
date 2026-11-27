extends CharacterBody2D

# Velocidade horizontal e força do pulo
const VELOCIDADE = 150.0
const FORCA_PULO = -320.0
const TEMPO_TOLERANCIA = 0.15

# Variáveis físicas e de tempo
var gravidade = ProjectSettings.get_setting("physics/2d/default_gravity")
var tempo_coiote = 0.0
var buffer_pulo = 0.0

# Mapeamento dos estados do personagem
enum Estado { PARADO, CORRENDO, PULANDO, CAINDO }
var estado_atual = Estado.PARADO

func _ready():
	# Mantém os pés do personagem colados ao chão
	floor_snap_length = 8.0
	# Mantém a mesma velocidade em declives
	floor_constant_speed = true

func _physics_process(delta):
	# Aplicação de gravidade e temporizador de tolerância no ar
	if not is_on_floor():
		velocity.y += gravidade * delta
		tempo_coiote -= delta
	else:
		tempo_coiote = TEMPO_TOLERANCIA

	# Gerenciamento da janela de registro de pulo
	if Input.is_action_just_pressed("pular"):
		buffer_pulo = TEMPO_TOLERANCIA
	else:
		buffer_pulo -= delta

	# Execução do pulo ao validar os limites temporais
	if buffer_pulo > 0.0 and tempo_coiote > 0.0:
		velocity.y = FORCA_PULO
		buffer_pulo = 0.0
		tempo_coiote = 0.0

	# Cálculo do deslocamento lateral e espelhamento da arte
	var direcao = Input.get_axis("mover_esquerda", "mover_direita")
	if direcao != 0:
		velocity.x = direcao * VELOCIDADE
		$AnimatedSprite2D.flip_h = (direcao < 0)
	else:
		velocity.x = move_toward(velocity.x, 0, VELOCIDADE)

	# Processamento de deslocamento e tratamento de colisões
	move_and_slide()

	# Atualização dinâmica de lógica e apresentação visual
	atualizar_estado()
	atualizar_animacao()

# -------------------------
# ESTADO DO PERSONAGEM
# -------------------------
func atualizar_estado():
	if not is_on_floor():
		if velocity.y < 0:
			estado_atual = Estado.PULANDO
		else:
			estado_atual = Estado.CAINDO
	elif velocity.x != 0:
		estado_atual = Estado.CORRENDO
	else:
		estado_atual = Estado.PARADO
		
func morrer():
	# Recarrega a fase atual imediatamente ao ser atingido pelo inimigo
	get_tree().reload_current_scene()

# -------------------------
# ANIMAÇÃO
# -------------------------
func atualizar_animacao():
	match estado_atual:
		Estado.PARADO:
			$AnimatedSprite2D.play("parado")
		Estado.CORRENDO:
			$AnimatedSprite2D.play("correndo")
		Estado.PULANDO:
			$AnimatedSprite2D.play("pulando")
		Estado.CAINDO:
			$AnimatedSprite2D.play("caindo")

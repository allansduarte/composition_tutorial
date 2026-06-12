extends Area2D

# Configurações de Rotação
@export var rotation_speed: float = 2.0

# Configurações de Elasticidade
@export var target_scale: Vector2 = Vector2(1.3, 1.3)
@export var pulse_duration: float = 0.8

var initial_scale: Vector2

func _ready() -> void:
	# Armazena a escala inicial para o loop
	initial_scale = scale
	
	# Inicia a animação elástica em loop
	_setup_pulse_animation()
	
	# Conecta o sinal de colisão a si mesmo

func _process(delta: float) -> void:
	# Lógica de Rotação
	rotation += rotation_speed * delta

func _setup_pulse_animation() -> void:
	var tween = create_tween().set_loops()
	
	# Fase de expansão elástica
	tween.tween_property(self, "scale", target_scale, pulse_duration)\
		.set_trans(Tween.TRANS_ELASTIC)\
		.set_ease(Tween.EASE_OUT)
	
	# Retorno suave ao tamanho original
	tween.tween_property(self, "scale", initial_scale, pulse_duration * 0.5)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)

func _on_body_entered(body: Node2D) -> void:
	# Lógica de Coleta
	if body.is_in_group("player"):
		_collect()

func _collect() -> void:
	print("Estrela coletada!")
	# Libera o objeto da memória
	queue_free()
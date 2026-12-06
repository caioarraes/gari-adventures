extends Area3D
# Anda devagar. Quando o gari chega perto, avança girando na direção dele e
# depois para um pouco: é a hora de bater. Deixa um motor com redução.

const REDUTOR := preload("res://jogo/redutor.tscn")
const VELOCIDADE := 1.0
const VELOCIDADE_INVESTIDA := 6.5
const DURACAO_INVESTIDA := 0.6
const DESCANSO := 1.4
const DISTANCIA := 5.0

# Quanto ela pode se afastar do ponto onde nasceu, para não sair da plataforma.
@export var alcance := 2.0

var direcao := 1.0
var investida := 0.0
var descanso := 0.0
var tempo := 0.0

@onready var centro := position.x
@onready var sprite: Sprite3D = $Sprite
@onready var gari: Node3D = get_tree().get_first_node_in_group("gari")


func _ready() -> void:
	body_entered.connect(_ao_tocar)


func _physics_process(delta: float) -> void:
	tempo += delta
	if investida > 0.0:
		investida -= delta
		position.x += direcao * VELOCIDADE_INVESTIDA * delta
		if absf(position.x - centro) >= alcance:
			position.x = centro + signf(position.x - centro) * alcance
			investida = 0.0
		if investida <= 0.0:
			descanso = DESCANSO
		sprite.frame = int(tempo * 20.0) % 2
		return

	sprite.frame = 0
	if descanso > 0.0:
		descanso -= delta
		return
	var distancia := gari.global_position - global_position
	if absf(distancia.x) < DISTANCIA and absf(distancia.y) < 1.5:
		direcao = signf(distancia.x)
		sprite.flip_h = direcao < 0.0
		investida = DURACAO_INVESTIDA
		get_tree().get_first_node_in_group("sons").get_node("Chicote").play()
		return

	position.x += direcao * VELOCIDADE * delta
	if absf(position.x - centro) >= minf(alcance, 1.0):
		position.x = centro + signf(position.x - centro) * minf(alcance, 1.0)
		direcao *= -1.0
	sprite.flip_h = direcao < 0.0


func derrotar() -> void:
	if is_queued_for_deletion():
		return
	get_tree().get_first_node_in_group("sons").get_node("Acerto").play()
	var peca := REDUTOR.instantiate()
	peca.position = position
	get_parent().add_child(peca)
	queue_free()


func _ao_tocar(corpo: Node3D) -> void:
	corpo.empurrar(global_position.x)

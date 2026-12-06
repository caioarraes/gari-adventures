extends Area3D
# Fica parada e atira folhas de papel em arco, mirando onde o gari está.
# Dá para passar correndo por baixo do arco. Deixa um trilho com motor de passo.

const TRILHO := preload("res://jogo/trilho.tscn")
const PAPEL := preload("res://jogo/papel.tscn")
const INTERVALO := 2.6
const ALCANCE_X := 8.0
const ALCANCE_Y := 4.0
const TEMPO_DE_VOO := 1.1
const GRAVIDADE_PAPEL := 10.0
const ALTURA_SAIDA := 0.9
const DURACAO_CLARAO := 0.3

var tempo := 1.0

@onready var gari: Node3D = get_tree().get_first_node_in_group("gari")
@onready var sprite: Sprite3D = $Sprite


func _ready() -> void:
	body_entered.connect(_ao_tocar)


func _physics_process(delta: float) -> void:
	tempo -= delta
	sprite.frame = 1 if tempo > INTERVALO - DURACAO_CLARAO else 0
	if tempo > 0.0:
		return
	var distancia := gari.global_position - global_position
	if absf(distancia.x) > ALCANCE_X or absf(distancia.y) > ALCANCE_Y:
		return
	tempo = INTERVALO
	sprite.flip_h = distancia.x < 0.0
	get_tree().get_first_node_in_group("sons").get_node("FaiscaInimiga").play()
	# Velocidade para a folha cair no peito do gari depois de TEMPO_DE_VOO.
	var alvo := distancia + Vector3(0.0, 0.8 - ALTURA_SAIDA, 0.0)
	var papel := PAPEL.instantiate()
	papel.position = position + Vector3(0.0, ALTURA_SAIDA, 0.0)
	papel.gravidade = GRAVIDADE_PAPEL
	papel.velocidade = Vector3(alvo.x / TEMPO_DE_VOO, alvo.y / TEMPO_DE_VOO + GRAVIDADE_PAPEL * TEMPO_DE_VOO / 2.0, 0.0)
	get_parent().add_child(papel)


func derrotar() -> void:
	if is_queued_for_deletion():
		return
	get_tree().get_first_node_in_group("sons").get_node("Acerto").play()
	var peca := TRILHO.instantiate()
	peca.position = position
	get_parent().add_child(peca)
	queue_free()


func _ao_tocar(corpo: Node3D) -> void:
	corpo.empurrar(global_position.x)

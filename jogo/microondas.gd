extends Area3D

signal derrotado

const MOTOR := preload("res://jogo/motor.tscn")
const FAISCA := preload("res://jogo/faisca_inimiga.tscn")
const INTERVALO := 2.4
const VELOCIDADE_FAISCA := 5.0
const ALCANCE_X := 6.0
const ALCANCE_Y := 2.5
const ALTURA_FAISCA := 0.7
const DURACAO_CLARAO := 0.2

var tempo := INTERVALO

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
	get_tree().get_first_node_in_group("sons").get_node("FaiscaInimiga").play()
	var faisca := FAISCA.instantiate()
	faisca.position = position + Vector3(0.0, ALTURA_FAISCA, 0.0)
	faisca.velocidade = Vector3(signf(distancia.x) * VELOCIDADE_FAISCA, 0.0, 0.0)
	get_parent().add_child(faisca)


func derrotar() -> void:
	if is_queued_for_deletion():
		return
	get_tree().get_first_node_in_group("sons").get_node("Acerto").play()
	var motor := MOTOR.instantiate()
	motor.position = position
	get_parent().add_child(motor)
	derrotado.emit()
	queue_free()


func _ao_tocar(corpo: Node3D) -> void:
	corpo.empurrar(global_position.x)

extends Area3D
# Anda pouco. A cada INTERVALO pisca em azul e solta uma descarga em volta de
# si. Ficar longe durante a descarga e bater logo depois. Deixa a placa da fonte.

const PLACA := preload("res://jogo/placa.tscn")
const VELOCIDADE := 0.8
const ALCANCE := 1.0
const INTERVALO := 3.0
const AVISO := 0.8
const DURACAO := 0.35
const DISTANCIA_PARA_ATIVAR := 8.0

var direcao := 1.0
var espera := INTERVALO
var descarga := 0.0

@onready var centro := position.x
@onready var sprite: Sprite3D = $Sprite
@onready var forma_descarga: CollisionShape3D = $Descarga
@onready var anel: Sprite3D = $Anel
@onready var gari: Node3D = get_tree().get_first_node_in_group("gari")


func _ready() -> void:
	body_entered.connect(_ao_tocar)


func _physics_process(delta: float) -> void:
	if descarga > 0.0:
		descarga -= delta
		anel.scale = Vector3.ONE * (1.0 - descarga / DURACAO * 0.5)
		anel.rotation.z += delta * 8.0
		if descarga <= 0.0:
			forma_descarga.set_deferred("disabled", true)
			anel.visible = false
		return

	if absf(gari.global_position.x - global_position.x) > DISTANCIA_PARA_ATIVAR:
		espera = INTERVALO
	espera -= delta
	sprite.frame = 1 if espera < AVISO and int(espera * 12.0) % 2 == 0 else 0
	if espera <= 0.0:
		espera = INTERVALO
		descarga = DURACAO
		anel.visible = true
		forma_descarga.set_deferred("disabled", false)
		get_tree().get_first_node_in_group("sons").get_node("Choque").play()
		return
	if espera < AVISO:
		return

	position.x += direcao * VELOCIDADE * delta
	if absf(position.x - centro) >= ALCANCE:
		position.x = centro + signf(position.x - centro) * ALCANCE
		direcao *= -1.0


func derrotar() -> void:
	if is_queued_for_deletion():
		return
	get_tree().get_first_node_in_group("sons").get_node("Acerto").play()
	var peca := PLACA.instantiate()
	peca.position = position
	get_parent().add_child(peca)
	queue_free()


func _ao_tocar(corpo: Node3D) -> void:
	corpo.empurrar(global_position.x)

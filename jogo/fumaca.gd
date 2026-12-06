extends Node3D
# Fumaça de cabos queimados. Dentro dela, o gari perde 1 ponto de vida a cada
# DANO_A_CADA segundos, e as nuvens na frente escondem os inimigos. Com o
# purificador de ar, as nuvens em volta do gari somem: é a bolha de ar limpo.

const NUVEM := preload("res://arte/fumaca.png")
const ESPACO := 1.5
const RAIO_BOLHA := 2.8
const DANO_A_CADA := 1.5
const OPACIDADE := 0.8

@export var largura := 30.0
@export var altura := 6.0

var nuvens: Array[Sprite3D] = []
var tempo_dano := 0.0
var tempo := 0.0

@onready var gari: Node3D = get_tree().get_first_node_in_group("gari")


func _ready() -> void:
	var x := -largura / 2.0
	var n := 0
	while x <= largura / 2.0:
		var y := 0.6
		while y <= altura:
			for z in [1.4, -1.6]:
				var nuvem := Sprite3D.new()
				nuvem.texture = NUVEM
				nuvem.pixel_size = 0.12
				nuvem.position = Vector3(x + (0.5 if n % 2 == 0 else 0.0), y, z)
				nuvem.set_meta("base", nuvem.position)
				nuvem.set_meta("fase", n * 1.7)
				add_child(nuvem)
				nuvens.append(nuvem)
				n += 1
			y += ESPACO
		x += ESPACO


func _dentro() -> bool:
	var local := gari.global_position - global_position
	return absf(local.x) < largura / 2.0 and local.y > -0.5 and local.y < altura


func _process(delta: float) -> void:
	tempo += delta
	var centro: Vector3 = gari.global_position + Vector3(0.0, 0.9, 0.0)
	for nuvem in nuvens:
		var base: Vector3 = nuvem.get_meta("base")
		var fase: float = nuvem.get_meta("fase")
		nuvem.position = base + Vector3(sin(tempo * 0.5 + fase) * 0.3, sin(tempo * 0.7 + fase) * 0.15, 0.0)
		var alfa := OPACIDADE
		if gari.tem_purificador:
			var distancia := Vector2(nuvem.global_position.x - centro.x, nuvem.global_position.y - centro.y).length()
			alfa *= clampf((distancia - 1.4) / (RAIO_BOLHA - 1.4), 0.0, 1.0)
		nuvem.modulate.a = alfa


func _physics_process(delta: float) -> void:
	if gari.tem_purificador or not _dentro():
		tempo_dano = 0.0
		return
	tempo_dano += delta
	if tempo_dano >= DANO_A_CADA:
		tempo_dano = 0.0
		gari.tossir()

extends Area3D
# Fica parado. De tempos em tempos o ímã liga e puxa o gari na direção dele,
# sem dano, e encostar nele também não machuca: o perigo é ser puxado para fora
# de uma plataforma ou para o chão eletrificado. Andar contra o puxão vence.
# Deixa um ímã de neodímio.

const IMA := preload("res://jogo/ima.tscn")
const ALCANCE := 6.0
const FORCA := 3.5
const LIGADO := 2.0
const DESLIGADO := 1.6

var tempo := 0.0

@onready var gari: Node3D = get_tree().get_first_node_in_group("gari")
@onready var sprite: Sprite3D = $Sprite


func _physics_process(delta: float) -> void:
	tempo = fmod(tempo + delta, LIGADO + DESLIGADO)
	var ligado := tempo < LIGADO
	sprite.frame = 1 if ligado and int(tempo * 8.0) % 2 == 0 else 0
	if not ligado:
		return
	var distancia := gari.global_position - global_position
	if absf(distancia.x) < ALCANCE and absf(distancia.y) < 2.0 and absf(distancia.x) > 0.3:
		gari.puxao = -signf(distancia.x) * FORCA


func derrotar() -> void:
	if is_queued_for_deletion():
		return
	get_tree().get_first_node_in_group("sons").get_node("Acerto").play()
	var peca := IMA.instantiate()
	peca.position = position
	get_parent().add_child(peca)
	queue_free()

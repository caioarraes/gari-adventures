extends Node3D
# Trecho do chão com pregos e parafusos espalhados. Pisar machuca e joga o gari
# de volta, como o chão eletrificado. Com o varredor magnético, os pregos voam
# até a vassoura quando o gari chega perto, e o trecho fica limpo.

const PREGOS := preload("res://arte/pregos.png")
const DISTANCIA_PARA_LIMPAR := 3.0

@export var largura := 6.0

var limpo := false
var ladrilhos: Array[Sprite3D] = []

@onready var zona: Area3D = $Zona
@onready var gari: Node3D = get_tree().get_first_node_in_group("gari")


func _ready() -> void:
	var forma: BoxShape3D = $Zona/Colisao.shape.duplicate()
	forma.size.x = largura
	$Zona/Colisao.shape = forma
	for z in [-1.2, -0.2, 0.8]:
		for i in int(largura):
			var ladrilho := Sprite3D.new()
			ladrilho.texture = PREGOS
			ladrilho.pixel_size = 0.053
			ladrilho.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
			ladrilho.alpha_cut = SpriteBase3D.ALPHA_CUT_DISCARD
			ladrilho.position = Vector3(-largura / 2.0 + 0.5 + i + z * 0.3, 0.16, z)
			add_child(ladrilho)
			ladrilhos.append(ladrilho)


func _physics_process(_delta: float) -> void:
	if limpo:
		return
	var distancia := gari.global_position - global_position
	if gari.tem_varredor and absf(distancia.x) < largura / 2.0 + DISTANCIA_PARA_LIMPAR and absf(distancia.y) < 5.0:
		_limpar()
		return
	for corpo in zona.get_overlapping_bodies():
		if corpo.is_on_floor():
			corpo.ferir_no_chao()


func _limpar() -> void:
	limpo = true
	get_tree().get_first_node_in_group("sons").get_node("Fabricar").play()
	for ladrilho in ladrilhos:
		var atraso := absf(ladrilho.global_position.x - gari.global_position.x) * 0.06
		var tween := create_tween()
		tween.tween_interval(atraso)
		tween.tween_property(ladrilho, "global_position", gari.global_position + Vector3(gari.olhando * 0.9, 0.9, 0.1), 0.3)
		tween.tween_callback(ladrilho.queue_free)

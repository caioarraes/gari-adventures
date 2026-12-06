extends Area3D
# Material deixado por um inimigo da fase 2. tipo diz qual é: redutor, trilho,
# ima, ventoinha ou placa. Com o varredor magnético, ele voa até o gari.

const ALCANCE_VARREDOR := 5.0
const VELOCIDADE_VARREDOR := 9.0

@export var tipo := ""

@onready var gari: Node3D = get_tree().get_first_node_in_group("gari")


func _physics_process(delta: float) -> void:
	if gari.tem_varredor:
		var alvo := gari.global_position + Vector3(0.0, 0.6, 0.0)
		if global_position.distance_to(alvo) < ALCANCE_VARREDOR:
			global_position = global_position.move_toward(alvo, VELOCIDADE_VARREDOR * delta)
	for corpo in get_overlapping_bodies():
		corpo.guardar_peca(tipo)
		queue_free()

extends Node3D
# Ponto onde o cabo do guincho se prende. Acende quando o gari pode usá-lo.

@onready var gari: Node3D = get_tree().get_first_node_in_group("gari")
@onready var sprite: Sprite3D = $Sprite


func _process(_delta: float) -> void:
	sprite.modulate = Color(1.7, 1.7, 1.2) if gari.gancho_mirado == self else Color.WHITE

extends Area3D
# Na fase 1, liga com a corrente que o gari traz do chão eletrificado. Na fase 2
# (precisa_fonte), liga quando o gari encosta e conecta a fonte de bancada.

signal ligado

@export var precisa_fonte := false

@onready var sprite: Sprite3D = $Sprite
@onready var luz: OmniLight3D = $Luz


func _physics_process(_delta: float) -> void:
	for corpo in get_overlapping_bodies():
		if precisa_fonte:
			corpo.perto_do_gerador = true
			if corpo.tem_fonte and Input.is_action_just_pressed("aterramento"):
				corpo.ligar_fonte_em(self)
				_ligar()
		elif corpo.entregar_carga():
			_ligar()


func _ligar() -> void:
	sprite.frame = 1
	luz.visible = true
	get_tree().get_first_node_in_group("sons").get_node("Gerador").play()
	ligado.emit()
	set_physics_process(false)

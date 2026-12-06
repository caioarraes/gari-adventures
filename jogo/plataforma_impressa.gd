extends StaticBody3D
# Plataforma feita pela impressora do gari. Pisca no fim e some.

const DURACAO := 2.0
const AVISO := 0.7

var tempo := DURACAO

@onready var sprite: Sprite3D = $Sprite


func _physics_process(delta: float) -> void:
	tempo -= delta
	sprite.visible = tempo > AVISO or int(tempo * 10.0) % 2 == 0
	if tempo <= 0.0:
		queue_free()

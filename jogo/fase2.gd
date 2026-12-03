extends Node3D
# Fase 2. Fica na mesma cena da fase 1, mais adiante na rua, para o gari chegar
# com tudo o que montou. A tela entre fases (tela.gd) o traz até $Inicio.

signal concluida

@onready var inicio: Marker3D = $Inicio


func _ready() -> void:
	$Chegada.body_entered.connect(_ao_chegar, CONNECT_ONE_SHOT)


func _ao_chegar(_corpo: Node3D) -> void:
	concluida.emit()

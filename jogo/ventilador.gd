extends Area3D
# Fica parado e, de tempos em tempos, sopra um vento baixo na direção do gari,
# que o empurra para trás sem dano. Pular por cima do vento ou esperar ele
# parar resolve. Deixa uma ventoinha.

const VENTOINHA := preload("res://jogo/ventoinha.tscn")
const VENTO := preload("res://arte/vento.png")
const ALCANCE := 6.0
const ALTURA_VENTO := 1.2
const FORCA := 5.0
const LIGADO := 1.8
const DESLIGADO := 1.6
const RISCOS := 4

var tempo := LIGADO
var lado := -1.0
var riscos: Array[Sprite3D] = []

@onready var gari: Node3D = get_tree().get_first_node_in_group("gari")
@onready var sprite: Sprite3D = $Sprite


func _ready() -> void:
	body_entered.connect(_ao_tocar)
	for i in RISCOS:
		var risco := Sprite3D.new()
		risco.texture = VENTO
		risco.pixel_size = 0.053
		risco.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
		risco.modulate = Color(1, 1, 1, 0.7)
		risco.visible = false
		add_child(risco)
		riscos.append(risco)


func _physics_process(delta: float) -> void:
	var antes := tempo
	tempo = fmod(tempo + delta, LIGADO + DESLIGADO)
	if tempo < antes:
		lado = signf(gari.global_position.x - global_position.x)
		if lado == 0.0:
			lado = -1.0
	var ligado := tempo < LIGADO
	sprite.frame = int(tempo * (16.0 if ligado else 3.0)) % 2

	for i in riscos.size():
		var risco := riscos[i]
		risco.visible = ligado
		var andado := fmod(tempo * 7.0 + i * ALCANCE / RISCOS, ALCANCE)
		risco.position = Vector3(lado * (0.6 + andado), 0.3 + 0.25 * i, 0.3)
	if not ligado:
		return
	var distancia := gari.global_position - global_position
	if distancia.x * lado > 0.0 and absf(distancia.x) < ALCANCE and distancia.y > -0.5 and distancia.y < ALTURA_VENTO:
		gari.puxao = lado * FORCA


func derrotar() -> void:
	if is_queued_for_deletion():
		return
	get_tree().get_first_node_in_group("sons").get_node("Acerto").play()
	var peca := VENTOINHA.instantiate()
	peca.position = position
	get_parent().add_child(peca)
	queue_free()


func _ao_tocar(corpo: Node3D) -> void:
	corpo.empurrar(global_position.x)

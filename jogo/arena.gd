extends Node3D
# Encontro de combate. Quando o gari entra na Zona, as barreiras fecham e as
# ondas (filhos chamados Onda1, Onda2...) aparecem uma por vez. Quando a última
# acaba, as barreiras abrem e a arena emite "vencida".
#
# Para pôr um inimigo novo numa arena, basta instanciar a cena dele dentro de
# uma onda. Conta como inimigo todo filho que tenha o método derrotar(), igual
# à vassourada e às faíscas do gari.
#
# Se o gari sair da zona, por exemplo ao voltar para um ecoponto depois de
# perder a vida, as barreiras abrem. Os inimigos que ele já derrotou continuam
# derrotados, e a onda atual continua de onde parou.

signal vencida

const ALTURA_ABERTA := 5.0
const DURACAO_GRADE := 0.35
# Inimigo de onda nova pisca por este tempo antes de agir, sem tocar nem ser tocado.
const AVISO := 1.2
# E só começa a agir com o gari a pelo menos esta distância, ou depois de
# AVISO_MAXIMO, para não travar a onda com o gari parado ao lado.
const DISTANCIA_SEGURA := 2.5
const AVISO_MAXIMO := 3.0

var ondas: Array[Node3D] = []
var onda_atual := 0
var fechada := false
# Inimigos da onda atual que ainda estão piscando, antes de agir.
var chegando: Array[Node3D] = []
var tempo_aviso := 0.0

@onready var zona: Area3D = $Zona
@onready var barreiras: Node3D = $Barreiras


func _ready() -> void:
	for filho in get_children():
		if filho.name.begins_with("Onda"):
			ondas.append(filho)
			_ligar_onda(filho, false)
	for barreira: CSGBox3D in barreiras.get_children():
		barreira.set_meta("y_fechada", barreira.position.y)
	fechada = true
	_fechar(false, false)


func _physics_process(delta: float) -> void:
	var gari_dentro := not zona.get_overlapping_bodies().is_empty()
	# A zona começa um pouco depois das grades. Com a arena fechada, encostar na
	# grade não abre: só abre se o gari saiu de entre as grades, como ao perder a vida.
	if fechada and not gari_dentro:
		gari_dentro = _entre_grades()
	if gari_dentro != fechada:
		_fechar(gari_dentro)
	if not fechada:
		return
	if not ondas[onda_atual].visible:
		_ligar_onda(ondas[onda_atual], true)
	_avisar_chegada(delta)
	if _inimigos_vivos(ondas[onda_atual]) > 0:
		return
	onda_atual += 1
	if onda_atual < ondas.size():
		get_tree().get_first_node_in_group("sons").get_node("Cerca").play()
		return
	_fechar(false)
	set_physics_process(false)
	vencida.emit()


func _entre_grades() -> bool:
	var x: float = get_tree().get_first_node_in_group("gari").global_position.x
	var grades := barreiras.get_children()
	return x > grades[0].global_position.x and x < grades[1].global_position.x


func _inimigos_vivos(onda: Node3D) -> int:
	var vivos := 0
	for filho in onda.get_children():
		if filho.has_method("derrotar") and not filho.is_queued_for_deletion():
			vivos += 1
	return vivos


# Onda desligada fica invisível e fora da física: não anda, não atira e não
# pode ser atingida. Ao ligar, cada inimigo começa piscando, ainda desligado.
func _ligar_onda(onda: Node3D, ligada: bool) -> void:
	onda.visible = ligada
	onda.process_mode = Node.PROCESS_MODE_INHERIT if ligada else Node.PROCESS_MODE_DISABLED
	if not ligada:
		return
	tempo_aviso = 0.0
	for filho in onda.get_children():
		if filho.has_method("derrotar"):
			filho.process_mode = Node.PROCESS_MODE_DISABLED
			chegando.append(filho)


# Os inimigos que estão chegando piscam no lugar onde vão aparecer. Depois do
# aviso, cada um passa a agir quando o gari não está em cima dele, ou ao fim
# do aviso máximo.
func _avisar_chegada(delta: float) -> void:
	if chegando.is_empty():
		return
	tempo_aviso += delta
	var gari: Node3D = get_tree().get_first_node_in_group("gari")
	for inimigo in chegando.duplicate():
		var distancia := Vector2(inimigo.global_position.x - gari.global_position.x, inimigo.global_position.y - gari.global_position.y).length()
		if tempo_aviso >= AVISO_MAXIMO or (tempo_aviso >= AVISO and distancia > DISTANCIA_SEGURA):
			inimigo.visible = true
			inimigo.process_mode = Node.PROCESS_MODE_INHERIT
			chegando.erase(inimigo)
		else:
			inimigo.visible = int(tempo_aviso * 10.0) % 2 == 0


# Abertas, as grades ficam suspensas no alto, à vista, como portões de correr.
# Ao fechar ou abrir, deslizam em vez de surgir ou sumir de uma vez.
func _fechar(fechar: bool, animar := true) -> void:
	if fechar == fechada and animar:
		return
	fechada = fechar
	for barreira: CSGBox3D in barreiras.get_children():
		var alvo: float = barreira.get_meta("y_fechada") + (0.0 if fechar else ALTURA_ABERTA)
		if not animar:
			barreira.position.y = alvo
			continue
		create_tween().tween_property(barreira, "position:y", alvo, DURACAO_GRADE)
	if animar:
		get_tree().get_first_node_in_group("sons").get_node("Portao").play()

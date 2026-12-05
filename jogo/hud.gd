extends CanvasLayer

const COR_VAZIO := Color(0.1, 0.12, 0.15, 0.75)
const COR_CELULA := Color(0.3, 0.95, 0.55, 1)
const COR_MOTOR := Color(0.85, 0.5, 0.25, 1)
const COR_ENERGIA := Color(1.0, 0.86, 0.3, 1)
const COR_COBRE := Color(0.95, 0.6, 0.3, 1)
const COR_ATERRAMENTO := Color(0.45, 0.75, 1.0, 1)
const COR_VIDA := Color(0.95, 0.25, 0.25, 1)

@onready var gari = $"../Gari"
@onready var info_celulas: Label = $Linhas/LinhaCelulas/Info
@onready var linha_motores: Control = $Linhas/LinhaMotores
@onready var info_motores: Label = $Linhas/LinhaMotores/Info
@onready var linha_energia: Control = $Linhas/LinhaEnergia
@onready var info_energia: Label = $Linhas/LinhaEnergia/Info
@onready var controles: Label = $Controles
@onready var linha_cobre: Control = $Linhas/LinhaCobre
@onready var info_cobre: Label = $Linhas/LinhaCobre/Info
@onready var titulo_cobre: Label = $Linhas/LinhaCobre/Titulo

var pips_celulas: Array[ColorRect] = []
var pips_motores: Array[ColorRect] = []
var pips_energia: Array[ColorRect] = []
var pips_cobre: Array[ColorRect] = []
var pips_vida: Array[ColorRect] = []
# Verdadeiro quando o último botão apertado foi de um controle.
var usando_controle := false


func _ready() -> void:
	pips_vida = _criar_pips($LinhaVida/Pips, gari.VIDA_MAXIMA)
	pips_celulas = _criar_pips($Linhas/LinhaCelulas/Pips, gari.CELULAS_POR_POWERBANK)
	pips_motores = _criar_pips($Linhas/LinhaMotores/Pips, gari.MOTORES_PARA_PISTOLA)
	pips_energia = _criar_pips($Linhas/LinhaEnergia/Pips, gari.ENERGIA_MAXIMA_TOTAL)
	pips_cobre = _criar_pips($Linhas/LinhaCobre/Pips, gari.COBRE_PARA_MALHA)


func _criar_pips(linha: HBoxContainer, quantidade: int) -> Array[ColorRect]:
	var pips: Array[ColorRect] = []
	for i in quantidade:
		var pip := ColorRect.new()
		pip.custom_minimum_size = Vector2(24, 24)
		pip.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		linha.add_child(pip)
		pips.append(pip)
	return pips


# Troca as dicas de tecla pelas de controle conforme o último aparelho usado.
func _input(evento: InputEvent) -> void:
	if evento is InputEventJoypadButton or (evento is InputEventJoypadMotion and absf(evento.axis_value) > 0.5):
		usando_controle = true
	elif evento is InputEventKey:
		usando_controle = false


func _botao(tecla: String, botao: String) -> String:
	return botao if usando_controle else tecla


func _process(_delta: float) -> void:
	for i in pips_vida.size():
		pips_vida[i].color = COR_VIDA if i < gari.vida else COR_VAZIO
	_mostrar_celulas()
	_mostrar_motores()
	_mostrar_energia()
	_mostrar_cobre()
	controles.text = _botao("A/D: andar   Espaço: pular   J: vassourada", "Analógico: andar   A: pular   X: vassourada")
	if gari.tem_arma:
		controles.text += "   %s: atirar" % _botao("K", "B")
	if gari.tem_malha:
		controles.text += "   %s: repor aterramento" % _botao("F", "Y")


func _mostrar_celulas() -> void:
	var no_maximo: bool = gari.powerbanks >= gari.MAXIMO_POWERBANKS
	for i in pips_celulas.size():
		pips_celulas[i].visible = not no_maximo
		pips_celulas[i].color = COR_CELULA if i < gari.celulas else COR_VAZIO

	if no_maximo:
		info_celulas.text = "%d powerbanks nas costas. Cada célula nova recarrega a pistola" % gari.powerbanks
	elif gari.celulas >= gari.CELULAS_POR_POWERBANK:
		info_celulas.text = "[%s] Montar powerbank: +%d de energia" % [_botao("Q", "LB"), gari.ENERGIA_POR_POWERBANK]
	else:
		var faltam: int = gari.CELULAS_POR_POWERBANK - gari.celulas
		info_celulas.text = "%s %d para o powerbank (+%d de energia)" % [_verbo_faltar(faltam), faltam, gari.ENERGIA_POR_POWERBANK]


func _mostrar_motores() -> void:
	linha_motores.visible = gari.motores > 0 and not gari.tem_arma
	for i in pips_motores.size():
		pips_motores[i].color = COR_MOTOR if i < gari.motores else COR_VAZIO

	if gari.motores >= gari.MOTORES_PARA_PISTOLA:
		info_motores.text = "[%s] Montar pistola-dínamo" % _botao("R", "RB")
	else:
		var faltam: int = gari.MOTORES_PARA_PISTOLA - gari.motores
		info_motores.text = "%s %d para a pistola-dínamo" % [_verbo_faltar(faltam), faltam]


func _mostrar_energia() -> void:
	linha_energia.visible = gari.tem_arma
	for i in pips_energia.size():
		pips_energia[i].visible = i < gari.energia_maxima
		pips_energia[i].color = COR_ENERGIA if i < gari.energia else COR_VAZIO

	if gari.energia_maxima == 0:
		info_energia.text = "Sem powerbank a pistola não guarda carga. Junte células e aperte [%s]" % _botao("Q", "LB")
	elif gari.energia < gari.energia_maxima:
		info_energia.text = "[%s] Atirar. O dínamo gera mais carga" % _botao("K", "B")
	else:
		info_energia.text = "[%s] Atirar. Carga cheia" % _botao("K", "B")


func _mostrar_cobre() -> void:
	linha_cobre.visible = gari.cobre > 0 or gari.tem_malha
	# Antes da malha, os quadrados contam o cobre. Depois, mostram o aterramento.
	for i in pips_cobre.size():
		if gari.tem_malha:
			pips_cobre[i].color = COR_ATERRAMENTO if i < gari.aterramento else COR_VAZIO
		else:
			pips_cobre[i].color = COR_COBRE if i < gari.cobre else COR_VAZIO

	if gari.tem_malha:
		titulo_cobre.text = "Aterramento"
		titulo_cobre.add_theme_color_override("font_color", COR_ATERRAMENTO)
		var cobres := "%d cobre%s" % [gari.cobre, "" if gari.cobre == 1 else "s"]
		if gari.aterramento < gari.ATERRAMENTO_MAXIMO and gari.cobre > 0:
			info_cobre.text = "%s. [%s] Repor aterramento (1 cobre por ponto)" % [cobres, _botao("F", "Y")]
		elif gari.aterramento == 0:
			info_cobre.text = "Sem aterramento! Derrote fios para pegar cobre"
		else:
			info_cobre.text = "%s. O chão eletrificado gasta a malha" % cobres
	elif gari.cobre >= gari.COBRE_PARA_MALHA:
		info_cobre.text = "[%s] Fazer malha de aterramento" % _botao("F", "Y")
	else:
		var faltam: int = gari.COBRE_PARA_MALHA - gari.cobre
		info_cobre.text = "%s %d para a malha de aterramento" % [_verbo_faltar(faltam), faltam]


func _verbo_faltar(quantidade: int) -> String:
	return "Falta" if quantidade == 1 else "Faltam"

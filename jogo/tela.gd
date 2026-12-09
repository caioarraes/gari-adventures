extends CanvasLayer
# Telas sobre o jogo: menu inicial, pausa (Esc ou Start), controles, passagem entre
# fases, vitória e créditos. Fica sempre processando (process_mode 3), porque
# quase todas essas telas pausam a árvore.

# Legenda da tela de controles: cor, ação, teclado e controle. As cores são as
# mesmas das teclas e botões desenhados por ferramentas/gerar_controles.gd.
const LEGENDA := [
	["#d8dde6", "Andar", "A / D ou setas", "Direcional ou analógico"],
	["#3ecf6a", "Pular", "Espaço, W ou seta para cima", "A"],
	["#f08c28", "Vassourada", "J ou X", "X"],
	["#e8484a", "Atirar · Imprimir plataforma", "K ou C", "B"],
	["#b070e8", "Montar powerbank", "Q", "LB"],
	["#f0d040", "Pistola-dínamo · Guincho", "R", "RB"],
	["#3fb8f0", "Malha · Fonte de bancada", "F", "Y"],
	["#f070b0", "Pausar", "Esc", "Start"],
]

const INTEGRANTES := [
	"Caio Monteiro Arraes",
	"Enrico Augusto Pagani da Silva",
	"Jean Lucas Rocha dos Santos",
	"Gabriel Evangelista Gonçalves da Silva",
]

const CENAS_EDUCATIVAS := preload("res://jogo/cutscene.gd")

const CREDITOS := """[font_size=36][b]GARI ADVENTURES[/b][/font_size]


[font_size=22]Trabalho Prático de Computação e Sustentabilidade[/font_size]


[font_size=26][b]GRUPO 3[/b][/font_size]

[font_size=24]%s[/font_size]


[font_size=24][b]MOTOR E FONTE[/b][/font_size]

[font_size=20]Godot Engine 4.7.2, licença MIT
Open Sans, SIL Open Font License 1.1[/font_size]


[font_size=24][b]FONTES DA RECICLAGEM REAL[/b][/font_size]

[font_size=16]Clique nos títulos para abrir as fontes originais.[/font_size]

%s

[font_size=16]Referências completas também no relatório e em cerebro/reciclagem.md.[/font_size]


[font_size=24][b]SEGURANÇA E APRENDIZADO[/b][/font_size]

[font_size=18]As ferramentas do jogo são inspiradas em práticas reais,
mas seus efeitos foram adaptados de forma fictícia.
O jogo não é um manual de desmontagem ou reparo.

Procure profissionais capacitados para reaproveitar peças.
Encaminhe baterias e aparelhos a pontos de coleta adequados.


Lixo eletrônico ainda tem peças que funcionam.
Leve aparelhos velhos a pontos de coleta.[/font_size]


[font_size=28][b]Obrigado por jogar![/b][/font_size]"""

const VELOCIDADE_CREDITOS := 55.0

# Volumes, tela cheia e a fase 2 liberada ficam salvos aqui entre uma partida e outra.
const ARQUIVO_CONFIGURACOES := "user://configuracoes.cfg"
# Linha da tela de configurações e o canal de áudio que ela controla.
const CANAIS := {"Geral": "Master", "Musica": "Musica", "Efeitos": "Efeitos"}
const COR_SELECIONADA := Color(0.95, 0.42, 0.08)

# Largura de cada quadro nas folhas de sprite usadas na arte do menu.
const QUADRO_GARI := 24
const QUADRO_NOTEBOOK := 26
const QUADRO_MICROONDAS := 28
const QUADRO_FIO := 40

# menu, controles, creditos, jogando, pausa, entre_fases, fim ou creditos_finais.
var estado := "menu"
# Para onde Controles e Créditos voltam: "menu" ou "pausa".
var voltar_para := "menu"
# Evita que o mesmo Espaço que escolheu um botão já feche a tela aberta por ele.
var quadro_da_troca := 0
# Relógio das animações da arte do menu.
var tempo_arte := 0.0
var sobre_link_creditos := false
var configuracoes := ConfigFile.new()

@onready var painel: Control = $Painel
@onready var titulo: Label = $Painel/Titulo
@onready var texto: Label = $Painel/Texto
@onready var menu: VBoxContainer = $Painel/Menu
@onready var dica: Label = $Painel/Dica
@onready var texto_creditos: RichTextLabel = $Painel/TextoCreditos
@onready var tela_controles: Control = $Painel/TelaControles
@onready var tela_configuracoes: Control = $Painel/TelaConfiguracoes
@onready var lista: VBoxContainer = $Painel/TelaConfiguracoes/Centro/Lista
@onready var arte: Control = $Painel/Arte
@onready var hud: CanvasLayer = $"../HUD"
@onready var gari = $"../Gari"
@onready var sons: Node = $"../Sons"
@onready var fase2: Node3D = $"../Fase2"


func _ready() -> void:
	for botao: Button in menu.get_children():
		botao.pressed.connect(_ao_escolher.bind(botao.name))

	texto_creditos.bbcode_enabled = true
	texto_creditos.mouse_filter = Control.MOUSE_FILTER_STOP
	texto_creditos.scroll_active = false

	texto_creditos.text = "[center]" + (CREDITOS % ["\n".join(INTEGRANTES), _fontes_creditos()]) + "[/center]"
	texto_creditos.meta_clicked.connect(_abrir_fonte)
	texto_creditos.meta_hover_started.connect(_iniciar_hover_fonte)
	texto_creditos.meta_hover_ended.connect(_encerrar_hover_fonte)
	texto_creditos.mouse_exited.connect(_sair_creditos_com_mouse)
	_montar_legenda()
	_preparar_configuracoes()
	_abrir_menu("menu")


func _process(delta: float) -> void:
	if arte.visible:
		_animar_arte(delta)
	if Engine.get_process_frames() == quadro_da_troca:
		return
	var voltar := Input.is_action_just_pressed("ui_cancel") or Input.is_action_just_pressed("pular") or Input.is_action_just_pressed("pausar")
	match estado:
		"jogando":
			if Input.is_action_just_pressed("pausar") and not get_tree().paused:
				_abrir_menu("pausa")
		"pausa":
			if Input.is_action_just_pressed("pausar") or Input.is_action_just_pressed("ui_cancel"):
				_ao_escolher("Continuar")
		"configuracoes":
			if Input.is_action_just_pressed("ui_cancel") or Input.is_action_just_pressed("pausar"):
				_abrir_menu(voltar_para)
		"controles":
			if voltar:
				_abrir_menu(voltar_para)
		"creditos":
			if _rolar_creditos(delta) or voltar:
				_abrir_menu("menu")
		"creditos_finais":
			if _rolar_creditos(delta) or voltar:
				_reiniciar()
		"entre_fases":
			if Input.is_action_just_pressed("pular"):
				ir_para_fase2()
		"fim":
			if Input.is_action_just_pressed("pular"):
				_mostrar_creditos("creditos_finais")


func _trocar(novo: String) -> void:
	estado = novo
	quadro_da_troca = Engine.get_process_frames()


# Menu inicial ("menu") ou de pausa ("pausa"). Os botões mudam conforme o caso.
func _abrir_menu(qual: String) -> void:
	_trocar(qual)
	get_tree().paused = true
	painel.visible = true
	texto_creditos.visible = false
	menu.visible = true
	tela_controles.visible = false
	tela_configuracoes.visible = false
	var inicial := qual == "menu"
	titulo.text = "GARI ADVENTURES" if inicial else "Pausa"
	texto.text = "Um gari reaproveita tudo o que o mundo jogou fora." if inicial else ""
	dica.text = "Setas ou direcional para escolher, Espaço, Enter ou A para confirmar" + ("" if inicial else ", Esc ou Start para voltar ao jogo")
	menu.get_node("Jogar").visible = inicial
	_mostrar_botao_fase2(inicial)
	menu.get_node("Creditos").visible = inicial
	menu.get_node("Sair").visible = inicial
	menu.get_node("Continuar").visible = not inicial
	menu.get_node("Recomecar").visible = not inicial
	arte.visible = inicial
	hud.visible = not inicial
	menu.get_node("Jogar" if inicial else "Continuar").grab_focus()


func _ao_escolher(botao: String) -> void:
	match botao:
		"Jogar":
			comecar()
		"Fase2":
			ir_para_fase2()
		"Continuar":
			_trocar("jogando")
			painel.visible = false
			get_tree().paused = false
		"Controles":
			voltar_para = estado
			_trocar("controles")
			arte.visible = false
			menu.visible = false
			titulo.text = ""
			texto.text = ""
			tela_controles.visible = true
			dica.text = "Espaço, Esc, A ou B para voltar"
		"Configuracoes":
			voltar_para = estado
			_trocar("configuracoes")
			menu.visible = false
			arte.visible = false
			titulo.text = ""
			texto.text = ""
			tela_configuracoes.visible = true
			dica.text = "Setas ou direcional para escolher e ajustar, Esc ou B para voltar"
			lista.get_node("Geral/Barra").grab_focus()
		"Creditos":
			_mostrar_creditos("creditos")
		"Recomecar":
			_reiniciar()
		"Sair":
			get_tree().quit()


# A fase 2 só pode ser escolhida no menu depois de vencer a fase 1 uma vez.
func _mostrar_botao_fase2(inicial: bool) -> void:
	var botao: Button = menu.get_node("Fase2")
	var liberada: bool = configuracoes.get_value("progresso", "fase2", false)
	botao.visible = inicial
	botao.disabled = not liberada
	botao.focus_mode = Control.FOCUS_ALL if liberada else Control.FOCUS_NONE
	botao.text = "Jogar fase 2" if liberada else "Fase 2: vença a fase 1"


func comecar() -> void:
	_trocar("jogando")
	hud.visible = true
	arte.visible = false
	painel.visible = false
	get_tree().paused = false
	sons.get_node("Musica").play()


func _reiniciar() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


# Apenas os créditos interpretam as referências como links.
func _formatar_fontes(referencias: Array) -> String:
	var linhas := PackedStringArray()
	for referencia in referencias:
		linhas.append('[font_size=16][color=#9ac6ff][url="%s"]%s[/url][/color][/font_size]' % [referencia[1], referencia[0]])
	return "\n".join(linhas)


func _abrir_fonte(meta: Variant) -> void:
	if meta is String and String(meta).begins_with("https://"):
		OS.shell_open(String(meta))


func _iniciar_hover_fonte(_meta: Variant) -> void:
	sobre_link_creditos = true


func _encerrar_hover_fonte(_meta: Variant) -> void:
	sobre_link_creditos = false


func _sair_creditos_com_mouse() -> void:
	sobre_link_creditos = false


func _fontes_creditos() -> String:
	var blocos := PackedStringArray()
	blocos.append("[font_size=20][b]Dados sobre lixo eletrônico[/b][/font_size]\n" + _formatar_fontes(CENAS_EDUCATIVAS.FONTE_GLOBAL))
	for item in CENAS_EDUCATIVAS.ITENS.values():
		blocos.append("[font_size=20][b]" + item.titulo + "[/b][/font_size]\n" + _formatar_fontes(item.fonte))
	return "\n\n".join(blocos)

func _mostrar_creditos(qual: String) -> void:
	_trocar(qual)
	arte.visible = false
	hud.visible = false
	painel.visible = true
	menu.visible = false
	titulo.text = ""
	texto.text = ""
	dica.text = "Passe o mouse sobre um link para pausar · Clique para abrir · Espaço ou A para pular"
	sobre_link_creditos = false
	texto_creditos.visible = true
	texto_creditos.position.y = get_viewport().get_visible_rect().size.y
	texto_creditos.size.y = float(texto_creditos.get_content_height()) + 8.0
	if qual == "creditos_finais":
		sons.get_node("Musica").play()


# Sobe o texto dos créditos. Devolve true quando ele saiu todo da tela.
func _rolar_creditos(delta: float) -> bool:
	# A largura pode mudar ao alternar a tela cheia; acompanhe a altura real.
	texto_creditos.size.y = float(texto_creditos.get_content_height()) + 8.0
	if not sobre_link_creditos:
		texto_creditos.position.y -= VELOCIDADE_CREDITOS * delta
	return texto_creditos.position.y + texto_creditos.size.y < 0.0


# Fim da fase 1: o caminhão leva o gari para a fase 2.
func _ao_chegar(_corpo: Node3D) -> void:
	_concluir_fase1.call_deferred()


func _concluir_fase1() -> void:
	_trocar("entre_fases")
	get_tree().paused = true
	configuracoes.set_value("progresso", "fase2", true)
	configuracoes.save(ARQUIVO_CONFIGURACOES)
	sons.get_node("Vitoria").play()
	titulo.text = "Rua limpa!"
	texto.text = "%s\nO motor do micro-ondas virou sua pistola-dínamo, e o cobre dos fios, sua malha.\n\nPowerbank, pistola e malha ficam no caminhão, a caminho da cooperativa. Na rua da subestação, só a vassoura vai com você.

Aperte Espaço ou A para seguir" % _frase_powerbanks()
	menu.visible = false
	dica.text = ""
	painel.visible = true


func ir_para_fase2() -> void:
	gari.deixar_itens_no_caminhao()
	gari.levar_para(fase2.inicio.global_position)
	comecar()


func _ao_concluir_fase2() -> void:
	_vencer.call_deferred()


func _vencer() -> void:
	_trocar("fim")
	get_tree().paused = true
	sons.get_node("Musica").stop()
	sons.get_node("Vitoria").play()
	titulo.text = "Subestação religada!"
	texto.text = "A fonte de um computador velho religou a subestação.\nParafusadeira, impressora, HD, ventilador e fonte viraram guincho, impressora 3D, varredor, purificador e fonte de bancada.\n\nAperte Espaço ou A para ver os créditos"
	menu.visible = false
	dica.text = ""
	painel.visible = true


func _frase_powerbanks() -> String:
	if gari.powerbanks == 0:
		return "Você ainda não montou nenhum powerbank."
	return "Você montou %d powerbank(s) com células de notebook." % gari.powerbanks


# No menu inicial, o gari anda no lugar e os inimigos fazem o mesmo movimento
# que fazem na fase: o notebook balança, o micro-ondas pisca antes da onda e o
# fio dá a chicotada.
func _animar_arte(delta: float) -> void:
	tempo_arte += delta
	var gari_quadro := 1 + int(tempo_arte * 6.0) % 2
	var notebook_quadro := int(tempo_arte * 5.0) % 2
	var microondas_quadro := 1 if fmod(tempo_arte, 2.0) > 1.8 else 0
	var fio_quadro := 1 if fmod(tempo_arte + 0.7, 1.6) > 1.3 else 0
	arte.get_node("Gari").texture.region.position.x = gari_quadro * QUADRO_GARI
	arte.get_node("Notebook").texture.region.position.x = notebook_quadro * QUADRO_NOTEBOOK
	arte.get_node("Microondas").texture.region.position.x = microondas_quadro * QUADRO_MICROONDAS
	arte.get_node("Fio").texture.region.position.x = fio_quadro * QUADRO_FIO


# Uma linha por ação: quadrado da cor dela, nome, tecla e botão.
func _montar_legenda() -> void:
	var grade: GridContainer = tela_controles.get_node("Centro/Legenda")
	for linha: Array in LEGENDA:
		var cor := ColorRect.new()
		cor.color = Color(linha[0])
		cor.custom_minimum_size = Vector2(18, 18)
		cor.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		grade.add_child(cor)
		for coluna in 3:
			var rotulo := Label.new()
			rotulo.text = linha[coluna + 1]
			rotulo.add_theme_font_size_override("font_size", 22)
			if coluna == 0:
				rotulo.add_theme_color_override("font_color", Color(linha[0]))
			grade.add_child(rotulo)


# Liga os controles da tela de configurações e aplica o que estava salvo.
func _preparar_configuracoes() -> void:
	configuracoes.load(ARQUIVO_CONFIGURACOES)
	for linha: String in CANAIS:
		var barra: HSlider = lista.get_node(linha + "/Barra")
		barra.value_changed.connect(_ao_mudar_volume.bind(linha))
		barra.value = configuracoes.get_value("audio", CANAIS[linha], 100.0)
		_ao_mudar_volume(barra.value, linha)
	var caixa: Button = lista.get_node("TelaCheia/Caixa")
	caixa.toggled.connect(_ao_mudar_tela_cheia)
	caixa.button_pressed = configuracoes.get_value("tela", "cheia", false)
	lista.get_node("Voltar").pressed.connect(func() -> void: _abrir_menu(voltar_para))
	# A linha escolhida fica laranja, já que a barra não mostra foco sozinha.
	for linha in lista.get_children():
		var alvo: Control = linha if linha is Button else linha.get_child(1)
		alvo.focus_entered.connect(_marcar_linha.bind(linha, true))
		alvo.focus_exited.connect(_marcar_linha.bind(linha, false))


func _marcar_linha(linha: Control, marcada: bool) -> void:
	if linha is Button:
		return
	var cor := COR_SELECIONADA if marcada else Color.WHITE
	linha.get_node("Nome").add_theme_color_override("font_color", cor)


func _ao_mudar_volume(valor: float, linha: String) -> void:
	var canal: String = CANAIS[linha]
	var indice := AudioServer.get_bus_index(canal)
	AudioServer.set_bus_volume_db(indice, linear_to_db(valor / 100.0))
	AudioServer.set_bus_mute(indice, valor == 0.0)
	lista.get_node(linha + "/Valor").text = "%d%%" % valor
	configuracoes.set_value("audio", canal, valor)
	configuracoes.save(ARQUIVO_CONFIGURACOES)


func _ao_mudar_tela_cheia(ligada: bool) -> void:
	lista.get_node("TelaCheia/Caixa").text = "Ligada" if ligada else "Desligada"
	var modo := DisplayServer.WINDOW_MODE_FULLSCREEN if ligada else DisplayServer.WINDOW_MODE_WINDOWED
	if DisplayServer.window_get_mode() != modo:
		DisplayServer.window_set_mode(modo)
	configuracoes.set_value("tela", "cheia", ligada)
	configuracoes.save(ARQUIVO_CONFIGURACOES)

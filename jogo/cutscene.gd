extends CanvasLayer

const ITENS := {
	"powerbank": {
		"titulo": "Powerbank de células recicladas",
		"etapas": [
			["res://arte/notebook.png", 2, "Notebook"],
			["res://arte/celula.png", 1, "Célula 18650"],
			["res://arte/powerbank.png", 1, "Powerbank"],
		],
		"real": "algumas células de baterias de notebooks descartados podem ser reaproveitadas em powerbanks após avaliação e testes. Isso prolonga a vida útil dos materiais.",
		"fonte": [
			["Hartono et al. Performance Analysis of Power Bank Fitted with Recycled Laptop Batteries (2017)", "https://www.neliti.com/publications/196472/performance-analysis-of-power-bank-fitted-with-recycled-laptop-batteries"],
			["US EPA. Used Lithium-Ion Batteries", "https://www.epa.gov/recycle/used-lithium-ion-batteries"],
			["US EPA. Lithium-Ion Battery Recycling", "https://www.epa.gov/hw/lithium-ion-battery-recycling"],
		],
		"cuidado": "Baterias de lítio danificadas podem pegar fogo. Elas devem ir para o descarte correto.",
		"jogo": "No jogo: a pistola só guarda carga nos powerbanks. Cada um guarda 3 tiros.",
	},
	"pistola": {
		"titulo": "Dínamo de motor de micro-ondas",
		"etapas": [
			["res://arte/microondas.png", 2, "Micro-ondas"],
			["res://arte/motor.png", 1, "Motor do prato"],
			["res://arte/pistola.png", 1, "Pistola-dínamo"],
		],
		"real": "alguns motores elétricos podem funcionar como geradores quando recebem energia mecânica. O motor do prato inspira a pistola.",
		"fonte": [
			["OpenStax. University Physics, v. 2, 13.6 Electric Generators and Back Emf", "https://openstax.org/books/university-physics-volume-2/pages/13-6-electric-generators-and-back-emf"],
			["Electro Spares. Microwave Capacitor Safety for Home Repairs", "https://www.electro-spares.co.uk/Article/microwave-capacitor-safety"],
		],
		"cuidado": "Micro-ondas podem reter alta tensão desligados. Não abra, procure um profissional.",
		"jogo": "No jogo: 3 motores montam a pistola-dínamo, que gera carga aos poucos e atira faíscas. A carga só fica guardada nos powerbanks.",
	},
	"malha": {
		"titulo": "Malha de aterramento de cobre",
		"etapas": [
			["res://arte/fio.png", 2, "Fios usados"],
			["res://arte/cobre.png", 1, "Cobre"],
			["res://arte/malha.png", 1, "Malha de aterramento"],
		],
		"real": "o cobre dos cabos descartados pode ser recuperado e reciclado. Reciclar cobre poupa energia e recursos em relação à produção de metal novo.",
		"fonte": [
			["International Copper Association. Copper Recycling", "https://internationalcopper.org/resource/copper-recycling/"],
			["UNESP/eduCAPES. Cenário do cobre queimado no Brasil: evidências e impactos da queima a céu aberto de cabos para retirada de fios de cobre", "https://hdl.handle.net/11449/310706"],
		],
		"cuidado": "Queimar cabos polui o ar. Uma malha de cobre não torna seguro tocar ou pisar em superfícies eletrificadas.",
		"jogo": "No jogo: a malha deixa você atravessar o chão eletrificado e levar a corrente ao gerador. Ela se gasta, e cada cobre repõe um ponto.",
	},
	"guincho": {
		"titulo": "Guincho de parafusadeira",
		"etapas": [
			["res://arte/parafusadeira.png", 2, "Parafusadeira"],
			["res://arte/redutor.png", 1, "Motor com redução"],
			["res://arte/guincho.png", 1, "Guincho"],
		],
		"real": "há relatos de ferramentas elétricas a bateria adaptadas para acionar guinchos de veleiros. Esse exemplo inspira o aproveitamento do motor no jogo.",
		"fonte": [
			["Good Old Boat. Cordless winch power (2003)", "https://goodoldboat.com/cordless-winch-power/"],
		],
		"cuidado": "Parafusadeiras comuns ficam fracas com carga pesada e não aguentam chuva.",
		"jogo": "No jogo: perto de um gancho aceso, R ou RB lança o cabo, e o motor puxa você até lá.",
	},
	"impressora": {
		"titulo": "Impressora de plataformas",
		"etapas": [
			["res://arte/impressora.png", 2, "Impressora"],
			["res://arte/trilho.png", 1, "Trilho e motor"],
			["res://arte/impressora_3d.png", 1, "Impressora 3D"],
		],
		"real": "em 2013, no Togo, o projeto W.Afate demonstrou uma impressora 3D feita com peças recuperadas de resíduos eletrônicos.",
		"fonte": [
			["Global Voices. Made in Togo: A 3D Printer Built from Recycled E-Waste (2013)", "https://globalvoices.org/2013/12/18/made-in-togo-a-3d-printer-made-from-recycled-e-waste/"],
		],
		"cuidado": "Peças usadas exigem avaliação técnica.",
		"jogo": "No jogo: K ou B imprime uma plataforma. No ar, ela sai embaixo dos pés. Dura 2 segundos, e a próxima sai 4 segundos depois.",
	},
	"varredor": {
		"titulo": "Varredor magnético",
		"etapas": [
			["res://arte/hd.png", 2, "HD"],
			["res://arte/ima.png", 1, "Ímã de neodímio"],
			["res://arte/varredor.png", 1, "Varredor"],
		],
		"real": "discos rígidos podem conter ímãs de neodímio. Varredores magnéticos recolhem pregos e parafusos de ferro ou aço. Esses usos inspiram o item.",
		"fonte": [
			["Make. Salvage Neodymium Magnets from an Old Hard Drive", "https://makezine.com/article/science/energy/salvage-neodymium-magnets-old-hard-drive/"],
			["Industrial Magnetics. Clean Sweep", "https://www.magnetics.com/products/clean-sweep"],
			["Canadian Centre for Cyber Security. IT media sanitization (ITSP.40.006)", "https://www.cyber.gc.ca/en/guidance/it-media-sanitization-itsp40006"],
		],
		"cuidado": "Cuidado com ímãs fortes. Proteja os dados do HD com sanitização antes do reúso ou descarte.",
		"jogo": "No jogo: fica sempre ligado. Puxa materiais de longe e limpa os pregos do chão.",
	},
	"purificador": {
		"titulo": "Purificador de ar caseiro",
		"etapas": [
			["res://arte/ventilador.png", 2, "Ventilador"],
			["res://arte/ventoinha.png", 1, "Ventoinha"],
			["res://arte/purificador.png", 1, "Purificador"],
		],
		"real": "ventiladores e filtros podem reduzir partículas no ar. Em testes do NIOSH, unidades caseiras reduziram em até 73% a exposição a aerossóis respiratórios simulados.",
		"fonte": [
			["CDC/NIOSH. The Effectiveness of DIY Air Filtration Units (2023)", "https://www.cdc.gov/niosh/bulletin/2023/diy-filtration.html"],
			["US EPA. Guide to Air Cleaners in the Home", "https://www.epa.gov/indoor-air-quality-iaq/guide-air-cleaners-home"],
		],
		"cuidado": "Filtros de partículas não eliminam gases tóxicos. Não respire fumaça de cabos.",
		"jogo": "No jogo: fica sempre ligado. Abre uma bolha de ar limpo na fumaça, que deixa de tirar vida.",
	},
	"fonte": {
		"titulo": "Fonte de bancada",
		"etapas": [
			["res://arte/fonte.png", 2, "Fonte de PC"],
			["res://arte/placa.png", 1, "Placa da fonte"],
			["res://arte/fonte_bancada.png", 1, "Fonte de bancada"],
		],
		"real": "fontes ATX de computadores podem alimentar pequenos projetos eletrônicos com adaptadores apropriados, sob avaliação técnica.",
		"fonte": [
			["Mystic Engineering. Use a PC Power Supply as a Bench Supply with the ATX PS Adapter", "https://www.mysticengineering.com/atx.adapter/"],
			["Itechguides. Turning an ATX PSU Into a Variable Bench Supply Safely", "https://www.itechguides.com/turning-an-atx-psu-into-a-variable-bench-supply-safe-diy-design-and-wiring-guide/"],
		],
		"cuidado": "Fontes podem reter carga perigosa desligadas. Não abra, procure um profissional.",
		"jogo": "No jogo: encoste no gerador da subestação e aperte F ou Y para ligá-lo.",
	},
}

const FONTE_GLOBAL := [
	["ITU/UNITAR. The Global E-waste Monitor 2024", "https://www.itu.int/en/ITU-D/Environment/Pages/Publications/The-Global-E-Waste-Monitor-2024.aspx"],
]

const DURACAO_ENTRADA := 0.35
const ATRASO_ETAPA := 0.45
const LETRAS_POR_SEGUNDO := 55.0

var tween: Tween
var ja_mostrados := {}

@onready var fundo: ColorRect = $Fundo
@onready var titulo: Label = $Fundo/Titulo
@onready var etapas: Array = [$Fundo/Cadeia/Etapa1, $Fundo/Cadeia/Etapa2, $Fundo/Cadeia/Etapa3]
@onready var setas: Array = [$Fundo/Cadeia/Seta1, $Fundo/Cadeia/Seta2]
@onready var real: Label = $Fundo/Real
@onready var fonte: Label = $Fundo/Fonte
@onready var cuidado: Label = $Fundo/Cuidado
@onready var jogo: Label = $Fundo/Jogo
@onready var continuar: Label = $Fundo/Continuar
@onready var sons: Node = $"../Sons"


# A tela educativa mostra somente os títulos, sem BBCode nem links.
func _titulos_fontes(referencias: Array) -> String:
	var linhas := PackedStringArray()
	for referencia in referencias:
		linhas.append(String(referencia[0]))
	return "\n".join(linhas)


func _ready() -> void:
	visible = false


func mostrar(item: String) -> void:
	if ja_mostrados.has(item):
		return
	ja_mostrados[item] = true
	var dados: Dictionary = ITENS[item]
	get_tree().paused = true
	visible = true

	titulo.text = dados.titulo
	real.text = "Na vida real: " + dados.real
	fonte.text = "Saiba mais (links nos créditos):\n" + _titulos_fontes(dados.fonte)
	cuidado.text = dados.cuidado
	jogo.text = dados.jogo
	for i in etapas.size():
		var etapa: Control = etapas[i]
		var info: Array = dados.etapas[i]
		var textura: Texture2D = load(info[0])
		var quadro := AtlasTexture.new()
		quadro.atlas = textura
		quadro.region = Rect2(0, 0, textura.get_width() / info[1], textura.get_height())
		etapa.get_node("Imagem").texture = quadro
		etapa.get_node("Nome").text = info[2]

	fundo.modulate.a = 0.0
	titulo.position.y = -60.0
	real.visible_ratio = 0.0
	for no in etapas + setas + [fonte, cuidado, jogo, continuar]:
		no.modulate.a = 0.0
	for etapa in etapas:
		etapa.scale = Vector2(0.3, 0.3)
	await get_tree().process_frame
	for etapa in etapas:
		etapa.pivot_offset = etapa.size / 2.0

	tween = create_tween()
	tween.tween_property(fundo, "modulate:a", 1.0, DURACAO_ENTRADA)
	tween.tween_property(titulo, "position:y", 48.0, DURACAO_ENTRADA).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	for i in etapas.size():
		if i > 0:
			tween.tween_property(setas[i - 1], "modulate:a", 1.0, 0.15)
		tween.tween_callback(sons.get_node("Coleta").play)
		tween.tween_property(etapas[i], "modulate:a", 1.0, 0.12)
		tween.parallel().tween_property(etapas[i], "scale", Vector2.ONE, ATRASO_ETAPA).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(real, "visible_ratio", 1.0, real.text.length() / LETRAS_POR_SEGUNDO)
	tween.tween_property(fonte, "modulate:a", 1.0, 0.3)
	tween.tween_property(cuidado, "modulate:a", 1.0, 0.3)
	tween.tween_property(jogo, "modulate:a", 1.0, 0.3)
	tween.tween_callback(sons.get_node("Fabricar").play)
	tween.tween_property(continuar, "modulate:a", 1.0, 0.3)


func _process(_delta: float) -> void:
	if not visible:
		return
	if continuar.modulate.a > 0.99:
		continuar.self_modulate.a = 0.55 + 0.45 * sin(Time.get_ticks_msec() / 250.0)
	if not Input.is_action_just_pressed("pular"):
		return
	if tween and tween.is_running():
		tween.custom_step(999.0)
	else:
		fechar()


func fechar() -> void:
	if tween:
		tween.kill()
	visible = false
	get_tree().paused = false

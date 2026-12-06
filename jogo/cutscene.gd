extends CanvasLayer

const ITENS := {
	"powerbank": {
		"titulo": "Powerbank de células recicladas",
		"etapas": [
			["res://arte/notebook.png", 2, "Notebook"],
			["res://arte/celula.png", 1, "Célula 18650"],
			["res://arte/powerbank.png", 1, "Powerbank"],
		],
		"real": "quando a bateria de um notebook para, quase sempre só algumas células estragaram, e o circuito de proteção desliga o conjunto inteiro. Técnicos e cooperativas abrem a carcaça, testam cada célula 18650 e usam as boas em powerbanks e lanternas de LED.",
		"fonte": "Saiba mais em: Instructables, \"Re-using Lithium Ion Cells From Laptop Batteries\", e manual da GIZ",
		"cuidado": "Cuidado real: células de lítio inchadas ou danificadas podem esquentar e pegar fogo. Elas devem ir para o descarte correto.",
		"jogo": "No jogo: a pistola só guarda carga nos powerbanks. Cada um guarda 3 tiros.",
	},
	"pistola": {
		"titulo": "Dínamo de motor de micro-ondas",
		"etapas": [
			["res://arte/microondas.png", 2, "Micro-ondas"],
			["res://arte/motor.png", 1, "Motor do prato"],
			["res://arte/pistola.png", 1, "Pistola-dínamo"],
		],
		"real": "o pequeno motor que gira o prato do micro-ondas também funciona como gerador. Girando o eixo com uma manivela, ele produz eletricidade suficiente para carregar um celular ou acender uma lâmpada pequena.",
		"fonte": "Saiba mais em: Instructables, \"Microwave Motor Crank Charger\", e Silicon Chip, \"The good bits in microwave ovens\"",
		"cuidado": "Cuidado real: o capacitor do micro-ondas guarda alta tensão mesmo com o aparelho desligado. Só profissionais devem abrir a carcaça.",
		"jogo": "No jogo: o dínamo gera carga aos poucos, mas ela só fica guardada nos powerbanks.",
	},
	"malha": {
		"titulo": "Malha de aterramento de cobre",
		"etapas": [
			["res://arte/fio.png", 2, "Fios usados"],
			["res://arte/cobre.png", 1, "Cobre"],
			["res://arte/malha.png", 1, "Malha de aterramento"],
		],
		"real": "desencapar fios descartados para recuperar o cobre é uma das reciclagens mais comuns no Brasil. O cobre pode ser reciclado muitas vezes sem perder qualidade e evita a mineração, que é a etapa de maior impacto ambiental do metal.",
		"fonte": "Saiba mais em: UFMG, \"A reciclagem informal no Brasil\", e UNESP, estudo sobre a queima de cabos",
		"cuidado": "Cuidado real: queimar fios para tirar o plástico solta fumaça tóxica. O certo é desencapar o fio.",
		"jogo": "No jogo: a malha deixa você atravessar o chão eletrificado e levar a corrente ao gerador. Ela se gasta, e cada cobre repõe um ponto.",
	},
	"guincho": {
		"titulo": "Guincho de parafusadeira",
		"etapas": [
			["res://arte/parafusadeira.png", 2, "Parafusadeira"],
			["res://arte/redutor.png", 1, "Motor com redução"],
			["res://arte/guincho.png", 1, "Guincho"],
		],
		"real": "o motor de uma parafusadeira vem com uma caixa de redução, que troca velocidade por força. Com um adaptador no lugar da manivela, ela gira guinchos manuais e ajuda a puxar barcos, toras e cargas.",
		"fonte": "Saiba mais em: Good Old Boat, guincho de veleiro com parafusadeira, e fórum Tractor by Net",
		"cuidado": "Cuidado real: parafusadeiras comuns ficam fracas com carga pesada e não aguentam chuva.",
		"jogo": "No jogo: perto de um gancho aceso, R ou RB lança o cabo, e o motor puxa você até lá.",
	},
	"impressora": {
		"titulo": "Impressora de plataformas",
		"etapas": [
			["res://arte/impressora.png", 2, "Impressora"],
			["res://arte/trilho.png", 1, "Trilho e motor"],
			["res://arte/impressora_3d.png", 1, "Impressora 3D"],
		],
		"real": "em 2013, no Togo, Kodjo Afate Gnikou montou uma impressora 3D com trilhos e peças de impressoras, scanners e computadores do lixo eletrônico, por cerca de 100 dólares. O WoeLab, em Lomé, já fez mais de 20.",
		"fonte": "Saiba mais em: Global Voices, \"Made in Togo\", e 3DPrint.com, WoeLab",
		"cuidado": "Cuidado real: nem tudo vem do lixo. Os motores tiveram de ser comprados novos, e é difícil achar as mesmas peças para cada máquina.",
		"jogo": "No jogo: K ou B imprime uma plataforma. No ar, ela sai embaixo dos pés. Dura 2 segundos, e a próxima sai 4 segundos depois.",
	},
	"varredor": {
		"titulo": "Varredor magnético",
		"etapas": [
			["res://arte/hd.png", 2, "HD"],
			["res://arte/ima.png", 1, "Ímã de neodímio"],
			["res://arte/varredor.png", 1, "Varredor"],
		],
		"real": "varredores magnéticos tiram pregos e parafusos das ruas antes que furem pneus. Cada HD velho tem ímãs de neodímio muito fortes, e alguns deles numa barra já montam um varredor caseiro.",
		"fonte": "Saiba mais em: Instructables, \"Magnet Sweeper\", e The Drive, ímã que limpa as ruas de Atlanta",
		"cuidado": "Cuidado real: o ímã é quebradiço e belisca os dedos. Os dados do disco devem ser apagados antes.",
		"jogo": "No jogo: fica sempre ligado. Puxa materiais de longe e limpa os pregos do chão.",
	},
	"purificador": {
		"titulo": "Purificador de ar caseiro",
		"etapas": [
			["res://arte/ventilador.png", 2, "Ventilador"],
			["res://arte/ventoinha.png", 1, "Ventoinha"],
			["res://arte/purificador.png", 1, "Purificador"],
		],
		"real": "a caixa Corsi-Rosenthal junta um ventilador e 4 filtros de ar-condicionado num purificador barato. Em testes do NIOSH, numa sala de aula simulada, ela tirou até 73% das partículas do ar.",
		"fonte": "Saiba mais em: CDC/NIOSH, purificadores caseiros, e Universidade Brown, estudo das caixas",
		"cuidado": "Cuidado real: frestas na montagem tiram a eficiência, e ela não substitui para sempre um purificador comprado.",
		"jogo": "No jogo: fica sempre ligado. Abre uma bolha de ar limpo na fumaça, que não tira mais vida.",
	},
	"fonte": {
		"titulo": "Fonte de bancada",
		"etapas": [
			["res://arte/fonte.png", 2, "Fonte de PC"],
			["res://arte/placa.png", 1, "Placa da fonte"],
			["res://arte/fonte_bancada.png", 1, "Fonte de bancada"],
		],
		"real": "a fonte de um computador velho entrega 3,3, 5 e 12 volts com bastante corrente. Com bornes na saída, ela vira uma fonte de bancada para testar e alimentar projetos de eletrônica.",
		"fonte": "Saiba mais em: Make, \"Turn an ATX power supply into a lab PSU\", e MakeUseOf",
		"cuidado": "Cuidado real: os capacitores podem guardar carga mesmo com a fonte desligada, e a fonte modificada não volta para o computador.",
		"jogo": "No jogo: encoste no gerador da subestação e aperte F ou Y para ligá-lo.",
	},
}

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
	fonte.text = dados.fonte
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


func _process(delta: float) -> void:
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

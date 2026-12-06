extends SceneTree
## Gera as artes da fase 2: os 5 inimigos, os materiais, os itens e os
## elementos de fase (gancho, pregos, fumaça, papel e plataforma impressa).
## Rode com: godot --headless --path . --script ferramentas/gerar_fase2.gd
## Depois, rode a Godot com --import para ela importar os PNG novos.

const ARTE := "res://arte/"

const OLHO := "#10202e"
const METAL := "#c9ccd2"
const METAL_ESCURO := "#7a7f8a"
const PRETO := "#2a2d33"


func _init() -> void:
	_parafusadeira()
	_impressora()
	_hd()
	_ventilador()
	_fonte()
	_materiais()
	_itens()
	_elementos()
	print("artes da fase 2 geradas")
	quit()


func _nova(w: int, h: int) -> Image:
	return Image.create_empty(w, h, false, Image.FORMAT_RGBA8)


func _r(i: Image, x: int, y: int, w: int, h: int, cor: String) -> void:
	i.fill_rect(Rect2i(x, y, w, h), Color(cor))


func _p(i: Image, x: int, y: int, cor: String) -> void:
	if x >= 0 and y >= 0 and x < i.get_width() and y < i.get_height():
		i.set_pixel(x, y, Color(cor))


func _circulo(i: Image, cx: int, cy: int, raio: int, cor: String) -> void:
	for y in range(cy - raio, cy + raio + 1):
		for x in range(cx - raio, cx + raio + 1):
			if (x - cx) * (x - cx) + (y - cy) * (y - cy) <= raio * raio + raio:
				_p(i, x, y, cor)


# Olhos bravos, iguais em todos os inimigos: sobrancelha inclinada e pupila.
func _olhos(i: Image, x: int, y: int, distancia: int) -> void:
	for lado in [0, distancia]:
		_r(i, x + lado, y + 1, 3, 2, OLHO)
	_r(i, x, y, 2, 1, OLHO)
	_r(i, x + distancia + 1, y, 2, 1, OLHO)


func _salvar(i: Image, nome: String) -> void:
	i.save_png(ProjectSettings.globalize_path(ARTE + nome + ".png"))


# Parafusadeira: corpo amarelo deitado, cabo preto, bateria embaixo e broca.
# Quadro 2: broca girando, com riscos de movimento.
func _parafusadeira() -> void:
	var i := _nova(56, 22)
	for q in 2:
		var x := q * 28
		_r(i, x + 3, 2, 16, 8, "#e8b923")
		_r(i, x + 3, 2, 16, 1, "#f6d867")
		_r(i, x + 1, 3, 2, 6, PRETO)
		_r(i, x + 19, 4, 3, 4, PRETO)
		_r(i, x + 22, 5, 5, 2, METAL)
		_r(i, x + 8, 10, 6, 7, PRETO)
		_r(i, x + 6, 17, 10, 5, "#e8b923")
		_r(i, x + 6, 17, 10, 1, "#f6d867")
		_r(i, x + 12, 19, 3, 1, "#3fe07f")
		_olhos(i, x + 7, 4, 5)
		if q == 1:
			_r(i, x + 22, 4, 1, 1, "#ffffff")
			_r(i, x + 24, 7, 1, 1, "#ffffff")
			_r(i, x + 26, 4, 1, 1, "#ffffff")
			_r(i, x + 22, 5, 5, 2, "#ffffff")
	_salvar(i, "parafusadeira")


# Impressora: caixa cinza com bandeja de papel atrás e saída na frente.
# Quadro 2: a folha saindo.
func _impressora() -> void:
	var i := _nova(60, 22)
	for q in 2:
		var x := q * 30
		_r(i, x + 7, 0, 16, 5, "#f4f4ee")
		_r(i, x + 2, 5, 26, 14, "#d0d2d6")
		_r(i, x + 2, 5, 26, 1, "#eceef0")
		_r(i, x + 2, 18, 26, 1, METAL_ESCURO)
		_r(i, x + 4, 7, 14, 7, "#3a3d45")
		_olhos(i, x + 6, 9, 6)
		_r(i, x + 21, 8, 5, 2, "#2fd070")
		_r(i, x + 21, 11, 2, 2, "#e04030")
		_r(i, x + 5, 15, 20, 2, PRETO)
		_r(i, x + 3, 19, 4, 3, PRETO)
		_r(i, x + 23, 19, 4, 3, PRETO)
		if q == 1:
			_r(i, x + 7, 14, 16, 4, "#ffffff")
			_r(i, x + 9, 15, 10, 1, "#9aa0aa")
	_salvar(i, "impressora")


# HD: caixa prateada com o disco à mostra e o braço de leitura.
# Quadro 2: o ímã liga, com brilho vermelho em volta do braço.
func _hd() -> void:
	var i := _nova(56, 22)
	for q in 2:
		var x := q * 28
		_r(i, x + 1, 2, 26, 19, METAL_ESCURO)
		_r(i, x + 2, 3, 24, 17, METAL)
		_circulo(i, x + 11, 11, 7, "#e6e8ec")
		_circulo(i, x + 11, 11, 2, METAL_ESCURO)
		_r(i, x + 7, 7, 2, 2, "#ffffff")
		_r(i, x + 18, 13, 6, 5, PRETO)
		_r(i, x + 14, 10, 7, 2, PRETO)
		_olhos(i, x + 7, 9, 6)
		_r(i, x + 3, 18, 22, 1, "#2a9d6a")
		if q == 1:
			_r(i, x + 17, 12, 8, 1, "#ff5a4a")
			_r(i, x + 17, 18, 8, 1, "#ff5a4a")
			_r(i, x + 7, 7, 2, 2, METAL)
			_r(i, x + 13, 14, 2, 2, "#ffffff")
	_salvar(i, "hd")


# Ventilador de pé: grade redonda, pás, haste e base. Quadro 2: pás giradas.
func _ventilador() -> void:
	var i := _nova(52, 30)
	for q in 2:
		var x := q * 26
		_circulo(i, x + 13, 10, 10, "#5a7fa8")
		_circulo(i, x + 13, 10, 9, "#dfe8f2")
		var pas := [[0, -6], [5, 3], [-5, 3]] if q == 0 else [[0, 6], [5, -3], [-5, -3]]
		for pa in pas:
			_circulo(i, x + 13 + pa[0], 10 + pa[1], 3, "#3f9ad8")
		_circulo(i, x + 13, 10, 2, "#2a2d33")
		_r(i, x + 9, 6, 2, 2, OLHO)
		_r(i, x + 15, 6, 2, 2, OLHO)
		_r(i, x + 12, 20, 3, 7, METAL_ESCURO)
		_r(i, x + 6, 27, 15, 3, "#5a7fa8")
	_salvar(i, "ventilador")


# Fonte de computador: caixa cinza com a grade da ventoinha e cabos pendurados.
# Quadro 2: carregando a descarga, com contorno azul.
func _fonte() -> void:
	var i := _nova(56, 22)
	for q in 2:
		var x := q * 28
		if q == 1:
			_r(i, x + 0, 0, 28, 19, "#7fd4ff")
		_r(i, x + 1, 1, 26, 17, "#5a5d66")
		_r(i, x + 2, 2, 24, 15, "#8a8e98")
		_circulo(i, x + 9, 9, 6, "#3a3d45")
		for k in [-4, -2, 0, 2, 4]:
			_r(i, x + 4, 9 + k, 11, 1, METAL_ESCURO)
		_r(i, x + 17, 4, 7, 5, PRETO)
		_r(i, x + 18, 5, 5, 3, "#f2e230")
		_olhos(i, x + 4, 7, 7)
		_r(i, x + 18, 11, 6, 4, "#3a3d45")
		_r(i, x + 19, 12, 1, 2, "#e8484a")
		_r(i, x + 22, 12, 1, 2, "#f2e230")
		for c in [[5, "#e8484a"], [9, "#f2e230"], [13, "#2a2d33"], [21, "#e8484a"]]:
			_r(i, x + c[0], 18, 1, 3, c[1])
			_r(i, x + c[0] - 1, 21, 3, 1, c[1])
	_salvar(i, "fonte")


func _materiais() -> void:
	# Motor com caixa de redução, da parafusadeira.
	var redutor := _nova(14, 10)
	_r(redutor, 1, 2, 7, 6, "#b86a2c")
	_r(redutor, 1, 3, 7, 1, "#e08a40")
	_r(redutor, 8, 1, 4, 8, METAL_ESCURO)
	_r(redutor, 9, 2, 2, 6, METAL)
	_r(redutor, 12, 4, 2, 2, METAL)
	_salvar(redutor, "redutor")

	# Trilho com motor de passo, da impressora.
	var trilho := _nova(14, 10)
	_r(trilho, 0, 6, 14, 2, METAL)
	_r(trilho, 0, 6, 14, 1, "#ffffff")
	_r(trilho, 1, 1, 5, 5, PRETO)
	_r(trilho, 2, 2, 3, 3, "#4a4d55")
	_r(trilho, 8, 4, 4, 2, "#e8b923")
	_salvar(trilho, "trilho")

	# Ímã de neodímio em meia-lua, do HD.
	var ima := _nova(14, 10)
	for x in 14:
		var altura := 3 + int(absf(x - 6.5) * 0.6)
		_r(ima, x, 9 - altura, 1, 2, METAL)
		_r(ima, x, 9 - altura, 1, 1, "#ffffff")
	_r(ima, 0, 2, 2, 3, "#e04030")
	_r(ima, 12, 2, 2, 3, "#3f6fd8")
	_salvar(ima, "ima")

	# Ventoinha: pás e motor do ventilador.
	var ventoinha := _nova(14, 12)
	_circulo(ventoinha, 7, 6, 5, "#dfe8f2")
	for pa in [[0, -3], [3, 2], [-3, 2]]:
		_circulo(ventoinha, 7 + pa[0], 6 + pa[1], 2, "#3f9ad8")
	_circulo(ventoinha, 7, 6, 1, PRETO)
	_salvar(ventoinha, "ventoinha")

	# Placa verde da fonte, com capacitores.
	var placa := _nova(14, 10)
	_r(placa, 0, 4, 14, 5, "#1f7a4a")
	_r(placa, 0, 4, 14, 1, "#3fb27a")
	_r(placa, 2, 0, 3, 4, "#3a5fbf")
	_r(placa, 2, 0, 3, 1, "#8aa8ff")
	_r(placa, 7, 1, 2, 3, "#3a5fbf")
	_r(placa, 10, 2, 3, 2, "#f2e230")
	for x in [1, 4, 7, 10]:
		_r(placa, x, 6, 2, 1, "#d9a441")
	_salvar(placa, "placa")


func _itens() -> void:
	# Guincho: parafusadeira com um carretel de cabo na ponta.
	var guincho := _nova(18, 14)
	_r(guincho, 0, 2, 9, 5, "#e8b923")
	_r(guincho, 0, 2, 9, 1, "#f6d867")
	_r(guincho, 3, 7, 4, 5, PRETO)
	_r(guincho, 2, 11, 7, 3, "#e8b923")
	_circulo(guincho, 13, 4, 4, METAL_ESCURO)
	_circulo(guincho, 13, 4, 2, "#b86a2c")
	_r(guincho, 16, 4, 1, 10, "#d8dde6")
	_r(guincho, 15, 12, 3, 2, METAL)
	_salvar(guincho, "guincho")

	# Carretel que fica preso na cintura do gari.
	var carretel := _nova(9, 9)
	_circulo(carretel, 4, 4, 4, METAL_ESCURO)
	_circulo(carretel, 4, 4, 2, "#b86a2c")
	_r(carretel, 4, 4, 1, 1, PRETO)
	_salvar(carretel, "carretel")

	# Impressora de plataformas: estrutura com trilho, bico e filamento.
	var impressora := _nova(18, 16)
	_r(impressora, 0, 0, 2, 16, METAL_ESCURO)
	_r(impressora, 16, 0, 2, 16, METAL_ESCURO)
	_r(impressora, 0, 0, 18, 2, METAL_ESCURO)
	_r(impressora, 2, 5, 14, 1, METAL)
	_r(impressora, 7, 4, 4, 4, PRETO)
	_r(impressora, 8, 8, 2, 2, "#e8b923")
	_r(impressora, 3, 12, 12, 2, "#f070b0")
	_r(impressora, 4, 10, 10, 2, "#3fb8f0")
	_r(impressora, 0, 14, 18, 2, "#5a5d66")
	_salvar(impressora, "impressora_3d")

	# Varredor magnético: barra de ímãs prateados num cabo.
	var varredor := _nova(18, 14)
	_r(varredor, 8, 0, 2, 9, "#b9894f")
	_r(varredor, 1, 9, 16, 4, METAL_ESCURO)
	for x in [2, 6, 10, 14]:
		_r(varredor, x, 9, 2, 3, METAL)
		_r(varredor, x, 9, 2, 1, "#ffffff")
	_r(varredor, 3, 13, 1, 1, PRETO)
	_r(varredor, 12, 13, 1, 1, PRETO)
	_salvar(varredor, "varredor")

	# A vassoura do gari com a barra de ímãs no lugar das cerdas.
	var vassoura := _nova(30, 9)
	_r(vassoura, 0, 3, 20, 2, "#b9894f")
	_r(vassoura, 18, 1, 3, 6, "#7a4e22")
	_r(vassoura, 21, 0, 8, 9, METAL_ESCURO)
	for y in [1, 4, 7]:
		_r(vassoura, 22, y, 6, 1, "#ffffff")
	_r(vassoura, 29, 2, 1, 2, "#e04030")
	_r(vassoura, 29, 5, 1, 2, "#3f6fd8")
	_salvar(vassoura, "vassoura_ima")

	# Purificador: ventilador quadrado com filtros em volta, formando um cubo.
	var purificador := _nova(16, 16)
	_r(purificador, 0, 0, 16, 16, "#c8a46a")
	_r(purificador, 1, 1, 14, 14, "#f0ead8")
	for k in range(2, 14, 2):
		_r(purificador, 2, k, 12, 1, "#d8cfb4")
	_circulo(purificador, 8, 8, 5, "#3a3d45")
	for pa in [[0, -3], [3, 2], [-3, 2]]:
		_circulo(purificador, 8 + pa[0], 8 + pa[1], 1, "#3f9ad8")
	_salvar(purificador, "purificador")

	# Fonte de bancada: caixa cinza, mostrador e bornes vermelho e preto.
	var bancada := _nova(18, 12)
	_r(bancada, 0, 0, 18, 12, "#5a5d66")
	_r(bancada, 1, 1, 16, 10, "#8a8e98")
	_r(bancada, 2, 2, 9, 4, PRETO)
	_r(bancada, 3, 3, 2, 2, "#3fe07f")
	_r(bancada, 6, 3, 1, 2, "#3fe07f")
	_r(bancada, 8, 3, 2, 2, "#3fe07f")
	_circulo(bancada, 14, 4, 1, "#e8484a")
	_circulo(bancada, 14, 8, 1, PRETO)
	_r(bancada, 3, 8, 7, 1, METAL_ESCURO)
	_salvar(bancada, "fonte_bancada")


func _elementos() -> void:
	# Folha de papel da impressora.
	var papel := _nova(10, 8)
	_r(papel, 0, 0, 10, 8, "#ffffff")
	_r(papel, 0, 7, 10, 1, "#b0b4bc")
	for y in [2, 4]:
		_r(papel, 2, y, 6, 1, "#7a7f8a")
	_salvar(papel, "papel")

	# Risco de vento do ventilador.
	var vento := _nova(14, 3)
	_r(vento, 0, 1, 14, 1, "#ffffff")
	_r(vento, 3, 0, 6, 1, "#dfe8f2")
	_salvar(vento, "vento")

	# Anel da descarga da fonte, com faíscas.
	var descarga := _nova(40, 40)
	for n in 48:
		var angulo := n * TAU / 48.0
		var raio := 17.0 + (2.0 if n % 2 == 0 else -1.0)
		var px := 20 + int(cos(angulo) * raio)
		var py := 20 + int(sin(angulo) * raio)
		_r(descarga, px, py, 2, 2, "#7fd4ff")
		if n % 4 == 0:
			_p(descarga, px, py, "#ffffff")
	_salvar(descarga, "descarga")

	# Plataforma impressa: camadas de filamento colorido.
	var plataforma := _nova(40, 8)
	var cores := ["#f070b0", "#3fb8f0", "#f0d040", "#3ecf6a"]
	for camada in 4:
		_r(plataforma, 0, camada * 2, 40, 2, cores[camada])
		for x in range(camada % 2, 40, 3):
			_p(plataforma, x, camada * 2, "#ffffff")
	_salvar(plataforma, "plataforma_impressa")

	# Gancho preso num suporte, onde o cabo do guincho se prende.
	var gancho := _nova(14, 16)
	_r(gancho, 0, 0, 14, 3, METAL_ESCURO)
	_r(gancho, 0, 0, 14, 1, METAL)
	_r(gancho, 6, 3, 2, 6, METAL)
	_circulo(gancho, 7, 11, 4, "#f0d040")
	_circulo(gancho, 7, 11, 2, Color(0, 0, 0, 0).to_html())
	_r(gancho, 7, 7, 4, 4, Color(0, 0, 0, 0).to_html())
	_salvar(gancho, "gancho")

	# Pregos e parafusos espalhados, de pé e deitados: um ladrilho de 1 unidade.
	var pregos := _nova(19, 8)
	for p in [[1, 5, 0], [4, 1, 1], [8, 6, 0], [11, 2, 1], [14, 5, 0], [17, 1, 1]]:
		var x: int = p[0]
		var y: int = p[1]
		if p[2] == 0:
			_r(pregos, x, y, 4, 1, METAL)
			_r(pregos, x, y - 1, 1, 3, "#ffffff")
		else:
			_r(pregos, x - 1, y, 3, 1, "#ffffff")
			_r(pregos, x, y + 1, 1, 4, METAL)
			_p(pregos, x, y + 5, METAL_ESCURO)
	_salvar(pregos, "pregos")

	# Nuvem de fumaça de cabo queimado, com borda suave.
	var fumaca := _nova(24, 24)
	for y in 24:
		for x in 24:
			var d := Vector2(x - 11.5, y - 11.5).length() / 12.0
			if d < 1.0:
				var cinza := 0.18 + 0.08 * sin(x * 0.9 + y * 0.6)
				fumaca.set_pixel(x, y, Color(cinza, cinza, cinza + 0.02, (1.0 - d * d) * 0.85))
	_salvar(fumaca, "fumaca")

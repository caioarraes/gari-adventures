extends SceneTree
## Gera as artes da tela de controles: um teclado e um controle genérico no
## padrão de botões do Xbox. Cada tecla ou botão usado tem a cor da sua ação,
## a mesma da legenda em jogo/tela.gd.
## Rode com: godot --headless --path . --script ferramentas/gerar_controles.gd

const ARTE := "res://arte/"

const ANDAR := "#d8dde6"
const PULAR := "#3ecf6a"
const VASSOURADA := "#f08c28"
const ATIRAR := "#e8484a"
const POWERBANK := "#b070e8"
const PISTOLA := "#f0d040"
const MALHA := "#3fb8f0"
const PAUSAR := "#f070b0"

const LETRA := "#15181e"
const TECLA_LIVRE := "#5c6370"

# Letras de 3 x 5 pixels, só as que aparecem nas artes.
const FONTE := {
	"A": [".#.", "#.#", "###", "#.#", "#.#"],
	"B": ["##.", "#.#", "##.", "#.#", "##."],
	"C": [".##", "#..", "#..", "#..", ".##"],
	"D": ["##.", "#.#", "#.#", "#.#", "##."],
	"E": ["###", "#..", "##.", "#..", "###"],
	"F": ["###", "#..", "##.", "#..", "#.."],
	"J": ["..#", "..#", "..#", "#.#", ".#."],
	"K": ["#.#", "#.#", "##.", "#.#", "#.#"],
	"L": ["#..", "#..", "#..", "#..", "###"],
	"Q": [".#.", "#.#", "#.#", "##.", ".##"],
	"R": ["##.", "#.#", "##.", "#.#", "#.#"],
	"S": [".##", "#..", ".#.", "..#", "##."],
	"W": ["#.#", "#.#", "#.#", "###", "#.#"],
	"X": ["#.#", "#.#", ".#.", "#.#", "#.#"],
	"Y": ["#.#", "#.#", ".#.", ".#.", ".#."],
}


func _init() -> void:
	_teclado()
	_controle()
	print("artes de controles geradas")
	quit()


func _r(i: Image, x: int, y: int, w: int, h: int, cor: String) -> void:
	i.fill_rect(Rect2i(x, y, w, h), Color(cor))


func _texto(i: Image, x: int, y: int, texto: String, cor: String) -> void:
	for n in texto.length():
		var linhas: Array = FONTE[texto[n]]
		for ly in 5:
			for lx in 3:
				if linhas[ly][lx] == "#":
					i.set_pixel(x + n * 4 + lx, y + ly, Color(cor))


func _circulo(i: Image, cx: int, cy: int, raio: int, cor: String) -> void:
	for y in range(cy - raio, cy + raio + 1):
		for x in range(cx - raio, cx + raio + 1):
			if (x - cx) * (x - cx) + (y - cy) * (y - cy) <= raio * raio + raio:
				i.set_pixel(x, y, Color(cor))


# Tecla com face, sombra embaixo e a letra centralizada.
func _tecla(i: Image, x: int, y: int, largura: int, cor: String, letra := "") -> void:
	_r(i, x, y, largura, 9, Color(cor).darkened(0.45).to_html(false))
	_r(i, x, y, largura, 8, cor)
	if letra != "":
		var w := letra.length() * 4 - 1
		_texto(i, x + (largura - w) / 2, y + 1, letra, LETRA)


func _seta(i: Image, x: int, y: int, direcao: String, cor: String) -> void:
	_tecla(i, x, y, 9, cor)
	var c := Color(LETRA)
	for n in 3:
		match direcao:
			"cima":
				for k in range(-n, n + 1):
					i.set_pixel(x + 4 + k, y + 2 + n, c)
			"baixo":
				for k in range(-n, n + 1):
					i.set_pixel(x + 4 + k, y + 5 - n, c)
			"esquerda":
				for k in range(-n, n + 1):
					i.set_pixel(x + 2 + n, y + 4 + k - 1, c)
			"direita":
				for k in range(-n, n + 1):
					i.set_pixel(x + 6 - n, y + 4 + k - 1, c)


func _teclado() -> void:
	var i := Image.create_empty(140, 58, false, Image.FORMAT_RGBA8)
	_r(i, 0, 0, 140, 58, "#20232a")
	_r(i, 1, 1, 138, 56, "#383d47")

	var cores := {
		"A": ANDAR, "D": ANDAR, "W": PULAR, "J": VASSOURADA, "X": VASSOURADA,
		"K": ATIRAR, "C": ATIRAR, "Q": POWERBANK, "R": PISTOLA, "F": MALHA,
	}
	_tecla(i, 3, 3, 13, PAUSAR, "ESC")
	var linhas := ["QWERTYUIOP", "ASDFGHJKL", "ZXCVBNM"]
	var recuos := [3, 6, 11]
	for l in linhas.size():
		for n in linhas[l].length():
			var letra: String = linhas[l][n]
			var x: int = recuos[l] + n * 10
			var y: int = 14 + l * 11
			if cores.has(letra):
				_tecla(i, x, y, 9, cores[letra], letra)
			else:
				_tecla(i, x, y, 9, TECLA_LIVRE)
	_tecla(i, 31, 47, 49, PULAR)

	_seta(i, 118, 36, "cima", PULAR)
	_seta(i, 108, 47, "esquerda", ANDAR)
	_seta(i, 118, 47, "baixo", TECLA_LIVRE)
	_seta(i, 128, 47, "direita", ANDAR)
	i.save_png(ProjectSettings.globalize_path(ARTE + "teclado.png"))


func _controle() -> void:
	var i := Image.create_empty(72, 50, false, Image.FORMAT_RGBA8)
	var corpo := "#454b57"
	var borda := "#20232a"

	# Gatilhos de ombro, atrás do corpo.
	_r(i, 9, 6, 17, 7, Color(POWERBANK).darkened(0.45).to_html(false))
	_r(i, 9, 5, 17, 6, POWERBANK)
	_texto(i, 14, 6, "LB", LETRA)
	_r(i, 46, 6, 17, 7, Color(PISTOLA).darkened(0.45).to_html(false))
	_r(i, 46, 5, 17, 6, PISTOLA)
	_texto(i, 51, 6, "RB", LETRA)

	# Corpo com alças: a borda é o mesmo desenho um pixel maior.
	for camada in [[borda, 1], [corpo, 0]]:
		var cor: String = camada[0]
		var a: int = camada[1]
		_circulo(i, 20, 23, 11 + a, cor)
		_circulo(i, 52, 23, 11 + a, cor)
		_r(i, 20, 12 - a, 32, 22 + a * 2, cor)
		_circulo(i, 15, 36, 9 + a, cor)
		_circulo(i, 57, 36, 9 + a, cor)

	# Analógico esquerdo e direcional: andar.
	_circulo(i, 18, 21, 5, borda)
	_circulo(i, 18, 21, 3, ANDAR)
	_r(i, 25, 31, 3, 9, ANDAR)
	_r(i, 22, 34, 9, 3, ANDAR)
	_r(i, 26, 35, 1, 1, borda)

	# Analógico direito, sem uso no jogo.
	_circulo(i, 45, 35, 5, borda)
	_circulo(i, 45, 35, 3, TECLA_LIVRE)

	# Botões de face, cada um com a cor da sua ação.
	var botoes := [["Y", 54, 14, MALHA], ["X", 47, 21, VASSOURADA], ["B", 61, 21, ATIRAR], ["A", 54, 28, PULAR]]
	for b in botoes:
		_circulo(i, b[1], b[2], 4, borda)
		_circulo(i, b[1], b[2], 3, b[3])
		_texto(i, b[1] - 1, b[2] - 2, b[0], LETRA)

	# Botão de menu (Start) e o de visão, sem uso.
	_r(i, 31, 20, 4, 3, TECLA_LIVRE)
	_r(i, 38, 20, 4, 3, PAUSAR)
	i.save_png(ProjectSettings.globalize_path(ARTE + "controle.png"))

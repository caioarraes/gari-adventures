extends CharacterBody3D

const VELOCIDADE := 7.0
const ACELERACAO := 60.0
const FREIO := 80.0
const CONTROLE_NO_AR := 0.7
const FORCA_PULO := 12.0
const GRAVIDADE := 32.0
const GRAVIDADE_QUEDA := 48.0
const QUEDA_MAXIMA := 20.0
const CORTE_PULO := 0.45
const TEMPO_APOS_BORDA := 0.1
const TEMPO_PULO_ANTECIPADO := 0.12
const ALTURA_DE_RETORNO := -12.0

const ALCANCE_GOLPE := 0.95
const RECARGA_GOLPE := 0.3
const DURACAO_GOLPE := 0.12
const EMPURRAO := Vector2(9.0, 5.0)
const DURACAO_EMPURRAO := 0.25
const DURACAO_PROTECAO := 1.0
const VIDA_MAXIMA := 3

const MOTORES_PARA_PISTOLA := 3
const CELULAS_POR_POWERBANK := 3
const MAXIMO_POWERBANKS := 3
# A pistola só guarda carga nos powerbanks: sem nenhum, ela não atira.
const ENERGIA_INICIAL := 0
const ENERGIA_POR_POWERBANK := 3
const ENERGIA_MAXIMA_TOTAL := 9
const COBRE_PARA_MALHA := 3
# A malha se gasta. Cada ponto aguenta TEMPO_POR_PONTO de pé no chão
# eletrificado, e cada chicotada de fio tira um ponto. Cada cobre repõe um.
const ATERRAMENTO_MAXIMO := 3
const TEMPO_POR_PONTO := 1.5
const CHOQUE := Vector2(-9.0, 6.0)
const DURACAO_CHOQUE := 0.3
const DURACAO_CARGA := 4.0

const FAISCA := preload("res://jogo/faisca_gari.tscn")
const VELOCIDADE_FAISCA := 14.0
const RECARGA_TIRO := 0.35
const ALTURA_TIRO := 0.85
const TEMPO_DINAMO := 1.2

# Fase 2: cada item novo precisa de 3 materiais iguais. Depois do item montado,
# o material recolhido não tem efeito.
const PECAS_PARA_ITEM := 3
const PLATAFORMA := preload("res://jogo/plataforma_impressa.tscn")
# A plataforma dura 2 s. A próxima só sai 4 s depois da anterior, então nunca há duas.
const RECARGA_IMPRESSAO := 4.0
const ALCANCE_GANCHO := 7.5
const VELOCIDADE_CABO := 16.0
const TEMPO_MAXIMO_CABO := 1.2
# O gari fica pendurado esta distância abaixo do gancho e é lançado para a frente.
const ALTURA_PENDURADO := 1.7
const LANCAMENTO := Vector2(8.0, 8.0)
const DURACAO_LANCAMENTO := 0.45
const VASSOURA_IMA := preload("res://arte/vassoura_ima.png")

const QUADRO_PARADO := 0
const QUADRO_ANDANDO := 1
const QUADRO_SUBINDO := 3
const QUADRO_CAINDO := 4
const QUADRO_GOLPE := 5
const QUADROS_POR_LINHA := 6

var tempo_borda := 0.0
var tempo_pulo := 0.0
var tempo_golpe := 0.0
var tempo_tiro := 0.0
var tempo_dinamo := TEMPO_DINAMO
var tempo_empurrao := 0.0
var tempo_protecao := 0.0
# Lado para onde o último choque do chão jogou o gari, e por quanto tempo ele vale.
var lado_choque := 0.0
var tempo_lado_choque := 0.0
var tempo_passos := 0.0
var olhando := 1.0

var vida := VIDA_MAXIMA
var precisa_voltar := false

var celulas := 0
var powerbanks := 0
var motores := 0
var tem_arma := false
var energia := 0
var energia_maxima := ENERGIA_INICIAL
var cobre := 0
var tem_malha := false
var aterramento := 0
var desgaste := 0.0
var tempo_aterrado := 0.0
var carga_eletrica := 0.0

var fase := 1
var pecas := {"redutor": 0, "trilho": 0, "ima": 0, "ventoinha": 0, "placa": 0}
var tem_guincho := false
var tem_impressora := false
var tem_varredor := false
var tem_purificador := false
var tem_fonte := false
# Puxão do HD ou vento do ventilador neste quadro. Somado à velocidade de andar.
var puxao := 0.0
var gancho_mirado: Node3D = null
var gancho_preso: Node3D = null
var tempo_cabo := 0.0
var tempo_impressao := 0.0
# Gerador ligado pela fonte de bancada: o cabo fica desenhado até ele.
var fonte_ligada_em: Node3D = null
# Marcado pelo gerador da fase 2 a cada quadro em que o gari está encostado nele.
var perto_do_gerador := false

@onready var ponto_retorno := global_position
@onready var sprite: Sprite3D = $Sprite
@onready var arma: Sprite3D = $Faiscador
@onready var golpe: Area3D = $Golpe
@onready var vassoura: Sprite3D = $Golpe/Vassoura
@onready var powerbank: Sprite3D = $Powerbank
@onready var faiscas_aterramento: GPUParticles3D = $Aterramento
@onready var sons: Node = $"../Sons"
@onready var cutscene: CanvasLayer = $"../Cutscene"
@onready var carretel: Sprite3D = $Carretel
@onready var cubo: Sprite3D = $Cubo
@onready var cabo: MeshInstance3D = $Cabo


func _physics_process(delta: float) -> void:
	var no_chao := is_on_floor()
	tempo_borda = TEMPO_APOS_BORDA if no_chao else maxf(tempo_borda - delta, 0.0)
	if Input.is_action_just_pressed("pular"):
		tempo_pulo = TEMPO_PULO_ANTECIPADO
	else:
		tempo_pulo = maxf(tempo_pulo - delta, 0.0)

	if gancho_preso:
		_puxar_pelo_cabo(delta)
	else:
		_andar(delta, no_chao)
	puxao = 0.0
	perto_do_gerador = false

	move_and_slide()

	tempo_protecao = maxf(tempo_protecao - delta, 0.0)
	tempo_lado_choque = maxf(tempo_lado_choque - delta, 0.0)
	tempo_aterrado = maxf(tempo_aterrado - delta, 0.0)
	carga_eletrica = maxf(carga_eletrica - delta, 0.0)
	faiscas_aterramento.emitting = tempo_aterrado > 0.0 or carga_eletrica > 0.0
	_atualizar_golpe(delta)
	_atualizar_tiro(delta)
	_atualizar_visual(delta)
	_mirar_gancho()
	tempo_impressao = maxf(tempo_impressao - delta, 0.0)
	if Input.is_action_just_pressed("montar"):
		_montar_pistola()
		_usar_guincho()
	if Input.is_action_just_pressed("powerbank"):
		_montar_powerbank()
	if Input.is_action_just_pressed("aterramento"):
		_fazer_malha()
		_montar_fonte()
	if Input.is_action_just_pressed("atirar"):
		_usar_impressora()

	if global_position.y < ALTURA_DE_RETORNO:
		_perder_vida()
		precisa_voltar = true
	if precisa_voltar:
		_voltar()


func _andar(delta: float, no_chao: bool) -> void:
	if not no_chao:
		var gravidade := GRAVIDADE_QUEDA if velocity.y < 0.0 else GRAVIDADE
		velocity.y = maxf(velocity.y - gravidade * delta, -QUEDA_MAXIMA)

	if tempo_pulo > 0.0 and tempo_borda > 0.0:
		velocity.y = FORCA_PULO
		tempo_pulo = 0.0
		tempo_borda = 0.0
		sons.get_node("Pulo").play()
	if Input.is_action_just_released("pular") and velocity.y > 0.0:
		velocity.y *= CORTE_PULO

	if tempo_empurrao > 0.0:
		tempo_empurrao -= delta
	else:
		var direcao := Input.get_axis("esquerda", "direita")
		if direcao != 0.0:
			olhando = signf(direcao)
		var taxa := ACELERACAO if direcao != 0.0 else FREIO
		if not no_chao:
			taxa *= CONTROLE_NO_AR
		velocity.x = move_toward(velocity.x, direcao * VELOCIDADE + puxao, taxa * delta)


func _perder_vida() -> void:
	vida -= 1
	sons.get_node("Dano").play()
	if vida <= 0:
		precisa_voltar = true


func _voltar() -> void:
	precisa_voltar = false
	if vida <= 0:
		vida = VIDA_MAXIMA
		# Rede de segurança: sem cobre e sem aterramento, o gari ficaria preso
		# antes de um chão eletrificado. Na derrota, a malha volta com 1 ponto.
		if tem_malha:
			aterramento = maxi(aterramento, 1)
	global_position = ponto_retorno
	velocity = Vector3.ZERO
	tempo_empurrao = 0.0
	tempo_protecao = DURACAO_PROTECAO
	gancho_preso = null
	reset_physics_interpolation()


# Chamado pela tela entre fases: leva o gari, com tudo o que montou, ao início
# da próxima fase.
func levar_para(posicao: Vector3) -> void:
	_soltar_cabo()
	ponto_retorno = posicao
	vida = VIDA_MAXIMA
	carga_eletrica = 0.0
	_voltar()


func marcar_retorno(posicao: Vector3) -> void:
	ponto_retorno = posicao + Vector3(0.0, 0.05, 0.0)
	vida = VIDA_MAXIMA
	sons.get_node("Coleta").play()


func _atualizar_golpe(delta: float) -> void:
	golpe.position.x = olhando * ALCANCE_GOLPE
	tempo_golpe = maxf(tempo_golpe - delta, 0.0)
	if Input.is_action_just_pressed("golpe") and tempo_golpe == 0.0:
		tempo_golpe = RECARGA_GOLPE
		sons.get_node("Golpe").play()
		for inimigo in golpe.get_overlapping_areas():
			inimigo.derrotar()
	vassoura.visible = tempo_golpe > RECARGA_GOLPE - DURACAO_GOLPE


func _atualizar_tiro(delta: float) -> void:
	tempo_tiro = maxf(tempo_tiro - delta, 0.0)
	if not tem_arma:
		return

	if energia < energia_maxima:
		tempo_dinamo -= delta
		if tempo_dinamo <= 0.0:
			energia += 1
			tempo_dinamo = TEMPO_DINAMO
	else:
		tempo_dinamo = TEMPO_DINAMO

	if tempo_tiro > 0.0 or energia == 0 or not Input.is_action_just_pressed("atirar"):
		return
	tempo_tiro = RECARGA_TIRO
	energia -= 1
	sons.get_node("Tiro").play()
	var faisca := FAISCA.instantiate()
	faisca.position = global_position + Vector3(olhando * 0.7, ALTURA_TIRO, 0.0)
	faisca.velocidade = Vector3(olhando * VELOCIDADE_FAISCA, 0.0, 0.0)
	get_parent().add_child(faisca)


func _atualizar_visual(delta: float) -> void:
	var virado := olhando < 0.0
	sprite.flip_h = virado
	vassoura.flip_h = virado
	arma.flip_h = virado
	powerbank.flip_h = virado
	arma.position.x = olhando * 0.45
	powerbank.position.x = -olhando * 0.32
	carretel.position.x = -olhando * 0.3
	cubo.position.x = -olhando * 0.34
	_desenhar_cabo()
	sprite.visible = tempo_protecao == 0.0 or int(tempo_protecao * 12.0) % 2 == 0

	var quadro := QUADRO_PARADO
	if vassoura.visible:
		quadro = QUADRO_GOLPE
	elif not is_on_floor():
		quadro = QUADRO_SUBINDO if velocity.y > 0.0 else QUADRO_CAINDO
	elif absf(velocity.x) > 0.5:
		tempo_passos += delta
		quadro = QUADRO_ANDANDO + int(tempo_passos * 10.0) % 2
	sprite.frame = quadro + (QUADROS_POR_LINHA if aterrado() else 0)


func _montar_pistola() -> void:
	if tem_arma or motores < MOTORES_PARA_PISTOLA:
		return
	motores -= MOTORES_PARA_PISTOLA
	tem_arma = true
	energia = energia_maxima
	arma.visible = true
	sons.get_node("Fabricar").play()
	cutscene.mostrar("pistola")


func _montar_powerbank() -> void:
	if powerbanks >= MAXIMO_POWERBANKS or celulas < CELULAS_POR_POWERBANK:
		return
	celulas -= CELULAS_POR_POWERBANK
	powerbanks += 1
	energia_maxima += ENERGIA_POR_POWERBANK
	if tem_arma:
		energia = energia_maxima
	powerbank.visible = true
	powerbank.scale = Vector3.ONE * (1.0 + 0.3 * (powerbanks - 1))
	sons.get_node("Fabricar").play()
	cutscene.mostrar("powerbank")


func _fazer_malha() -> void:
	if tem_malha:
		_repor_aterramento()
		return
	if cobre < COBRE_PARA_MALHA:
		return
	cobre -= COBRE_PARA_MALHA
	tem_malha = true
	aterramento = ATERRAMENTO_MAXIMO
	sons.get_node("Fabricar").play()
	cutscene.mostrar("malha")


# Gasta 1 cobre por ponto de aterramento que falta, até acabar o cobre.
func _repor_aterramento() -> void:
	var pontos := mini(ATERRAMENTO_MAXIMO - aterramento, cobre)
	if pontos == 0:
		return
	cobre -= pontos
	aterramento += pontos
	desgaste = 0.0
	sons.get_node("Fabricar").play()


func aterrado() -> bool:
	return tem_malha and aterramento > 0


func _perder_aterramento() -> void:
	if not aterrado():
		return
	aterramento -= 1
	desgaste = 0.0
	sons.get_node("Choque").play()


func pisar_chao_eletrico() -> void:
	if aterrado():
		if tempo_aterrado == 0.0:
			sons.get_node("Aterrado").play()
		tempo_aterrado = 0.15
		carga_eletrica = DURACAO_CARGA
		desgaste += get_physics_process_delta_time()
		if desgaste >= TEMPO_POR_PONTO:
			_perder_aterramento()
		return
	sons.get_node("Choque").play()
	ferir_no_chao()


# Chão que machuca (eletrificado ou com pregos): tira 1 de vida e joga o gari
# de volta para o lado de onde ele veio. Quem entra pela direita, como ao levar
# um empurrão, volta para a direita.
func ferir_no_chao() -> void:
	if tempo_protecao == 0.0:
		tempo_protecao = DURACAO_PROTECAO
		_perder_vida()
	# Se cair de novo no trecho logo depois, continua indo para o mesmo lado.
	if tempo_lado_choque == 0.0:
		lado_choque = -signf(velocity.x) if velocity.x != 0.0 else -olhando
	tempo_lado_choque = DURACAO_PROTECAO
	velocity = Vector3(lado_choque * absf(CHOQUE.x), CHOQUE.y, 0.0)
	tempo_empurrao = DURACAO_CHOQUE


# Fumaça de cabo queimado, sem o purificador.
func tossir() -> void:
	if tempo_protecao > 0.0:
		return
	tempo_protecao = DURACAO_PROTECAO
	_perder_vida()


func entregar_carga() -> bool:
	if carga_eletrica == 0.0:
		return false
	carga_eletrica = 0.0
	return true


func guardar_cobre() -> void:
	cobre += 1
	sons.get_node("Coleta").play()


func guardar_celula() -> bool:
	# Com todos os powerbanks montados, a célula recarrega a pistola na hora.
	if powerbanks >= MAXIMO_POWERBANKS and tem_arma:
		energia = energia_maxima
		sons.get_node("Coleta").play()
		return true
	celulas += 1
	sons.get_node("Coleta").play()
	return true


func guardar_motor() -> bool:
	if tem_arma:
		energia = energia_maxima
		sons.get_node("Coleta").play()
		return true
	motores += 1
	sons.get_node("Coleta").play()
	return true


# eletrico: golpes elétricos, como a chicotada do fio, também tiram aterramento.
func empurrar(origem_x: float, eletrico := false) -> void:
	if tempo_protecao > 0.0:
		return
	tempo_protecao = DURACAO_PROTECAO
	_soltar_cabo()
	if eletrico:
		_perder_aterramento()
	_perder_vida()
	var lado := signf(global_position.x - origem_x)
	if lado == 0.0:
		lado = -olhando
	velocity = Vector3(lado * EMPURRAO.x, EMPURRAO.y, 0.0)
	tempo_empurrao = DURACAO_EMPURRAO


# Fim da fase 1: powerbank, pistola, malha e materiais ficam no caminhão.
func deixar_itens_no_caminhao() -> void:
	fase = 2
	celulas = 0
	powerbanks = 0
	motores = 0
	tem_arma = false
	energia = 0
	energia_maxima = ENERGIA_INICIAL
	cobre = 0
	tem_malha = false
	aterramento = 0
	arma.visible = false
	powerbank.visible = false


func guardar_peca(tipo: String) -> void:
	sons.get_node("Coleta").play()
	if _item_montado(tipo):
		return
	pecas[tipo] = mini(pecas[tipo] + 1, PECAS_PARA_ITEM)
	# Varredor e purificador ficam sempre ligados: montam sozinhos.
	if tipo == "ima" and pecas.ima == PECAS_PARA_ITEM:
		pecas.ima = 0
		tem_varredor = true
		vassoura.texture = VASSOURA_IMA
		_fabricar("varredor")
	elif tipo == "ventoinha" and pecas.ventoinha == PECAS_PARA_ITEM:
		pecas.ventoinha = 0
		tem_purificador = true
		cubo.visible = true
		_fabricar("purificador")


func _item_montado(tipo: String) -> bool:
	match tipo:
		"redutor":
			return tem_guincho
		"trilho":
			return tem_impressora
		"ima":
			return tem_varredor
		"ventoinha":
			return tem_purificador
		_:
			return tem_fonte


func _fabricar(item: String) -> void:
	sons.get_node("Fabricar").play()
	cutscene.mostrar(item)


func _usar_guincho() -> void:
	if not tem_guincho:
		if pecas.redutor >= PECAS_PARA_ITEM:
			pecas.redutor = 0
			tem_guincho = true
			carretel.visible = true
			_fabricar("guincho")
		return
	if gancho_mirado == null or gancho_preso != null:
		return
	gancho_preso = gancho_mirado
	tempo_cabo = TEMPO_MAXIMO_CABO
	tempo_empurrao = 0.0
	sons.get_node("Chicote").play()


# O gancho mais perto, acima do gari e à frente dele (ou quase em cima).
func _mirar_gancho() -> void:
	gancho_mirado = null
	if not tem_guincho or gancho_preso:
		return
	var melhor := ALCANCE_GANCHO
	for gancho: Node3D in get_tree().get_nodes_in_group("ganchos"):
		var distancia := gancho.global_position - global_position
		if distancia.y < 1.5 or distancia.x * olhando < -0.5:
			continue
		if distancia.length() < melhor:
			melhor = distancia.length()
			gancho_mirado = gancho


func _puxar_pelo_cabo(delta: float) -> void:
	tempo_cabo -= delta
	var alvo := gancho_preso.global_position - Vector3(0.0, ALTURA_PENDURADO, 0.0)
	var falta := alvo - global_position
	if falta.length() < 0.4 or tempo_cabo <= 0.0:
		_soltar_cabo()
		velocity = Vector3(olhando * LANCAMENTO.x, LANCAMENTO.y, 0.0)
		# Segura o impulso um pouco, para o lançamento não parar sem o jogador.
		tempo_empurrao = DURACAO_LANCAMENTO
		return
	velocity = falta.normalized() * VELOCIDADE_CABO


func _soltar_cabo() -> void:
	gancho_preso = null


func _usar_impressora() -> void:
	if not tem_impressora:
		if pecas.trilho >= PECAS_PARA_ITEM:
			pecas.trilho = 0
			tem_impressora = true
			_fabricar("impressora")
		return
	if tempo_impressao > 0.0:
		return
	tempo_impressao = RECARGA_IMPRESSAO
	# No ar, a plataforma sai embaixo dos pés. No chão, sai um degrau à frente.
	var posicao := global_position + Vector3(olhando * 0.6, -0.05, 0.0)
	if is_on_floor():
		posicao = global_position + Vector3(olhando * 1.8, 1.3, 0.0)
	var plataforma := PLATAFORMA.instantiate()
	plataforma.position = posicao
	get_parent().add_child(plataforma)
	sons.get_node("Fabricar").play()


func _montar_fonte() -> void:
	if tem_fonte or pecas.placa < PECAS_PARA_ITEM:
		return
	pecas.placa = 0
	tem_fonte = true
	_fabricar("fonte")


func ligar_fonte_em(alvo: Node3D) -> void:
	fonte_ligada_em = alvo


# Cabo do guincho até o gancho, ou da fonte de bancada até o gerador.
func _desenhar_cabo() -> void:
	var alvo: Node3D = gancho_preso
	if alvo == null and fonte_ligada_em and global_position.distance_to(fonte_ligada_em.global_position) < 5.0:
		alvo = fonte_ligada_em
	cabo.visible = alvo != null
	if alvo == null:
		return
	var de := global_position + Vector3(olhando * 0.3, 1.0, 0.1)
	var ate := alvo.global_position + (Vector3(0.0, -0.3, 0.1) if alvo == gancho_preso else Vector3(0.0, 1.2, -0.4))
	cabo.global_position = (de + ate) / 2.0
	cabo.scale = Vector3(de.distance_to(ate), 1.0, 1.0)
	cabo.rotation = Vector3(0.0, 0.0, atan2(ate.y - de.y, ate.x - de.x))

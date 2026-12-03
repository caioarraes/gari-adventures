extends CanvasLayer

# Estados: "inicio", "jogando", "entre_fases" e "fim".
var estado := "inicio"

@onready var painel: Control = $Painel
@onready var titulo: Label = $Painel/Titulo
@onready var texto: Label = $Painel/Texto
@onready var gari = $"../Gari"
@onready var sons: Node = $"../Sons"
@onready var fase2: Node3D = $"../Fase2"


func _ready() -> void:
	get_tree().paused = true
	titulo.text = "GARI ADVENTURES"
	texto.text = "Um gari reaproveita tudo o que o mundo jogou fora.\n\nAperte Espaço para começar"


func _process(_delta: float) -> void:
	if not Input.is_action_just_pressed("pular"):
		return
	if estado == "inicio":
		comecar()
	elif estado == "entre_fases":
		ir_para_fase2()
	elif estado == "fim":
		get_tree().paused = false
		get_tree().reload_current_scene()


func comecar() -> void:
	estado = "jogando"
	painel.visible = false
	get_tree().paused = false
	sons.get_node("Musica").play()


# Fim da fase 1: o caminhão leva o gari para a fase 2.
func _ao_chegar(_corpo: Node3D) -> void:
	_concluir_fase1.call_deferred()


func _concluir_fase1() -> void:
	estado = "entre_fases"
	get_tree().paused = true
	sons.get_node("Vitoria").play()
	titulo.text = "Rua limpa!"
	texto.text = "%s\nO motor do micro-ondas virou sua pistola-dínamo, e o cobre dos fios, sua malha.\n\nPróxima parada: a rua da subestação. Aperte Espaço" % _frase_powerbanks()
	painel.visible = true


func ir_para_fase2() -> void:
	gari.levar_para(fase2.inicio.global_position)
	comecar()


func _ao_concluir_fase2() -> void:
	_vencer.call_deferred()


func _vencer() -> void:
	estado = "fim"
	get_tree().paused = true
	sons.get_node("Musica").stop()
	sons.get_node("Vitoria").play()
	titulo.text = "Subestação religada!"
	texto.text = "%s\nCada cobre dos fios usados manteve sua malha de aterramento funcionando.\n\nAperte Espaço para jogar de novo" % _frase_powerbanks()
	painel.visible = true


func _frase_powerbanks() -> String:
	if gari.powerbanks == 0:
		return "Você ainda não montou nenhum powerbank."
	return "Você montou %d powerbank(s) com células de notebook." % gari.powerbanks

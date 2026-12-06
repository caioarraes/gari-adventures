# Gera jogo/fase2.tscn inteira: pista, arenas, inimigos, ecopontos, placas e cenário.
# Uso, na raiz do projeto: perl ferramentas/montar_fase2.pl jogo/fase2.tscn
# As posições são locais. main.tscn põe a fase em x = 320, longe da fase 1.
use strict;
use warnings;
use utf8;
use open qw(:std :utf8);
my $arquivo = shift or die "informe o arquivo";
srand(7);

my $ext = '';
my %id;
my $n = 1;
sub recurso {
	my ($tipo, $caminho) = @_;
	my $nome = $caminho;
	$nome =~ s/.*\///;
	$nome =~ s/\..*//;
	$nome = "script_$nome" if $tipo eq "Script";
	$id{$nome} = "${n}_$nome";
	$ext .= "[ext_resource type=\"$tipo\" path=\"res://$caminho\" id=\"$id{$nome}\"]\n";
	$n++;
}
recurso("Script", "jogo/fase2.gd");
recurso("Script", "jogo/arena.gd");
recurso("Script", "jogo/portao.gd");
recurso("PackedScene", "jogo/$_.tscn") for qw(parafusadeira impressora hd ventilador fonte gancho pregos fumaca chao_eletrico gerador ecoponto);
recurso("Texture2D", "arte/$_.png") for qw(calcada concreto rua papelao tijolo portao caminhao loja_a loja_b loja_c andar_a andar_b andar_c toldo poste fiacao bobina bag cone sucata saco lixeira morro arvore banca);

my $sub = '';
sub material {
	my ($nome, $textura, $escala) = @_;
	$sub .= "[sub_resource type=\"StandardMaterial3D\" id=\"$nome\"]\nalbedo_texture = ExtResource(\"$id{$textura}\")\nuv1_scale = Vector3($escala)\nuv1_triplanar = true\nuv1_world_triplanar = true\ntexture_filter = 0\n\n";
}
material("chao", "calcada", "0.5, 0.5, 0.5");
material("plataforma", "papelao", "0.5, 0.5, 0.5");
material("parede", "tijolo", "0.5, 0.5, 0.5");
material("portao", "portao", "0.5, 0.5, 0.5");
material("concreto", "concreto", "0.5, 0.5, 0.5");
material("rua", "rua", "0.25, -0.25, 0.25");
for my $v (qw(a b c)) {
	material("loja_$v", "loja_$v", "0.2857, -0.2857, 0.2857");
	material("andar_$v", "andar_$v", "0.25, -0.25, 0.25");
}
$sub .= "[sub_resource type=\"StandardMaterial3D\" id=\"horizonte\"]\nalbedo_color = Color(0.55, 0.6, 0.68, 1)\n\n";
$sub .= "[sub_resource type=\"BoxShape3D\" id=\"forma_chegada\"]\nsize = Vector3(1, 4, 4)\n\n";

my $nos = '';
sub caixa {
	my ($nome, $pai, $x, $y, $w, $h, $mat, $extra) = @_;
	$extra //= "use_collision = true\n";
	$nos .= "[node name=\"$nome\" type=\"CSGBox3D\" parent=\"$pai\"]\nposition = Vector3($x, $y, 0)\n${extra}size = Vector3($w, $h, 4)\nmaterial = SubResource(\"$mat\")\n\n";
}
# Chão com 6 de altura e frente de concreto, para nunca aparecer vazio embaixo.
sub chao {
	my ($nome, $ini, $fim) = @_;
	my $w = $fim - $ini;
	my $c = ($ini + $fim) / 2;
	caixa($nome, "Pista", $c, -3, $w, 6, "chao");
	$nos .= "[node name=\"Frente$nome\" type=\"CSGBox3D\" parent=\"Pista\"]\nposition = Vector3($c, -3, 2.03)\nsize = Vector3($w, 6, 0.06)\nmaterial = SubResource(\"concreto\")\n\n";
}
sub caixote { my ($nome, $ini, $fim, $h, $mat) = @_; caixa($nome, "Pista", ($ini + $fim) / 2, $h / 2, $fim - $ini, $h, $mat // "plataforma"); }
sub flutuante { my ($nome, $ini, $fim, $topo) = @_; caixa($nome, "Pista", ($ini + $fim) / 2, $topo - 0.3, $fim - $ini, 0.6, "plataforma"); }
sub eletrico {
	my ($nome, $ini, $fim) = @_;
	my $w = $fim - $ini;
	my $c = ($ini + $fim) / 2;
	$nos .= "[node name=\"$nome\" parent=\"Pista\" instance=ExtResource(\"$id{chao_eletrico}\")]\nposition = Vector3($c, 0, 0)\nlargura = $w\n\n";
	# Concreto embaixo da placa de 2 de altura do chão eletrificado.
	$nos .= "[node name=\"Base$nome\" type=\"CSGBox3D\" parent=\"Pista\"]\nposition = Vector3($c, -4, 0)\nsize = Vector3($w, 4, 4.1)\nmaterial = SubResource(\"concreto\")\n\n";
}
# $extra: propriedades a mais do nó, uma por linha, como "alcance = 1.2\n".
sub instancia {
	my ($nome, $pai, $cena, $x, $y, $extra) = @_;
	$extra //= '';
	$nos .= "[node name=\"$nome\" parent=\"$pai\" instance=ExtResource(\"$id{$cena}\")]\nposition = Vector3($x, $y, 0)\n$extra\n";
}
sub placa {
	my ($nome, $x, $y, $texto) = @_;
	$nos .= "[node name=\"$nome\" type=\"Label3D\" parent=\"Placas\"]\nposition = Vector3($x, $y, -1.9)\npixel_size = 0.01\ntext = \"$texto\"\nfont_size = 40\noutline_size = 14\n\n";
}
# Arena: zona que fecha as barreiras e ondas de inimigos.
# Cada onda é uma lista de [cena, x, y, propriedades opcionais]. Para um inimigo novo, acrescente a cena dele aqui.
sub arena {
	my ($nome, $esquerda, $direita, @ondas) = @_;
	$nos .= "[node name=\"$nome\" type=\"Node3D\" parent=\".\"]\nscript = ExtResource(\"$id{script_arena}\")\n\n";
	my $ini = $esquerda + 2;
	my $fim = $direita - 1.5;
	$sub .= "[sub_resource type=\"BoxShape3D\" id=\"zona_$nome\"]\nsize = Vector3(" . ($fim - $ini) . ", 6, 4)\n\n";
	$nos .= "[node name=\"Zona\" type=\"Area3D\" parent=\"$nome\"]\nposition = Vector3(" . (($ini + $fim) / 2) . ", 3, 0)\ncollision_layer = 0\ncollision_mask = 2\n\n";
	$nos .= "[node name=\"Colisao\" type=\"CollisionShape3D\" parent=\"$nome/Zona\"]\nshape = SubResource(\"zona_$nome\")\n\n";
	$nos .= "[node name=\"Barreiras\" type=\"Node3D\" parent=\"$nome\"]\n\n";
	# Camada 16, como a cerca: segura o gari, mas as faíscas atravessam.
	my $k = 1;
	for my $x ($esquerda, $direita) {
		caixa("Barreira$k", "$nome/Barreiras", $x, 3, 0.4, 6, "portao", "collision_layer = 16\nuse_collision = true\n");
		$k++;
	}
	my $o = 1;
	for my $onda (@ondas) {
		$nos .= "[node name=\"Onda$o\" type=\"Node3D\" parent=\"$nome\"]\n\n";
		my %conta;
		for my $i (@$onda) {
			my ($cena, $x, $y, $extra) = @$i;
			$conta{$cena}++;
			my $rotulo = ucfirst($cena) . $conta{$cena};
			instancia($rotulo, "$nome/Onda$o", $cena, $x, $y, $extra);
		}
		$o++;
	}
}

# Pista. O chão e as paredes estão na camada 1, padrão das CSGBox3D.
$nos .= "[node name=\"Inicio\" type=\"Marker3D\" parent=\".\"]\nposition = Vector3(0, 0.05, 0)\n\n";
$nos .= "[node name=\"Pista\" type=\"Node3D\" parent=\".\"]\n\n";
caixa("ParedeInicial", "Pista", -6.5, 4, 1, 10, "parede");
chao("Chao1", -40, 62);
# Pátio da primeira arena: caixas para subir e uma plataforma no meio.
caixote("Caixa1", 39, 40.5, 1.2);
flutuante("Plataforma1", 42, 45, 2.6);
caixote("Caixa2", 46.5, 48, 1.2);
# Campo elétrico: três faixas com ilhas no meio.
eletrico("ChaoEletrico1", 62, 70);
chao("Ilha1", 70, 74);
eletrico("ChaoEletrico2", 74, 84);
flutuante("Plataforma2", 77, 80, 1.8);
chao("Ilha2", 84, 88);
eletrico("ChaoEletrico3", 88, 95);
chao("Chao2", 95, 136);
# Subida: só dá para passar o muro por cima das plataformas.
caixote("Caixa3", 102, 105, 1.2);
flutuante("Plataforma3", 106.5, 109.5, 2.6);
flutuante("Plataforma4", 111, 114, 4.0);
caixote("Muro", 116.5, 118.5, 4.0, "parede");
# Subestação: chão eletrificado com três ilhas de caixas, gerador e portão.
eletrico("ChaoEletrico4", 136, 158);
caixote("Ilha3", 139.5, 142.5, 1.2);
caixote("Ilha4", 146, 149, 1.2);
caixote("Ilha5", 152.5, 155.5, 1.2);
chao("Chao3", 158, 220);
instancia("Gerador", "Pista", "gerador", 164.7, 0, "precisa_fonte = true\n");
$nos .= "[node name=\"Portao\" type=\"CSGBox3D\" parent=\"Pista\"]\nposition = Vector3(165.8, 2, 0)\nuse_collision = true\nsize = Vector3(0.4, 4, 4)\nmaterial = SubResource(\"portao\")\nscript = ExtResource(\"$id{script_portao}\")\n\n";
caixa("ParedeFinal", "Pista", 180.5, 4, 1, 10, "parede");

# Inimigos fora das arenas. Nenhum é da fase 1 (D-027): cada aparelho deixa a
# peça de um item novo, e o terceiro de cada tipo vem antes do trecho que o exige.
# Parafusadeira sobre plataforma ganha alcance menor para não sair dela.
my $curta = "alcance = 1.2\n";
$nos .= "[node name=\"Inimigos\" type=\"Node3D\" parent=\".\"]\n\n";
instancia("Parafusadeira1", "Inimigos", "parafusadeira", 8, 0);
instancia("Parafusadeira2", "Inimigos", "parafusadeira", 11, 0);
instancia("Parafusadeira3", "Inimigos", "parafusadeira", 21, 0);
instancia("Hd1", "Inimigos", "hd", 72, 0);
instancia("Hd2", "Inimigos", "hd", 78.5, 1.8);
instancia("Ventilador1", "Inimigos", "ventilador", 87, 0);
instancia("Hd3", "Inimigos", "hd", 100, 0);
instancia("Ventilador2", "Inimigos", "ventilador", 108, 2.6);
instancia("Fonte1", "Inimigos", "fonte", 112.5, 4.0);
instancia("Ventilador3", "Inimigos", "ventilador", 120, 0);
instancia("Fonte2", "Inimigos", "fonte", 122.5, 0);

# Arenas.
arena("Arena1", 31.5, 55.5,
	[["impressora", 36, 0], ["parafusadeira", 43.5, 2.6, $curta], ["impressora", 51, 0]],
	[["fonte", 37.5, 0], ["fonte", 50, 0], ["impressora", 43.5, 2.6]],
);
arena("Arena2", 129.5, 162.5,
	[["fonte", 133, 0], ["fonte", 160, 0], ["parafusadeira", 141, 1.2, $curta], ["hd", 154, 1.2]],
	[["ventilador", 147.5, 1.2], ["impressora", 160.5, 0], ["fonte", 134, 0]],
	[["impressora", 133, 0], ["ventilador", 154, 1.2], ["fonte", 160, 0], ["parafusadeira", 141, 1.2, $curta]],
);

# Ganchos do guincho: um seguro logo depois da terceira parafusadeira, um no
# pátio, dois sobre o campo elétrico e um sobre o muro.
$nos .= "[node name=\"Ganchos\" type=\"Node3D\" parent=\".\"]\n\n";
my $g = 1;
for my $p ([26, 4.6], [43.5, 6.2], [66.5, 4.8], [91.5, 4.8], [117.5, 6.8]) {
	instancia("Gancho$g", "Ganchos", "gancho", $p->[0], $p->[1]);
	$g++;
}
# Pregos entre o muro e a subestação: só o varredor magnético limpa.
instancia("Pregos", "Pista", "pregos", 122, 0, "largura = 6.0\n");
# Fumaça de cabos queimados dentro da subestação.
instancia("Fumaca", ".", "fumaca", 146, 0, "largura = 32.0\naltura = 6.0\n");

$nos .= "[node name=\"Ecopontos\" type=\"Node3D\" parent=\".\"]\n\n";
my $i = 1;
for my $x (1, 57.5, 97, 127) { instancia("Ecoponto$i", "Ecopontos", "ecoponto", $x, 0); $i++; }

$nos .= "[node name=\"Placas\" type=\"Node3D\" parent=\".\"]\n\n";
placa("Placa1", 2, 3.6, "Fase 2: rua da subestação");
placa("Placa2", 9.5, 2.8, "Aparelhos novos, peças novas: 3 iguais montam um item");
placa("Placa3", 17, 3.6, "A parafusadeira avança girando: pule por cima");
placa("Placa4", 23, 2.6, "[R ou RB] O guincho puxa até o gancho aceso");
placa("Placa5", 29, 4.2, "Pátio: as grades só abrem quando o último inimigo cair");
placa("Placa6", 59.5, 3.8, "Campo elétrico: [K ou B] imprima plataformas no ar");
placa("Placa7", 101, 4.2, "Suba pelas caixas para passar o muro");
placa("Placa8", 123, 2.4, "Pregos! O varredor magnético dos HDs limpa o caminho");
placa("Placa9", 127.5, 4.6, "Subestação: aguente as três ondas");
placa("Placa10", 127.5, 4.0, "Sem o purificador, a fumaça tira vida");
placa("Placa11", 166, 4.6, "Gerador: [F ou Y] ligue a fonte de bancada");

$nos .= "[node name=\"Chegada\" type=\"Area3D\" parent=\".\"]\nposition = Vector3(172, 2, 0)\ncollision_layer = 0\ncollision_mask = 2\n\n";
$nos .= "[node name=\"Colisao\" type=\"CollisionShape3D\" parent=\"Chegada\"]\nshape = SubResource(\"forma_chegada\")\n\n";
$nos .= "[node name=\"Caminhao\" type=\"Sprite3D\" parent=\"Chegada\"]\nposition = Vector3(1.6, -0.74, -1)\npixel_size = 0.07\nalpha_cut = 1\ntexture_filter = 0\ntexture = ExtResource(\"$id{caminhao}\")\n\n";

# Cenário. Vai de -45 a 225 para cobrir tudo o que a câmera vê nas duas pontas.
$nos .= "[node name=\"Fundo\" type=\"Node3D\" parent=\".\"]\n\n";
my $k = 0;
sub fundo_caixa {
	my ($x, $y, $z, $w, $h, $p, $mat) = @_;
	$k++;
	$nos .= "[node name=\"Caixa$k\" type=\"CSGBox3D\" parent=\"Fundo\"]\nposition = Vector3($x, $y, $z)\nsize = Vector3($w, $h, $p)\nmaterial = SubResource(\"$mat\")\n\n";
}
sub sprite {
	my ($textura, $x, $y_base, $z, $px, $altura_px, $extra) = @_;
	$k++;
	my $y = $y_base + $altura_px * $px / 2.0;
	$extra //= '';
	$nos .= "[node name=\"Objeto$k\" type=\"Sprite3D\" parent=\"Fundo\"]\nposition = Vector3($x, $y, $z)\npixel_size = $px\nalpha_cut = 1\ntexture_filter = 0\ntexture = ExtResource(\"$id{$textura}\")\n$extra\n";
}
sub letreiro {
	my ($texto, $x, $y, $tamanho, $cor) = @_;
	$k++;
	$nos .= "[node name=\"Letreiro$k\" type=\"Label3D\" parent=\"Fundo\"]\nposition = Vector3($x, $y, -7.9)\npixel_size = 0.01\nmodulate = Color($cor)\ntext = \"$texto\"\nfont_size = $tamanho\noutline_size = 16\n\n";
}
# Subsolo de concreto embaixo de toda a pista e rua com calçada de trás.
fundo_caixa(90, -12, 0, 270, 12, 4, "concreto");
fundo_caixa(90, -0.15, -4.5, 270, 0.3, 5, "rua");
fundo_caixa(90, -6, -4.5, 270, 11.4, 4.9, "concreto");
fundo_caixa(90, 0.0, -7.75, 270, 0.3, 1.5, "chao");
# Fachada contínua.
my $x = -45;
my @variantes = qw(a b c);
$i = 0;
while ($x < 225) {
	my @larguras = (5, 6, 7, 8);
	my $w = $larguras[int(rand(@larguras))];
	my @alturas = (3.5, 4.5, 6, 7.5, 9);
	my $h = $alturas[int(rand(@alturas))];
	my $c = $x + $w / 2;
	fundo_caixa($c, 1.75, -10.5, $w - 0.1, 3.5, 5, "loja_" . $variantes[$i % 3]);
	fundo_caixa($c, 3.5 + $h / 2, -10.5, $w - 0.1, $h, 5, "andar_" . $variantes[($i + 1) % 3]);
	sprite("toldo", $c - $w / 4, 3.05, -7.95, 0.12, 8);
	$x += $w;
	$i++;
}
# Começo: comércio de eletrônicos usados.
letreiro("ELETRÔNICOS USADOS", 9, 5.0, 64, "0.75, 0.9, 1, 1");
sprite("banca", 4, 0.1, -6.8, 0.06, 34);
sprite("lixeira", -3, 0, -1.6, 0.053, 20);
sprite("poste", -1.5, 0, -1.8, 0.053, 70);
sprite("saco", 14.5, 0, -1.7, 0.053, 12);
sprite("saco", 15.2, 0, -1.7, 0.053, 12);
# Pátio da sucata.
letreiro("SUCATA E METAIS", 43.5, 5.4, 64, "1, 0.85, 0.4, 1");
sprite("sucata", 34, 0, -2.2, 0.06, 30);
sprite("sucata", 53, 0, -2.2, 0.06, 30);
sprite("arvore", 58, 0.1, -6.6, 0.09, 44);
# Campo elétrico e subestação: postes e fiação.
for my $p (60, 68, 76, 84, 92, 132, 140, 148, 156) { sprite("poste", $p, 0, -2.6, 0.06, 70); }
for my $p (64, 72, 80, 88, 136, 144, 152) { sprite("fiacao", $p, 2.7, -2.65, 0.03125, 48); }
sprite("bobina", 66, 0, -1.7, 0.053, 20);
sprite("bobina", 91, 0, -1.7, 0.053, 20);
for my $p (101, 101.6, 119.5, 120.1) { sprite("cone", $p, 0, -1.5, 0.053, 14); }
letreiro("SUBESTAÇÃO", 146, 5.8, 72, "1, 0.95, 0.75, 1");
letreiro("PERIGO: ALTA TENSÃO", 146, 5.1, 44, "1, 0.45, 0.35, 1");
letreiro("COOPERATIVA DE RECICLAGEM", 174, 5.6, 64, "0.6, 1, 0.65, 1");
for my $p ([168, -6.7], [169.5, -6.7], [177, -6.7], [178.4, -6.7], [176, -1.9]) { sprite("bag", $p->[0], 0.1, $p->[1], 0.06, 24); }
# Fundo distante.
sprite("morro", 20, 2, -60, 0.6, 50, "modulate = Color(0.85, 0.88, 0.95, 1)\n");
sprite("morro", 120, 3, -65, 0.65, 50, "modulate = Color(0.82, 0.86, 0.94, 1)\n");
sprite("morro", 210, 2, -62, 0.6, 50, "modulate = Color(0.84, 0.87, 0.95, 1)\n");
my $hx = -75;
while ($hx < 260) {
	my $w = 6 + int(rand(8));
	my $h = 8 + int(rand(16));
	fundo_caixa($hx + $w / 2, $h / 2, -34, $w, $h, 4, "horizonte");
	$hx += $w + 1 + int(rand(3));
}

my $conexoes = "[connection signal=\"ligado\" from=\"Pista/Gerador\" to=\"Pista/Portao\" method=\"abrir\"]\n";
my $cena = "[gd_scene format=3]\n\n$ext\n${sub}[node name=\"Fase2\" type=\"Node3D\"]\nscript = ExtResource(\"$id{script_fase2}\")\n\n$nos$conexoes";
open(my $s, '>', $arquivo) or die;
print $s $cena;
close($s);
print "ok, $k nós de fundo\n";

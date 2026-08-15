// =============================================================
//  Estrado modular para bebedouro de gatos (Pure Drink)
//  Impressao: Anycubic Photon Mono 4 (153,4 x 87 x 165 mm)
//
//  O estrado fica DENTRO de uma bandeja rasa comum e mantem o
//  bebedouro e as patas do gato acima da agua que escorre.
//  Como a area util e maior que a mesa da impressora, a peca e
//  fatiada automaticamente em ladrilhos travados por chavetas.
//
//  Renderizar/exportar: veja exportar.sh
// =============================================================

/* [Bebedouro] */
// largura da base (X)
bebedouro_l = 145;
// comprimento da base (Y)
bebedouro_c = 145;

/* [Area do estrado] */
// folga de cada lado do bebedouro
margem_lateral = 25;
// folga atras do bebedouro
margem_tras = 20;
// area livre na frente, onde o gato pisa e pinga
avental_frente = 115;

/* [Deck (grade)] */
// espessura das ripas
deck_esp = 4;
// largura da ripa
ripa_larg = 5;
// vao entre ripas (a agua escorre por aqui)
ripa_vao = 6;
// borda solida em volta do deck (precisa acomodar meio bolso)
borda = 10;

/* [Saia (vao sob o deck)] */
// altura livre sob o deck = lamina d'agua maxima
saia_alt = 8;
// espessura da parede da saia
saia_esp = 3;
// aberturas na saia p/ a agua circular entre ladrilhos
dreno_larg = 14;
dreno_alt = 6;
dreno_passo = 26;

/* [Chavetas de uniao] */
// comprimento total; metade crava em cada ladrilho, entao
// chaveta_comp/2 tem que caber na borda solida do deck
chaveta_comp = 16;
chaveta_ponta = 12;
chaveta_cintura = 6.5;
chaveta_esp = 2;
// folga de encaixe (resina praticamente nao encolhe)
folga_encaixe = 0.15;

/* [Cantoneiras de retencao] */
cant_arm = 30;
cant_esp = 6;
cant_alt = 14;
pino_comp = 10;
pino_alt = 5;

/* [Limites da impressora] */
// margem ja descontada do volume real (153,4 x 87)
max_x = 148;
max_y = 82;

/* [Saida] */
// montagem | ladrilho | chaveta | cantoneira | placa_chavetas
peca = "montagem";
// indice do ladrilho a exportar (coluna, linha)
lad_i = 0;
lad_j = 0;

// ------------------- derivados -------------------
grade_l = bebedouro_l + 2 * margem_lateral;
grade_c = bebedouro_c + margem_tras + avental_frente;
alt_total = saia_alt + deck_esp;

cols = ceil(grade_l / max_x);
rows = ceil(grade_c / max_y);
tl = grade_l / cols;   // largura do ladrilho
tc = grade_c / rows;   // comprimento do ladrilho

// vaos do deck
vao_passo = ripa_larg + ripa_vao;
vao_n = floor((tc - 2 * borda + ripa_larg) / vao_passo);
vao_span = vao_n * ripa_vao + (vao_n - 1) * ripa_larg;
vao_y0 = (tc - vao_span) / 2;

eps = 0.01;

// travas de sanidade: se voce mexer nos parametros, isso avisa
assert(tl <= max_x && tc <= max_y,
       "Ladrilho maior que a mesa da impressora");
assert(chaveta_comp / 2 <= borda - 1,
       "Bolso da chaveta invade os vaos: aumente 'borda' ou reduza 'chaveta_comp'");
assert(chaveta_esp + 0.2 < deck_esp - 1,
       "Bolso fundo demais: sem fundo suficiente para apoiar a chaveta");
assert(vao_n >= 1, "Ladrilho pequeno demais para caber um vao");

// =============================================================
//  Ladrilho
// =============================================================

module drenos() {
    nx = max(1, floor(tl / dreno_passo));
    ny = max(1, floor(tc / dreno_passo));
    for (k = [0 : nx - 1])
        translate([(tl / nx) * (k + 0.5) - dreno_larg / 2, -1, -1])
            cube([dreno_larg, tc + 2, dreno_alt + 1]);
    for (k = [0 : ny - 1])
        translate([-1, (tc / ny) * (k + 0.5) - dreno_larg / 2, -1])
            cube([tl + 2, dreno_larg, dreno_alt + 1]);
}

module saia() {
    difference() {
        cube([tl, tc, saia_alt]);
        translate([saia_esp, saia_esp, -1])
            cube([tl - 2 * saia_esp, tc - 2 * saia_esp, saia_alt + 2]);
        drenos();
    }
}

module vaos() {
    for (k = [0 : vao_n - 1])
        translate([borda, vao_y0 + k * vao_passo, saia_alt - 1])
            cube([tl - 2 * borda, ripa_vao, deck_esp + 2]);
}

module deck() {
    difference() {
        translate([0, 0, saia_alt]) cube([tl, tc, deck_esp]);
        vaos();
    }
}

// perfil da chaveta: eixo longo em X, cintura no centro (x = 0)
module chaveta_2d(folga = 0) {
    offset(delta = folga)
        polygon(points = [
            [-chaveta_comp / 2, -chaveta_ponta / 2],
            [-chaveta_comp / 2,  chaveta_ponta / 2],
            [0,                  chaveta_cintura / 2],
            [ chaveta_comp / 2,  chaveta_ponta / 2],
            [ chaveta_comp / 2, -chaveta_ponta / 2],
            [0,                 -chaveta_cintura / 2]
        ]);
}

// Bolsos nas juntas internas. Sao CEGOS: sobra um fundo de
// (deck_esp - bolso_prof) mm para a chaveta apoiar e nao cair.
// A metade do bolso que cai fora do ladrilho e inocua.
bolso_prof = chaveta_esp + 0.2;

module bolsos(i, j) {
    z0 = alt_total - bolso_prof;
    // juntas em X (bordas esquerda/direita) -> chaveta atravessada em X
    for (bx = [[0, i > 0], [tl, i < cols - 1]])
        if (bx[1])
            for (f = [0.3, 0.7])
                translate([bx[0], tc * f, z0])
                    linear_extrude(bolso_prof + 1) chaveta_2d(folga_encaixe / 2);
    // juntas em Y (bordas frente/tras) -> chaveta girada 90 graus
    for (by = [[0, j > 0], [tc, j < rows - 1]])
        if (by[1])
            for (f = [0.3, 0.7])
                translate([tl * f, by[0], z0])
                    rotate([0, 0, 90])
                        linear_extrude(bolso_prof + 1) chaveta_2d(folga_encaixe / 2);
}

module ladrilho(i, j) {
    difference() {
        union() {
            saia();
            deck();
        }
        bolsos(i, j);
    }
}

// =============================================================
//  Chaveta (trava dois ladrilhos vizinhos)
// =============================================================

module chaveta() {
    linear_extrude(chaveta_esp) chaveta_2d(-folga_encaixe / 2);
}

module placa_chavetas(n = 12) {
    cols_p = 4;
    for (k = [0 : n - 1])
        translate([(k % cols_p) * (chaveta_comp + 6),
                   floor(k / cols_p) * (chaveta_ponta + 6), 0])
            chaveta();
}

// =============================================================
//  Cantoneira (cerca o pe do bebedouro; encaixa num vao do deck)
// =============================================================

module cantoneira() {
    pino_larg = ripa_vao - folga_encaixe;
    union() {
        // bracos em L
        cube([cant_arm, cant_esp, cant_alt]);
        cube([cant_esp, cant_arm, cant_alt]);
        // dois pinos no mesmo vao, no braco paralelo a X
        for (px = [cant_esp + 2, cant_esp + 2 + pino_comp + 6])
            translate([px, (cant_esp - pino_larg) / 2, -pino_alt])
                cube([pino_comp, pino_larg, pino_alt + eps]);
    }
}

// =============================================================
//  Montagem (visualizacao)
// =============================================================

module montagem() {
    for (i = [0 : cols - 1], j = [0 : rows - 1])
        translate([i * tl, j * tc, 0]) ladrilho(i, j);

    // bebedouro fantasma
    %translate([(grade_l - bebedouro_l) / 2,
                grade_c - margem_tras - bebedouro_c,
                alt_total])
        cube([bebedouro_l, bebedouro_c, 120]);

    // cantoneiras nos quatro cantos da base
    bx0 = (grade_l - bebedouro_l) / 2 - cant_esp;
    by0 = grade_c - margem_tras - bebedouro_c - cant_esp;
    bx1 = bx0 + bebedouro_l + 2 * cant_esp;
    by1 = by0 + bebedouro_c + 2 * cant_esp;
    for (c = [[bx0, by0, 0], [bx1, by0, 90], [bx1, by1, 180], [bx0, by1, 270]])
        translate([c[0], c[1], alt_total])
            rotate([0, 0, c[2]]) cantoneira();
}

// =============================================================
//  Seletor de saida
// =============================================================

if (peca == "montagem")        montagem();
else if (peca == "ladrilho")   ladrilho(lad_i, lad_j);
else if (peca == "chaveta")    chaveta();
else if (peca == "cantoneira") translate([0, 0, pino_alt]) cantoneira();
else if (peca == "placa_chavetas") placa_chavetas();
else echo("<peca> invalida");

echo(str("grade = ", grade_l, " x ", grade_c, " x ", alt_total, " mm"));
echo(str("ladrilhos = ", cols, " x ", rows, " de ", tl, " x ", tc, " mm"));
echo(str("vaos por ladrilho = ", vao_n, ", borda real = ", vao_y0, " mm"));

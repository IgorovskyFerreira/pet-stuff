// =============================================================
//  Gaveteiro modular para pecas pequenas
//  Impressao: Anycubic Photon Mono 4 (153,4 x 87 x 165 mm)
//
//  Modulo = luva + gaveta. Dois modulos por mesa, lado a lado.
//  Os modulos empilham por pinos nos cantos; a tampa amarra
//  a fileira de cima e fecha o conjunto.
//
//  A gaveta e retida por um ressalto no piso da luva, na boca:
//  para tirar, incline o nariz da gaveta para baixo (o traseiro
//  sobe e passa por cima do ressalto). Sem peca flexionando,
//  que resina nao perdoa.
//
//  Renderizar/exportar: veja exportar.sh
// =============================================================

/* [Modulo] */
// planta do modulo; dois cabem lado a lado na mesa
modulo_larg = 74;   // X
modulo_prof = 78;   // Y (sentido em que a gaveta corre)
modulo_alt = 26;    // Z

/* [Luva] */
parede = 2;
piso_esp = 2;
fundo_esp = 1.5;
// anel de reforco no topo, onde ficam os pinos
moldura_larg = 8;
moldura_alt = 2;
// ressalto na boca que segura a gaveta
batente_alt = 2;
batente_prof = 2.5;

/* [Gaveta] */
// folga de deslize por lado; so da para ser tao apertado
// porque resina nao empena
folga = 0.25;
gav_parede = 1.5;
gav_piso = 1.8;
gav_recuo = 1;
// entalhe frontal que serve de puxador
puxador_larg = 22;
puxador_prof = 7;

/* [Divisorias] */
div_esp = 1.5;
div_folga = 0.3;
div_alt = 18;
nervura_larg = 2.5;
nervura_prof = 2;
// posicoes das ranhuras, em fracao da profundidade interna
div_pos = [0.34, 0.67];

/* [Empilhamento] */
pino_d = 5;
pino_h = 1.5;
pino_folga = 0.3;

/* [Tampa] */
// quantos modulos a tampa cobre lado a lado
tampa_n = 2;
tampa_esp = 2;

/* [Limites da impressora] */
max_x = 148;
max_y = 82;

/* [Saida] */
// montagem | luva | gaveta | divisoria | tampa
peca = "montagem";

// ------------------- derivados -------------------
luva_int_larg = modulo_larg - 2 * parede;
luva_int_prof = modulo_prof - fundo_esp;
zona_topo = modulo_alt - moldura_alt;

gav_larg = luva_int_larg - 2 * folga;
gav_alt = zona_topo - piso_esp - folga;
gav_prof = luva_int_prof - batente_prof - gav_recuo;

gav_int_larg = gav_larg - 2 * gav_parede;
gav_int_prof = gav_prof - 2 * gav_parede;

eps = 0.01;

// travas de sanidade
assert(modulo_larg <= max_x && modulo_prof <= max_y,
       "Modulo maior que a mesa da impressora");
assert(tampa_n * modulo_larg <= max_x,
       "Tampa maior que a mesa: reduza tampa_n");
assert(gav_alt + batente_alt <= zona_topo,
       "Sem altura para a gaveta passar por cima do batente");
assert(div_alt < gav_alt - gav_piso,
       "Divisoria mais alta que a gaveta");
// afastamento do pino em relacao a borda: longe o bastante para que
// o furo no piso nao morda a base da parede lateral
pino_off = max(moldura_larg / 2, parede + (pino_d + pino_folga) / 2 + 0.3);

assert(pino_off + pino_d / 2 <= moldura_larg,
       "Pino nao cabe na moldura: aumente moldura_larg ou reduza pino_d");

function pinos_xy() = [
    [pino_off, pino_off],
    [modulo_larg - pino_off, pino_off],
    [pino_off, modulo_prof - pino_off],
    [modulo_larg - pino_off, modulo_prof - pino_off]
];

// =============================================================
//  Luva
// =============================================================

module moldura_topo() {
    translate([0, 0, zona_topo])
        difference() {
            cube([modulo_larg, modulo_prof, moldura_alt]);
            translate([moldura_larg, moldura_larg, -1])
                cube([modulo_larg - 2 * moldura_larg,
                      modulo_prof - 2 * moldura_larg,
                      moldura_alt + 2]);
        }
}

module luva() {
    difference() {
        union() {
            cube([modulo_larg, modulo_prof, piso_esp]);                    // piso
            cube([parede, modulo_prof, modulo_alt]);                       // lateral esq
            translate([modulo_larg - parede, 0, 0])
                cube([parede, modulo_prof, modulo_alt]);                   // lateral dir
            translate([0, modulo_prof - fundo_esp, 0])
                cube([modulo_larg, fundo_esp, modulo_alt]);                // fundo
            translate([parede, 0, piso_esp])
                cube([luva_int_larg, batente_prof, batente_alt]);          // batente
            moldura_topo();
            for (p = pinos_xy())                                           // pinos
                translate([p[0], p[1], modulo_alt])
                    cylinder(h = pino_h, d = pino_d, $fn = 48);
        }
        // furos que recebem os pinos do modulo de baixo; param exatamente
        // no topo do piso para nao morder o batente
        for (p = pinos_xy())
            translate([p[0], p[1], -1])
                cylinder(h = piso_esp + 1, d = pino_d + pino_folga, $fn = 48);
    }
}

// =============================================================
//  Gaveta
// =============================================================

// pares de nervuras que formam as ranhuras das divisorias
module nervuras() {
    vao = div_esp + div_folga;
    for (f = div_pos) {
        yc = gav_parede + gav_int_prof * f;
        for (dy = [-(vao + nervura_larg) / 2, (vao + nervura_larg) / 2])
            for (x = [gav_parede, gav_larg - gav_parede - nervura_prof])
                translate([x, yc + dy - nervura_larg / 2, gav_piso])
                    cube([nervura_prof, nervura_larg, gav_alt - gav_piso]);
    }
}

module gaveta() {
    difference() {
        union() {
            difference() {
                cube([gav_larg, gav_prof, gav_alt]);
                translate([gav_parede, gav_parede, gav_piso])
                    cube([gav_int_larg, gav_int_prof, gav_alt]);
            }
            nervuras();
        }
        // puxador: entalhe no topo da parede frontal
        translate([(gav_larg - puxador_larg) / 2, -1, gav_alt - puxador_prof])
            cube([puxador_larg, gav_parede + 2, puxador_prof + 1]);
    }
}

// =============================================================
//  Divisoria e tampa
// =============================================================

module divisoria() {
    cube([gav_int_larg - div_folga, div_esp, div_alt]);
}

module tampa() {
    difference() {
        cube([tampa_n * modulo_larg, modulo_prof, tampa_esp]);
        for (m = [0 : tampa_n - 1], p = pinos_xy())
            translate([m * modulo_larg + p[0], p[1], -1])
                cylinder(h = tampa_esp + 2, d = pino_d + pino_folga, $fn = 48);
    }
}

// =============================================================
//  Montagem (visualizacao)
// =============================================================

montagem_cols = 2;
montagem_rows = 3;

module montagem() {
    for (i = [0 : montagem_cols - 1], j = [0 : montagem_rows - 1]) {
        translate([i * modulo_larg, 0, j * modulo_alt]) {
            luva();
            // gavetas em posicoes diferentes so para dar leitura
            aberta = (i + j) % 3 == 0 ? 22 : 0;
            translate([parede + folga, batente_prof + gav_recuo - aberta, piso_esp])
                gaveta();
        }
    }
    translate([0, 0, montagem_rows * modulo_alt]) tampa();
}

// =============================================================
//  Seletor de saida
// =============================================================

if (peca == "montagem")       montagem();
else if (peca == "luva")      luva();
else if (peca == "gaveta")    gaveta();
else if (peca == "divisoria") divisoria();
else if (peca == "tampa")     tampa();
else echo("<peca> invalida");

echo(str("modulo   = ", modulo_larg, " x ", modulo_prof, " x ", modulo_alt, " mm"));
echo(str("gaveta   = ", gav_larg, " x ", gav_prof, " x ", gav_alt, " mm"));
echo(str("util     = ", gav_int_larg, " x ", gav_int_prof, " x ", gav_alt - gav_piso, " mm"));
echo(str("tampa    = ", tampa_n * modulo_larg, " x ", modulo_prof, " mm"));

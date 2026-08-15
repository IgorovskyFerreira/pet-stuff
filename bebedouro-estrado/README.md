# Estrado modular para bebedouro de gatos

Aparador de água para o bebedouro **Pure Drink** (base 145 × 145 mm, altura 120 mm),
fatiado para caber na **Anycubic Photon Mono 4** (mesa de 153,4 × 87 × 165 mm).

![montagem do estrado](montagem.png)

## Como funciona

O estrado **não é a bandeja** — ele é uma grade que fica *dentro* de uma bandeja
rasa comprada pronta. O bebedouro e as patas do gato ficam 12 mm acima do fundo,
a água escorre pelos vãos e fica presa embaixo até você esvaziar.

Isso evita imprimir um reservatório estanque em resina (caro, frágil e difícil de
vedar em peça fatiada), e a bandeja comprada vai na máquina de lavar.

```
   ┌─────────────────────────────┐
   │  ▓▓▓▓  bebedouro  ▓▓▓▓      │  ← cantoneiras travam a base
   ├═════════════════════════════┤  ← deck ripado (vãos de 6 mm)
   │ ~~~~~~ água ~~~~~~~~~~~~~~~ │  ← 8 mm de lâmina sob o deck
   └─────────────────────────────┘  ← bandeja plástica comum
```

## Você vai precisar

| Item | Qtd | Observação |
|---|---|---|
| Bandeja plástica rasa | 1 | ~25 × 32 cm, 3–4 cm de altura (organizador/bandeja de cozinha) |
| `ladrilho_ij.stl` | 8 | 97,5 × 70 × 12 mm cada — um por impressão |
| `placa_chavetas.stl` | 1 | 12 chavetas de travamento (10 usadas + 2 reservas) |
| `cantoneira.stl` | 4 | cerca o pé do bebedouro |
| Pés de silicone/EVA autoadesivos | 4 | sob a bandeja, contra deslizamento |
| Verniz impermeável atóxico | — | **obrigatório com Water Wash** (veja abaixo) |

Área final do estrado: **195 × 280 × 12 mm**. Resina: **~205 ml** (≈ 225 g, uns 22 %
de um frasco de 1 kg).

## Sobre a Water Wash 2.0 Grey

Você só tem essa resina, então vale ser direto: é a categoria de resina **menos
indicada para contato prolongado com água**. Ela é formulada para ser lavável em
água justamente por ser hidrofílica, e mesmo curada tende a absorver água, inchar
e esbranquiçar/amolecer depois de semanas a meses submersa.

O projeto já compensa parte disso — só a base da saia encosta na água, o resto fica
seco. Mas siga estes passos, não são opcionais aqui:

1. **Lavagem**: lave em água e finalize com enxágue em água limpa. Resíduo de resina
   não removido nunca cura direito e fica pegajoso.
2. **Secagem total** antes de curar. Água na superfície deixa manchas moles.
3. **Pós-cura pesada**: 20–30 min por face. Curar com a peça **submersa em água limpa**
   ajuda bastante (a água bloqueia a inibição por oxigênio e a superfície cura de
   verdade, sem ficar grudenta). Depois seque bem.
4. **Vedação**: 2–3 demãos de verniz impermeável atóxico (poliuretano base d'água ou
   verniz acrílico). Deixe curar e arejar **72 h** antes de o gato chegar perto.
5. **Esvazie a bandeja a cada 2–3 dias.** Menos tempo submerso = mais vida útil.

Mesmo assim, trate como peça de consumo. A vantagem do design modular é que, se um
ladrilho degradar, você reimprime **só ele** (~23 ml) em vez da peça toda.

> **Descarte**: a água de lavagem com resina não curada é tóxica para a vida aquática
> — **não jogue na pia**. Deixe no sol até curar e decantar, filtre e descarte o
> sólido no lixo comum.

Se um dia tiver acesso a uma FDM, reimprima em **PETG**: mesa maior, peça flexível
em vez de quebradiça, sem necessidade de verniz e mais barato. O `.scad` é o mesmo.

## Impressão

- **Orientação**: incline **15–20°** e apoie a saia com suportes médios. Não imprima
  deitado direto na mesa — a seção de 97 × 70 mm gera uma força de sucção enorme a
  cada camada e castiga a FEP e o LCD.
- **Camada**: 0,05 mm.
- **Exposição**: comece em 2,0–2,5 s (normal) e 25–30 s (base, 4–6 camadas), e **rode um
  teste de exposição** antes dos 8 ladrilhos. A Anycubic não publica parâmetros da
  Water Wash 2.0 para a Mono 4 especificamente; consulte a
  [tabela oficial de resinas](https://wiki.anycubic.com/en/filament-and-resin/resin-settings)
  e ajuste. Subexposto, as ripas de 5 mm quebram no primeiro pisão.
- **Tempo**: ~12 mm de altura por ladrilho, algo entre 15 e 25 min cada.
- Imprima **um ladrilho por vez** (só cabe um na mesa). Chavetas e cantoneiras podem
  dividir uma mesa.

## Montagem

1. Encaixe os ladrilhos lado a lado na disposição **2 colunas × 4 linhas**.
   O nome do arquivo é `ladrilho_<coluna><linha>.stl`, com a linha 0 na frente
   (lado do avental, onde o gato pisa) e a linha 3 atrás.
2. Em cada junta há dois bolsos em forma de gravata-borboleta. Encaixe uma **chaveta**
   em cada um, pressionando para baixo — ela trava os dois ladrilhos e fica no nível
   do deck. São bolsos cegos, a chaveta não atravessa.
   - Se ficar frouxa: aumente `folga_encaixe` para 0.1 e reimprima as chavetas.
   - Se não entrar: aumente para 0.25.
3. Ponha o conjunto na bandeja e o bebedouro no fundo (parte de trás), centralizado.
4. Encaixe as **4 cantoneiras** nos cantos da base do bebedouro. Os dois pinos de cada
   uma entram no mesmo vão do deck. Elas impedem que o bebedouro escorregue.
5. Cole os pés de silicone sob a bandeja.

## Ajustando as medidas

Tudo é paramétrico. Abra o `estrado.scad`, mude os valores do topo e reexporte —
o fatiamento em ladrilhos se recalcula sozinho a partir do volume da impressora.

| Parâmetro | Padrão | O que faz |
|---|---|---|
| `bebedouro_l` / `bebedouro_c` | 145 | base do bebedouro |
| `avental_frente` | 115 | área na frente onde o gato pisa |
| `margem_lateral` / `margem_tras` | 25 / 20 | folga em volta do bebedouro |
| `ripa_vao` | 6 | vão entre ripas |
| `saia_alt` | 8 | lâmina d'água máxima sob o deck |
| `max_x` / `max_y` | 148 / 82 | mesa útil (já com margem) |

Há `assert()` nos pontos críticos: se um ladrilho passar do tamanho da mesa ou o
bolso da chaveta invadir os vãos, o OpenSCAD para com a mensagem em vez de gerar
uma peça quebrada.

**Variante econômica** — 6 ladrilhos em vez de 8 e ~165 ml de resina, com avental
menor e vãos mais largos:

```bash
openscad -o eco.stl -D 'avental_frente=80' -D 'ripa_vao=8' -D 'ripa_larg=4' estrado.scad
```

## Gerando os STLs

```bash
./exportar.sh        # gera tudo em ./stl
```

Ou individualmente:

```bash
openscad -o ladrilho_01.stl -D 'peca="ladrilho"' -D lad_i=0 -D lad_j=1 estrado.scad
openscad -o cantoneira.stl  -D 'peca="cantoneira"' estrado.scad
```

Abrir o `estrado.scad` sem parâmetros mostra a **montagem completa** com o bebedouro
fantasma, para conferência visual.

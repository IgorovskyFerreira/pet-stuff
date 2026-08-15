# Gaveteiro modular para peças pequenas

Sistema de gavetas dimensionado para a **Anycubic Photon Mono 4** (mesa de
153,4 × 87 × 165 mm), na escala em que resina realmente compensa: parafusos,
componentes eletrônicos, contas, tintas de miniatura, remédios.

![montagem do gaveteiro](montagem.png)

**Módulo = luva + gaveta.** Dois módulos cabem lado a lado na mesa. Os módulos
empilham por pinos nos cantos e a tampa fecha e amarra a fileira de cima. Para
crescer o gaveteiro você imprime mais módulos, sem reimprimir nada.

| Medida | Valor |
|---|---|
| Módulo | 74 × 78 × 26 mm |
| Gaveta (externo) | 69,5 × 73 × 21,75 mm |
| **Espaço útil por gaveta** | **66,5 × 70 × 20 mm** |
| Folga de deslize | 0,25 mm por lado |
| Tampa (2 módulos) | 148 × 78 × 2 mm |

## Peças

| Arquivo | Qtd por gaveta | Resina |
|---|---|---|
| `luva.stl` | 1 | 25,4 ml |
| `gaveta.stl` | 1 | 18,1 ml |
| `divisoria.stl` | 0 a 2 | 1,8 ml cada |
| `tampa.stl` | 1 por kit | 22,7 ml |

**Módulo completo: ~43 ml.** Um kit de 6 gavetas com divisórias e tampa dá
**~294 ml** — perto de um terço de um frasco de 1 kg. Não é barato; é o preço de
ter gaveta que desliza macia sem empeno.

## Por que resina ganha aqui

A folga de 0,25 mm por lado é o ponto. Resina não empena nem tem retração de
canto, então essa folga funciona de verdade e a gaveta corre macia. Em FDM você
precisaria de 0,4–0,5 mm e ainda assim algumas gavetas emperrariam conforme a
peça entortasse.

O outro ganho são as divisórias de 1,5 mm, que encaixam em ranhuras formadas por
pares de nervuras nas laterais da gaveta. Nessa espessura elas seriam frágeis ou
impossíveis em FDM.

## Impressão

**A orientação da gaveta é o detalhe que decide tudo.** Imprima com a **boca
virada para baixo**, inclinada ~30°. A impressora constrói de cabeça para baixo:
se a boca ficar para cima, a cavidade vira um copo cheio de resina e gera uma
sucção enorme a cada camada — é assim que se descola peça e se mata FEP. Boca
para baixo, ela drena sozinha, e os suportes ficam na face externa do fundo, onde
a marca não aparece.

- **Luva**: tubo aberto nas duas pontas, drena em qualquer inclinação. 30° e
  suportes na aresta inferior.
- **Tampa**: nunca deitada na mesa — os 148 × 78 mm de seção geram sucção brutal.
  Incline 45°.
- **Duas peças por mesa**: dois módulos lado a lado dão 148 mm em X e cabem
  inclinados em Y. Um kit de 6 gavetas sai em 7 impressões (3 mesas de luvas,
  3 de gavetas, 1 de tampa), algo em torno de 6 h no total.
- **Camada** 0,05 mm. Rode um teste de exposição antes: subexposto, as paredes de
  1,5 mm da gaveta racham no primeiro uso.

## Montagem

1. **Empilhe** os módulos: os pinos de ⌀5 do topo entram nos furos do piso do
   módulo de cima. Monte cada fileira lado a lado **antes** de empilhar a
   próxima.
2. **Tampa** por cima da última fileira, encaixando nos pinos.
3. **Divisórias**: deslize de cima para baixo entre os pares de nervuras. Há duas
   posições por gaveta — use nenhuma, uma ou as duas.
4. **Colocar e tirar a gaveta**: há um ressalto de 2 mm no piso da luva, na boca,
   que impede a gaveta de sair sozinha. Para tirar, **incline o nariz da gaveta
   para baixo** — o traseiro sobe e passa por cima do ressalto. Para colocar, o
   mesmo movimento ao contrário.

   Esse é o único jeito honesto de fazer batente em resina. O batente que "clica"
   flexionando, comum em FDM, aqui simplesmente lasca.

5. Se a gaveta ficar dura: aumente `folga` para 0,3 e reimprima a gaveta. Se ficar
   frouxa: 0,2.

## Ajustando

Tudo é paramétrico. Abra o `gaveteiro.scad`, mude os valores do topo e reexporte.

| Parâmetro | Padrão | O que faz |
|---|---|---|
| `modulo_larg` / `modulo_prof` / `modulo_alt` | 74 / 78 / 26 | planta e altura do módulo |
| `folga` | 0,25 | folga de deslize por lado |
| `div_pos` | `[0.34, 0.67]` | onde ficam as ranhuras das divisórias |
| `puxador_larg` / `puxador_prof` | 22 / 7 | entalhe frontal que serve de puxador |
| `tampa_n` | 2 | quantos módulos a tampa cobre |
| `max_x` / `max_y` | 148 / 82 | mesa útil (já com margem) |

Gavetas mais fundas para peças maiores: suba `modulo_alt` para 34 e o espaço útil
vai para 28 mm de altura, ao custo de ~5 ml por módulo.

Há `assert()` nos pontos críticos — módulo maior que a mesa, gaveta sem altura
para passar o batente, pino que não cabe na moldura. O OpenSCAD para com a
mensagem em vez de gerar peça quebrada.

## Sobre a resina

Com a **Water Wash 2.0** isso funciona bem: é peça seca, sem carga e sem impacto,
que é exatamente onde essa resina se comporta. Pós-cura completa (15–20 min por
face) e não precisa de verniz, já que não há contato com água nem com o pet.

O que evitar: guardar aqui qualquer coisa que o gato vá comer ou lamber — a
resina não é food safe, curada ou não.

## Gerando os STLs

```bash
./exportar.sh        # gera tudo em ./stl
```

Ou individualmente:

```bash
openscad -o gaveta.stl -D 'peca="gaveta"' gaveteiro.scad
openscad -o tampa.stl  -D 'peca="tampa"' -D tampa_n=2 gaveteiro.scad
```

Abrir o `gaveteiro.scad` sem parâmetros mostra a **montagem de 2 × 3 módulos**
com a tampa, para conferência visual.

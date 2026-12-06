#metadata((title: "RC alçak geçiren filtre", weight: 3, summary: "Kesim frekansı ve zamana göre dolum.", tags: ("filtre", "kondansatör"), toc: true))<frontmatter>

= Kesim frekansı

$ f_c = 1 / (2 pi R C) $

#let fc(r, c) = 1 / (2 * calc.pi * r * c)
#table(
  columns: 3,
  align: (right, right, right),
  table.header[R][C][$f_c$],
  ..((1000, 100e-9), (10000, 100e-9), (1000, 1e-6), (10000, 1e-6), (4700, 10e-9)).map(((r, c)) => (
    [#r Ω],
    [#calc.round(c * 1e9) nF],
    [#calc.round(fc(r, c), digits: 1) Hz],
  )).flatten()
)

= Dolum

Kondansatör adım girişte üstel olarak dolar:

$ V_C (t) = V_0 (1 - e^(-t / tau)), quad tau = R C $

#table(
  columns: 2,
  align: (left, right),
  table.header[Süre][Dolum],
  ..(1, 2, 3, 4, 5).map(k => ([#k τ], [%#calc.round((1 - calc.exp(-k)) * 100, digits: 1)])).flatten()
)

Beş zaman sabitinde kondansatör pratikte doludur.

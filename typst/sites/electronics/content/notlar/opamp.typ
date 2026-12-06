#metadata((title: "Op-amp kazancı", weight: 5, summary: "Evirmeyen ve eviren yükselteç.", tags: ("op-amp", "yükselteç")))<frontmatter>

= Evirmeyen

$ A_v = 1 + R_f / R_g $

= Eviren

$ A_v = - R_f / R_"in" $

= Desibel

$ A_"dB" = 20 log_10 abs(A_v) $

#table(
  columns: 2,
  align: (right, right),
  table.header[$A_v$][dB],
  ..(1, 2, 10, 100, 1000).map(a => ([#a], [#calc.round(20 * calc.log(a), digits: 1)])).flatten()
)

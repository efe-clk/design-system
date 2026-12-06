#metadata((title: "LED ön direnci", weight: 4, summary: "Doğru akım için doğru direnç.", tags: ("led", "direnç")))<frontmatter>

$ R = (V_"kaynak" - V_f) / I_f $

#let row(name, vf, i) = {
  let r = (5 - vf) / (i / 1000)
  ([#name], [#vf V], [#i mA], [#calc.round(r) Ω])
}
#table(
  columns: 4,
  align: (left, right, right, right),
  table.header[LED][$V_f$][$I_f$][$R$ (5 V)],
  ..row("Kırmızı", 2.0, 15),
  ..row("Turuncu", 2.1, 15),
  ..row("Yeşil", 3.0, 10),
  ..row("Mavi", 3.2, 10),
  ..row("Beyaz", 3.2, 15),
)

Hesaplanan değere en yakın *büyük* standart direnç seçilir.

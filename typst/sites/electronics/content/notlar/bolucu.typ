#import "@tfw/web:0.1.0": class, as-svg

#metadata((title: "Gerilim bölücü", weight: 2, summary: "İki dirençle bir gerilimi küçültmek.", tags: ("temel", "direnç")))<frontmatter>

#let c = rgb("#A1A1AA")
#let a = rgb("#A78BFA")
#as-svg(alt: "İki direnç seri bağlı; çıkış ortadaki düğümden alınıyor")[
  #box(width: 260pt, height: 150pt, {
    set text(fill: c, size: 9pt)
    place(dx: 20pt, dy: 10pt, text(fill: a)[$V_"in"$])
    place(line(start: (40pt, 30pt), end: (130pt, 30pt), stroke: 1.5pt + c))
    place(dx: 120pt, dy: 30pt, rect(width: 20pt, height: 36pt, stroke: 1.5pt + a, radius: 2pt))
    place(dx: 146pt, dy: 40pt)[$R_1$]
    place(line(start: (130pt, 66pt), end: (130pt, 84pt), stroke: 1.5pt + c))
    place(line(start: (130pt, 75pt), end: (220pt, 75pt), stroke: 1.5pt + c))
    place(dx: 196pt, dy: 58pt, text(fill: rgb("#FDBA74"))[$V_"out"$])
    place(dx: 120pt, dy: 84pt, rect(width: 20pt, height: 36pt, stroke: 1.5pt + a, radius: 2pt))
    place(dx: 146pt, dy: 94pt)[$R_2$]
    place(line(start: (130pt, 120pt), end: (130pt, 136pt), stroke: 1.5pt + c))
    place(line(start: (116pt, 136pt), end: (144pt, 136pt), stroke: 1.5pt + c))
    place(line(start: (122pt, 141pt), end: (138pt, 141pt), stroke: 1.5pt + c))
  })
]

$ V_"out" = V_"in" dot R_2 / (R_1 + R_2) $

= 12 V'tan 5 V'a

$R_2 = 10 "kΩ"$ seçilirse:

$ R_1 = R_2 (V_"in" / V_"out" - 1) = 10 dot (12 / 5 - 1) = 14 "kΩ" $

#class("warning")[Bölücü yük beslemek için değil, ölçüm içindir. Çıkışa bağlanan her yük $R_2$ ile paralel girer ve gerilimi düşürür.]

#metadata((title: "Ohm yasası ve güç", weight: 1, summary: "Gerilim, akım, direnç ve harcanan güç.", tags: ("temel",)))<frontmatter>

Bir dirençten geçen akım, uçlarındaki gerilimle doğru, direnciyle ters orantılıdır:

$ I = V / R $ <ohm>

Direncin ısı olarak harcadığı güç:

$ P = V I = I^2 R = V^2 / R $

= 5 V'ta direnç ve güç

#let v = 5.0
#table(
  columns: 3,
  align: (left, right, right),
  table.header[Direnç][Akım][Güç],
  ..(100, 220, 330, 470, 1000, 4700).map(r => (
    [#r Ω],
    [#calc.round(v / r * 1000, digits: 2) mA],
    [#calc.round(v * v / r * 1000, digits: 1) mW],
  )).flatten()
)

Çeyrek watt (250 mW) bir direnç 5 V'ta en az $R = V^2 / P = 100 Ω$ olmalı.

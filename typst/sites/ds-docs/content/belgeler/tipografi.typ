#metadata((title: "Tipografi", weight: 3, summary: "Tek yazı ailesi, dokuz boyut, iki kalınlık.", toc: true))<frontmatter>

= Ölçek

#table(
  columns: 4,
  table.header[Rol][Boyut][Kalınlık][Satır],
  [Sayfa başlığı], [48], [600], [1.2],
  [Bölüm başlığı], [24], [600], [1.2],
  [Alt başlık], [18], [500], [1.5],
  [Gövde], [16], [400], [1.7],
  [Arayüz], [14], [400 / 500], [1.5],
  [Etiket], [12], [500], [1.5],
)

= Örnekler

#text(size: 2em, weight: 600)[Sayfa başlığı]

#text(size: 1.5em, weight: 600)[Bölüm başlığı]

Pijamalı hasta yağız şoföre çabucak güvendi. Gövde metni 16 piksel, satır yüksekliği 1,7.

#text(size: 0.875em, fill: rgb("#A1A1AA"))[Arayüz metni: menüler, butonlar, açıklamalar.]

= Kurallar

+ Başlıklarda harf aralığı `-0.02em`.
+ Uzun metinde satır genişliği en fazla 720 piksel.
+ Tablolardaki sayılar `tabular-nums` ile hizalanır.

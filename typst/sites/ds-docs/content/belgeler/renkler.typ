#import "@tfw/web:0.1.0": class

#metadata((title: "Renkler", weight: 2, summary: "Ham renkler, anlamlı isimler ve hangisinin nerede kullanıldığı.", toc: true))<frontmatter>

= Gri tonlar

#grid(columns: 4, gutter: 8pt,
  [#html.elem("div", attrs: (class: "swatch", style: "background: #0A0A0A"))[] `black` \ #text(fill: rgb("#A1A1AA"))[\#0A0A0A]],
  [#html.elem("div", attrs: (class: "swatch", style: "background: #111113"))[] `gray.950` \ #text(fill: rgb("#A1A1AA"))[\#111113]],
  [#html.elem("div", attrs: (class: "swatch", style: "background: #18181B"))[] `gray.900` \ #text(fill: rgb("#A1A1AA"))[\#18181B]],
  [#html.elem("div", attrs: (class: "swatch", style: "background: #1F1F23"))[] `gray.850` \ #text(fill: rgb("#A1A1AA"))[\#1F1F23]],
  [#html.elem("div", attrs: (class: "swatch", style: "background: #27272A"))[] `gray.800` \ #text(fill: rgb("#A1A1AA"))[\#27272A]],
  [#html.elem("div", attrs: (class: "swatch", style: "background: #3F3F46"))[] `gray.700` \ #text(fill: rgb("#A1A1AA"))[\#3F3F46]],
  [#html.elem("div", attrs: (class: "swatch", style: "background: #A1A1AA"))[] `gray.400` \ #text(fill: rgb("#A1A1AA"))[\#A1A1AA]],
  [#html.elem("div", attrs: (class: "swatch", style: "background: #EDEDED"))[] `gray.100` \ #text(fill: rgb("#A1A1AA"))[\#EDEDED]])

= Vurgular

#grid(columns: 4, gutter: 8pt,
  [#html.elem("div", attrs: (class: "swatch", style: "background: #6D28D9"))[] `purple.700` \ #text(fill: rgb("#A1A1AA"))[\#6D28D9]],
  [#html.elem("div", attrs: (class: "swatch", style: "background: #7C3AED"))[] `purple.600` \ #text(fill: rgb("#A1A1AA"))[\#7C3AED]],
  [#html.elem("div", attrs: (class: "swatch", style: "background: #8B5CF6"))[] `purple.500` \ #text(fill: rgb("#A1A1AA"))[\#8B5CF6]],
  [#html.elem("div", attrs: (class: "swatch", style: "background: #A78BFA"))[] `purple.400` \ #text(fill: rgb("#A1A1AA"))[\#A78BFA]],
  [#html.elem("div", attrs: (class: "swatch", style: "background: #EA580C"))[] `orange.600` \ #text(fill: rgb("#A1A1AA"))[\#EA580C]],
  [#html.elem("div", attrs: (class: "swatch", style: "background: #F97316"))[] `orange.500` \ #text(fill: rgb("#A1A1AA"))[\#F97316]],
  [#html.elem("div", attrs: (class: "swatch", style: "background: #FDBA74"))[] `orange.300` \ #text(fill: rgb("#A1A1AA"))[\#FDBA74]],
  [#html.elem("div", attrs: (class: "swatch", style: "background: #2E1065"))[] `purple.950` \ #text(fill: rgb("#A1A1AA"))[\#2E1065]])

= Anlamlı isimler

Kodda ham renk yazılmaz; her zaman anlamlı isim kullanılır.

#table(
  columns: 3,
  table.header[İsim][Değer][Kullanım],
  [`semantic.bg`], [`color.black`], [Sayfa zemini],
  [`semantic.surface`], [`color.gray.900`], [Kartlar, paneller],
  [`semantic.text`], [`color.gray.100`], [Ana metin],
  [`semantic.text-muted`], [`color.gray.400`], [Açıklamalar],
  [`semantic.accent`], [`color.purple.600`], [Ana buton],
  [`semantic.link`], [`color.purple.400`], [Bağlantı, odak],
  [`semantic.accent-2`], [`color.orange.500`], [Dikkat],
)

#class("warning")[`accent` (`#7C3AED`) siyah zeminde metin rengi olarak kullanılmaz; kontrastı düşük. Metinde `link` (`#A78BFA`) kullanılır.]

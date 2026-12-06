#metadata((title: "Hareket", weight: 5, summary: "Süreler, eğriler ve hareketin kuralları.", toc: true))<frontmatter>

= Süreler

#table(
  columns: 3,
  table.header[Ad][Süre][Ne için],
  [`instant`], [80 ms], [Buton basma],
  [`fast`], [150 ms], [Hover, renk],
  [`base`], [240 ms], [Menü, popover],
  [`slow`], [360 ms], [Panel, modal],
  [`page`], [480 ms], [Sayfa geçişi],
)

= Yaylanma eğrisi

Menüler ve modallar hafifçe taşarak yerine oturur. Eğrinin ikinci kontrol noktası 1'in üstündedir:

$ B(t) = 3(1-t)^2 t dot 0.34 + 3(1-t) t^2 dot 1.56 + t^3 $

= Kurallar

+ Yalnızca `transform` ve `opacity` canlanır.
+ Çıkış girişten hızlıdır: girişin %70'i.
+ "Hareketi azalt" açıksa bütün hareket durur.

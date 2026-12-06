#import "@tfw/web:0.1.0": class

#metadata((title: "Bileşenler", weight: 4, summary: "Buton, kart, input ve etiket: ölçüler ve durumlar.", toc: true))<frontmatter>

= Butonlar

#html.elem("p", attrs: (class: "hero-actions"))[#html.elem("a", attrs: (class: "btn btn-primary", href: "#butonlar"))[Proje oluştur] #html.elem("a", attrs: (class: "btn btn-secondary", href: "#butonlar"))[İptal]]

#table(
  columns: 4,
  table.header[Tür][Zemin][Kenarlık][Ne zaman],
  [Ana], [`accent`], [yok], [Ekrandaki tek asıl eylem],
  [İkincil], [şeffaf], [`border-strong`], [Diğer eylemler],
  [Hayalet], [şeffaf], [yok], [Araç çubukları],
  [Tehlike], [`danger`], [yok], [Geri alınamaz eylemler],
)

- Yükseklik 36 px (küçük 32, büyük 44), köşe 8 px.
- Üzerine gelince 1 px yükselir; basınca `scale(0.97)`.

= Etiketler

#html.elem("p")[#html.elem("span", attrs: (class: "badge dot"))[Yayında] #html.elem("span", attrs: (class: "badge"))[Beta]]

Turuncu etiketler durum bildirir; mor olanı yalnızca "seçili" ve "aktif" içindir.

= Kartlar

#class("cards")[#grid(columns: 2,
  [*Tıklanabilir kart* \ Üzerine gelince zemin açılır, 2 px yükselir.],
  [*Bilgi kartı* \ Hareket yok, yalnızca içerik.],
)]

Kart içinde kart olmaz.

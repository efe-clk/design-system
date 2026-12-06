#import "@tfw/web:0.1.0": class

#metadata((title: "Apeiron", date: datetime(year: 2026, month: 11, day: 20), summary: "Sürümleme, arşiv, yedek ve senkronu tek çekirdekte toplayan veri yönetim motoru.", categories: "Yazılım", tags: ("rust", "git", "cli"), durum: "Tamamlandı"))<frontmatter>

#class("badge dot", inline: true)[Tamamlandı]

#table(
  columns: 2,
  table.header[Özellik][Değer],
  [Dil], [Rust],
  [Arayüz], [Komut satırı],
  [Uyum], [Git depoları],
  [Lisans], [MIT / Apache-2.0],
)

= Neden

Yedek, senkron ve sürümleme için üç ayrı araç kullanıyordum. Apeiron üçünü tek bir veri modelinde topluyor.

= Mimari

+ İçerik adresli nesne deposu (BLAKE3 özetleri).
+ Anlık görüntüler arası fark, Git'in ağaç modeline uyumlu.
+ Senkron, iki yönlü ve çakışmayı kayıt altına alarak.

```sh
apeiron init
apeiron snap -m "ilk"
apeiron sync
```

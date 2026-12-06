#import "@tfw/web:0.1.0": class

#metadata((title: "OSIRIS", date: datetime(year: 2026, month: 10, day: 16), summary: "Kendi sunucunda çalışan açık kaynak OSINT platformu.", categories: "Web", tags: ("self-host", "osint", "docker"), durum: "Yayında"))<frontmatter>

#class("badge dot", inline: true)[Yayında]

#table(
  columns: 2,
  table.header[Özellik][Değer],
  [Kurulum], [Docker Compose],
  [Veri], [Kendi sunucunda],
  [Durum], [Rust'a taşınması düşünülüyor],
)

= Amaç

Açık kaynak istihbarat araçlarını tek arayüzde, verinin dışarı çıkmadığı bir kurulumda toplamak.

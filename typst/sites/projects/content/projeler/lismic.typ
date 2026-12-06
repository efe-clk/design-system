#import "@tfw/web:0.1.0": class

#metadata((title: "Lismic", date: datetime(year: 2026, month: 11, day: 29), summary: "Android telefonun mikrofonunu Linux'ta gerçek bir ses giriş aygıtı olarak kullanmak.", categories: "Yazılım", tags: ("rust", "android", "pipewire"), durum: "Yayında"))<frontmatter>

#class("badge dot", inline: true)[Yayında]

#table(
  columns: 2,
  table.header[Özellik][Değer],
  [Masaüstü], [Rust, PipeWire],
  [Telefon], [Kotlin],
  [Kodlama], [Opus],
  [Bağlantı], [Kendi sunucu üzerinden],
)

= Nasıl çalışır

Telefon sesi Opus ile kodlayıp sunucuya gönderir; masaüstü istemcisi PipeWire'da sanal bir kaynak aygıtı açar ve sesi oraya yazar. İki cihazın aynı ağda olması gerekmez.

#class("note")[Gecikme çoğunlukla ağa bağlı; yerel ağda 30 ms civarı.]

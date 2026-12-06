#import "@tfw/web:0.1.0": class

#metadata((title: "STM32 emülatörü", date: datetime(year: 2026, month: 9, day: 28), summary: "Sanal portlarla emüle edilen kartı bilgisayara fiziksel olarak bağlıymış gibi gösteren emülatör.", categories: "Donanım", tags: ("stm32", "rust", "gömülü"), durum: "Fikir"))<frontmatter>

#class("badge dot", inline: true)[Fikir]

#table(
  columns: 2,
  table.header[Özellik][Değer],
  [Hedef], [STM32 serisi],
  [Arayüz], [Grafik],
  [Özellik], [Sanal USB/seri portlar],
)

= Fikir

Kart elde olmadan firmware geliştirmek; işletim sistemi emüle edilen kartı gerçek bir aygıt gibi görür.

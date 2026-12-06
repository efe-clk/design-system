#import "@tfw/web:0.1.0": class

#metadata((
  title: "Coolify'ı Cloudflare Tunnel arkasına almak",
  date: datetime(year: 2026, month: 11, day: 28),
  summary: "Ev sunucusunda port açmadan, alan adıyla ve HTTPS ile yayın.",
  tags: ("sunucu", "coolify", "cloudflare"),
  categories: "Sunucu",
))<frontmatter>

Modemde port açmak istemiyordum. Cloudflare Tunnel sunucudan dışarıya bir bağlantı açıyor ve trafik o bağlantıdan geliyor.

= Adımlar

+ Cloudflare panelinde bir tünel oluştur, jetonu kopyala.
+ Coolify'da `cloudflared` servisini o jetonla başlat.
+ Her uygulama için tünelde bir genel ad tanımla.

#quote(block: true, attribution: [kendime not])[Önce bir uygulamayı uçtan uca çalıştır, sonra çoğalt.]

#class("warning")[Tünel arkasında Coolify'ın kendi Let's Encrypt sertifikası gerekmez; HTTPS'i Cloudflare sonlandırır.]

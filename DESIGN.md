# Görsel Dil Rehberi

Tüm projeler için ortak bir kimlik; her proje için ayrı bir karakter.

Kurallar üç katmanda:

| Katman | Ne kapsar | Nasıl uygulanır |
|---|---|---|
| **1. Sabit** | Kimlik: zemin, mor ve turuncunun görevi, font, erişilebilirlik | Her projede aynen. Değiştirmek için bu belge değişir. |
| **2. Esnek** | Varsayılanlar: boşluk, köşe, bileşen ölçüleri, süreler | Önce bunlar denenir. Gerekçesi varsa değiştirilir. |
| **3. Serbest** | İfade: yerleşim, illüstrasyon, açılış görseli, imza öğesi | Projeye göre özgürce. Ham değer serbest. |

Değerler `tokens.json` dosyasında, CSS karşılıkları `build/tokens.css` içinde.

---

## 1. Sabit katman: kimlik

Bu beş kural her projede aynı kalır. Bir site bunlara uyuyorsa, ne kadar farklı görünürse görünsün "bizim" sitemizdir.

1. **Koyu zemin.** Sayfa zemini `semantic.bg` (#0A0A0A) ya da ona çok yakın bir koyu ton. Açık tema yok.
2. **Mor tıklanır, turuncu dikkat çeker.** Ana eylemler, bağlantılar, seçili öğeler ve odak halkası mor. Durum, yenilik, uyarı ve önemli sayılar turuncu. Turuncu bir eylemin ana rengi olmaz.
3. **Inter.** Metin ve arayüz Inter, kod JetBrains Mono. Başlıklarda ağırlık ve harf aralığıyla oynamak serbest; aile değişmez.
4. **Okunur.** Gövde metni zemine karşı en az 4.5:1 kontrast. Siyah zeminde mor metin için `purple.400` ve üstü kullanılır; `purple.600` metin olmaz.
5. **Hareket isteğe saygılı.** `prefers-reduced-motion` açıksa büyük hareketler durur.

---

## 2. Esnek katman: varsayılanlar

Bunlar iyi başlangıç noktaları. Bir proje başka bir şeye ihtiyaç duyuyorsa değiştirilir; tek şart, değişikliğin bir nedeni olması.

### Boşluk ve ölçüler
- Boşluk ölçeği 4'ün katları: `space.1` (4) … `space.16` (64). Ölçek dışı bir değer gerekiyorsa kullanılır.
- Kontrol yüksekliği 36 px (32 / 44). Bir kiosk ekranında 56, yoğun bir panelde 28 olabilir.
- Köşeler 8 px küçük öğelerde, 12 px kartlarda. Keskin (0–4 px) ya da tam yuvarlak bir proje karakteri de olabilir.

### Bileşenler
| Bileşen | Varsayılan |
|---|---|
| Ana buton | `accent` zemin, beyaz metin, 8 px köşe |
| İkincil buton | şeffaf, `border-strong` kenarlık |
| Kart | `surface` zemin, 1 px `border`, 12 px köşe, 24 px iç boşluk |
| Input | `bg-raised` zemin, odakta mor kenarlık ve parıltı |
| Etiket | turuncu ton zemin (`accent-2-tint`), tam yuvarlak |

Bir ekranda genellikle **bir** ana mor eylem öne çıkar. Bir panelde ya da araç çubuğunda birden fazlası gerekiyorsa sorun değil; amaç, kullanıcının neye basacağını hemen görmesi.

### Tipografi
| Rol | Varsayılan |
|---|---|
| Gövde | 16 px, satır 1.7 |
| Arayüz | 14 px |
| Bölüm başlığı | 24 px, 600 |
| Sayfa başlığı | 48 px, 600 |
| Görsel başlık | 64–88 px (`6xl`, `7xl`), harf aralığı `letter-spacing.display` |

Uzun metinde satır en fazla ~720 px.

### Hareket
| Süre | Varsayılan kullanım |
|---|---|
| `instant` 80 ms | Basma |
| `fast` 150 ms | Hover, renk |
| `base` 240 ms | Menü, popover |
| `slow` 360 ms | Panel, modal |
| `page` 480 ms | Sayfa ve bölüm girişi |

Eğriler: `standard`, `enter`, `exit`, `spring`. Çıkış girişten hızlı olur. Açılış sahneleri, kaydırmaya bağlı anlatımlar ve oyunlaştırılmış etkileşimler bu sürelerin dışına çıkabilir.

### Gölge ve derinlik
Koyu zeminde derinlik önce tonla kurulur: `bg` → `bg-raised` → `surface` → `surface-hover`. Havada duran öğeler (`shadow.md`, `shadow.lg`) gölge alır.

---

## 3. Serbest katman: ifade

Burada kural yok, yön var. Her proje en az **bir özgün fikir** taşır: onu aynı görsel dildeki diğer sitelerden ayıran bir şey.

### Serbest olanlar
- **Yerleşim:** ızgara, asimetri, tam genişlik bantlar, yatay kaydırma, yapışkan bölümler, tek ekranlık sahneler.
- **İllüstrasyon:** SVG, canvas, WebGL, ASCII, izometrik çizim. Ham renk ve ham ölçü serbest.
- **Renk ifadesi:** Mor ve turuncunun bütün tonları (`50`–`950`), `expressive.gradient.*`, ışık efektleri (`expressive.glow.purple`).
- **Yardımcı renkler:** `cyan`, `rose`, `lime`. Yalnızca illüstrasyon, grafik ve süs için; arayüz rolü almazlar.
- **Grafikler:** `expressive.dataviz.1`–`6` sırasıyla.
- **Doku:** ızgara çizgileri, nokta desenleri, devre kartı hatları, tarama çizgileri, ince gürültü.
- **Tipografik oyun:** devasa başlıklar, monospace etiketler, sayıları öne çıkarmak.

### Kimliğe yakışan fikirler
Bunlar zorunlu değil; ilham için:
- Devre kartı hatları ve lehim noktaları olarak çizilmiş bağlantılar
- Terminal çıktısı gibi akan metin, yanıp sönen imleç
- İzometrik katmanlar, patlatılmış montaj çizimleri
- Karanlıkta yanan LED gibi mor ve turuncu ışıklar
- Osiloskop dalgaları, sinyal çizgileri
- Teknik çizim kenar notları, ölçü okları

### Kaçınılacaklar
- Her bölümü aynı kart ızgarasıyla çözmek
- İçerikten bağımsız, her siteye yapıştırılabilecek bir açılış
- Mor-turuncu gradyanı her yüzeye sürmek: gradyan bir vurgu, zemin değil
- Arayüz rengi olarak yardımcı renkleri kullanmak (cyan buton, rose bağlantı)

---

## 4. Token haritası

| Grup | Katman | İçerik |
|---|---|---|
| `semantic.*` | Sabit | Zemin, metin, vurgu rolleri |
| `color.*` | Sabit / Serbest | Ham renkler. Arayüzde `semantic` üzerinden, illüstrasyonda doğrudan |
| `font.*` | Sabit (aile) / Esnek (ölçek) | |
| `space.*`, `size.*`, `radius.*` | Esnek | |
| `motion.*`, `shadow.*` | Esnek | |
| `component.*` | Esnek | Bileşen varsayılanları |
| `expressive.*` | Serbest | Gradyanlar, grafik renkleri, ışık |

Arayüz öğelerinde (buton, form, menü, metin) token kullanılır; böylece görsel dil değişince arayüz de değişir. İllüstrasyonda ve sahnelerde ham değer serbesttir.

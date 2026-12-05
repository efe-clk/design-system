# Görsel Dil Rehberi

Tüm projeler için tek kaynak. Değerler `tokens.json` dosyasından gelir. Bu belge, bu değerlerin **nasıl** kullanılacağını anlatır.

Kodda ham renk (`#7C3AED`) veya ham sayı (`13px`) yazılmaz. Her zaman token adı kullanılır (`semantic.accent`, `space.4`).

---

## 1. İlkeler

| Karar | Seçim | Anlamı |
|---|---|---|
| Tema | Sadece koyu | Açık tema yok. Zemin her zaman `semantic.bg` (#0A0A0A). |
| Yoğunluk | Dengeli | Kontroller 36px, temel boşluk 16px, gövde metni 16px. |
| Köşeler | Yumuşak | Küçük öğeler 8px, kartlar ve paneller 12px, etiketler tam yuvarlak. |
| Animasyon | Zengin | Her durum değişikliği hareketle olur. Yaylanma ve kayan paneller serbest. |
| Font | Inter | Tek aile. Kod ve sayısal veri için JetBrains Mono. |

**Renk oranı (60-30-10 kuralı):**
- %60 siyah ve koyu gri (zemin, yüzey)
- %30 metin grileri
- %10 vurgu: mor çoğunlukta, turuncu az

**Mor ve turuncunun görevleri:**
- **Mor:** Etkileşim. Ana buton, bağlantı, seçili öğe, odak halkası. Tıklanabilir olan mordur.
- **Turuncu:** Dikkat. Durum etiketi, yeni öğe işareti, uyarı, önemli sayı. Turuncu asla buton olmaz.
- Bir ekranda **en fazla bir** mor ana buton bulunur.

**Hiyerarşi derinlikle değil tonla kurulur.** Koyu temada gölge zor görünür. Katmanlar şöyle ayrılır:
`bg` (#0A0A0A) → `bg-raised` (#111113) → `surface` (#18181B) → `surface-hover` (#1F1F23).
Gölge sadece havada duran öğelerde (menü, modal) kullanılır.

---

## 2. Tipografi

| Rol | Boyut | Kalınlık | Satır yüksekliği |
|---|---|---|---|
| Sayfa başlığı | `5xl` 48 / mobilde `4xl` 36 | 600 | tight 1.2 |
| Bölüm başlığı | `2xl` 24 | 600 | tight 1.2 |
| Alt başlık | `lg` 18 | 500 | normal 1.5 |
| Gövde | `base` 16 | 400 | relaxed 1.7 |
| Arayüz metni | `sm` 14 | 400 / 500 | normal 1.5 |
| Açıklama, etiket | `xs` 12 | 500 | normal 1.5 |

- Başlıklarda harf aralığı `-0.02em`. Inter büyük boyutta sıkı daha iyi görünür.
- Uzun metinde satır genişliği en fazla `size.content-max` (720px) olur.
- Sayılar tablo içinde `font-variant-numeric: tabular-nums` ile hizalanır.

---

## 3. Boşluk ve yerleşim

- Her şey 4'ün katıdır: 4, 8, 12, 16, 20, 24, 32, 40, 48, 64.
- **Bileşen içi:** `space.2`–`space.4` (8–16px)
- **Bileşenler arası:** `space.4`–`space.6` (16–24px)
- **Bölümler arası:** `space.12`–`space.16` (48–64px)
- Sayfa genişliği en fazla `size.page-max` (1200px). Kenar boşluğu masaüstünde 32px, mobilde 16px.

---

## 4. Bileşen kuralları

### Buton
| Tür | Zemin | Metin | Kenarlık | Ne zaman |
|---|---|---|---|---|
| Ana | `accent` | `on-accent` | yok | Ekrandaki tek asıl eylem |
| İkincil | şeffaf | `text` | `border-strong` | Diğer eylemler |
| Hayalet | şeffaf | `text-muted` | yok | Araç çubukları, az önemli eylemler |
| Tehlike | `danger` | beyaz | yok | Silme gibi geri alınamaz eylemler |

- Yükseklik 36px (küçük 32, büyük 44), yatay iç boşluk 16px, köşe 8px.
- **Hover:** Zemin `accent-hover` olur ve buton 1px yukarı kalkar (`hover` geçişi).
- **Basılı:** `accent-active`, `scale(0.97)`.
- **Odak:** 3px mor parıltı halkası (`shadow.glow`).
- Etiket fiille başlar: "Kaydet", "Proje oluştur".

### Kart
- Zemin `surface`, 1px `border` kenarlık, 12px köşe, 24px iç boşluk.
- Tıklanabilir kartta hover olunca zemin `surface-hover`, kenarlık `border-strong` olur ve kart 2px yükselir.
- Kart içinde kart olmaz.

### Input
- Yükseklik 36px, zemin `bg-raised`, kenarlık `border-strong`, köşe 8px.
- Odakta kenarlık `focus` rengine geçer ve `shadow.glow` eklenir.
- Etiket her zaman inputun üstünde durur, `sm` boyutta ve `text-muted` renginde.
- Hata mesajı inputun altında, `xs` boyutta ve `danger` renginde.

### Etiket (badge)
- Zemin `accent-2-tint`, metin `accent-2-text`, tam yuvarlak, `xs` boyut.
- Mor versiyonu sadece "seçili" ve "aktif" durumları içindir.

### Bağlantı
- Renk `link` (#A78BFA). Hover olunca alt çizgi soldan sağa çizilerek gelir.

### Menü, popover, modal
- Zemin `surface`, 12px köşe, `shadow.md` (modalda `shadow.lg`).
- Modal arkası %60 siyah perde.

---

## 5. Animasyon

Zengin ama amaçlı: her hareket bir şeyin nereden geldiğini veya nereye gittiğini anlatır.

| Durum | Süre | Eğri | Hareket |
|---|---|---|---|
| Hover, renk değişimi | `fast` 150ms | standard | Renk ve 1–2px yükselme |
| Buton basma | `instant` 80ms | standard | `scale(0.97)` |
| Menü, popover açılma | `base` 240ms | spring | 8px aşağıdan kayma ve opaklık, hafif taşma |
| Yan panel, modal | `slow` 360ms | spring | Kenardan kayma ve yaylanma |
| Sayfa geçişi | `page` 480ms | enter | Opaklık ve 16px yukarı kayma |
| Liste öğeleri | `base` + her öğeye 40ms gecikme | enter | Sırayla belirme (en fazla 8 öğe) |
| Çıkış | Girişin %70'i | exit | Girişin tersi |

**Kurallar:**
- Sadece `transform` ve `opacity` canlandırılır. `width`, `height` ve `top` canlandırılmaz.
- Çıkış her zaman girişten hızlıdır.
- Aynı anda en fazla bir büyük hareket olur (panel ve sayfa geçişi birlikte olmaz).
- `prefers-reduced-motion` açıksa tüm hareketler kapanır, sadece 150ms opaklık geçişi kalır.

---

## 6. Erişilebilirlik

- Gövde metni zemine karşı en az 4.5:1 kontrastta olmalı. `text` ve `text-muted` bunu sağlar.
- Mor `accent` (#7C3AED) metin rengi olarak **kullanılmaz**, çünkü siyah zeminde düşük kontrastlı. Metinde `link` (#A78BFA) kullanılır.
- Her tıklanabilir öğe klavyeyle odaklanır ve odak halkası görünür.
- Tıklama alanı mobilde en az 44px.
- Bilgi sadece renkle verilmez. Hata durumunda ikon veya metin de bulunur.

---

## 7. Yardımcı renkler

`danger` (kırmızı #EF4444) ve `success` (yeşil #22C55E) ana paletin dışındadır. Sadece hata ve başarı durumlarında kullanılır, süs olarak kullanılmaz.

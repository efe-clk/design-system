# Yapay zeka için talimatlar

Bu repo bir görsel dil. Onu kullanan her proje aynı kimliği taşır ama birbirinin kopyası olmaz. Görevin ikisini birden sağlamak.

## Önce oku
1. `DESIGN.md`: üç katman (sabit, esnek, serbest).
2. `build/tokens.css`: CSS değişkenleri. `build/components.css`: hazır bileşenler (buton, kart, etiket, form, menü, modal) ve `--z-index-*` / `--breakpoint-*` değişkenleri. Projelerde şu satırlarla gelir:
   ```html
   <link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/efe-clk/design-system@v0.1.0/build/tokens.css">
   <link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/efe-clk/design-system@v0.1.0/build/components.css">
   ```
   Bileşenleri yeniden yazma; gerekiyorsa `components.css` üzerine sınıf ekle.

## Kesin olanlar (sabit katman)
- Koyu zemin, açık tema yok.
- Mor = tıklanır, turuncu = dikkat. Turuncu ana eylem rengi olmaz.
- Font Inter (kod: JetBrains Mono).
- Metin kontrastı en az 4.5:1; siyah zeminde mor metin `--color-purple-400` ve üstü.
- `prefers-reduced-motion` desteklenir.

## Varsayılanlar (esnek katman)
Boşluk, köşe, bileşen ölçüleri, süreler ve katman sırası (`--z-index-sticky|dropdown|overlay|modal`) token'lardan gelir. Projenin bir ihtiyacı varsa değiştir ve kodda bir satırlık yorumla nedenini yaz. Kırılma noktaları 640 / 760 / 860 px; medya sorgularında bu sayıları kullan (CSS değişkenleri medya sorgusunda çalışmaz).

## Serbest olanlar
Yerleşim, illüstrasyon, açılış sahnesi, grafikler, doku, tipografik oyun. Burada:
- Ham renk ve ham ölçü kullanabilirsin.
- `--color-purple-50` … `950`, `--color-orange-50` … `950`, `--color-cyan-*`, `--color-rose-*`, `--color-lime-*` serbest (yardımcı renkler yalnızca illüstrasyon ve grafik için).
- `--expressive-gradient-dusk|night|ember`, `--expressive-glow-purple`, `--expressive-dataviz-1` … `6`.

## Her projede
1. İçerikten çıkan **bir özgün fikir** bul ve sayfanın ilk ekranında göster. Örnekler `DESIGN.md` → "Kimliğe yakışan fikirler".
2. Her bölümü aynı kart ızgarasıyla çözme; bölümün içeriğine uyan biçimi seç.
3. Sabit katmanı bozmadan, gerisinde cesur ol.

Kararsız kaldığında: kimliği koru, ifadede risk al.

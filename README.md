# design-system

Tüm projelerde kullanılan kişisel görsel dil.

| Dosya | İçerik |
|---|---|
| `tokens.json` | Tek kaynak: renk, font, boşluk, köşe, gölge, animasyon (DTCG 2025.10 formatı) |
| `layout.tokens.json` | Kırılma noktaları ve `z-index` katmanları |
| `src/components.css` | Buton, kart, etiket, form, menü ve modal stilleri (kaynak) |
| `DESIGN.md` | Üç katmanlı rehber: sabit (kimlik), esnek (varsayılan), serbest (ifade) |
| `AGENTS.md` | Bu görsel dili kullanan yapay zeka için kısa talimatlar (`CLAUDE.md` onu okur) |
| `build/tokens.css` | `tokens.json` dosyasından üretilen CSS değişkenleri (elle düzenlenmez) |
| `build/layout.css` | `layout.tokens.json` dosyasından üretilen değişkenler (elle düzenlenmez) |
| `build/components.css` | Dağıtılan bileşen paketi; `layout.css` dosyasını kendisi yükler (elle düzenlenmez) |
| `preview.html` | Bütün bileşenlerin canlı önizlemesi |
| `typst/` | typst-for-web teması (`ds`) ve onunla yazılmış beş örnek site |
| `examples/` | Tasarım sistemiyle yapılmış örnek siteler (`index.html` hepsini listeler) |

## Kullanım

Token ya da bileşen kaynağı değiştikten sonra `build/` yeniden üretilir ve işlenir (CI bunu denetler):

```sh
npm install
npm run build
```

Bir projede kullanmak için iki dosya sırayla eklenir. Yalnızca değişkenler gerekiyorsa ilk satır yeter:

```html
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/efe-clk/design-system@v0.1.0/build/tokens.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/efe-clk/design-system@v0.1.0/build/components.css">
```

Sonra değişkenler doğrudan kullanılır: `var(--semantic-accent)`, `var(--space-4)`, `var(--radius-md)`, `var(--z-index-modal)`. Bileşen sınıfları: `.btn .btn-primary|secondary|ghost|danger`, `.card`, `.badge`, `.tag`, `.field .input`, `.menu`, `.overlay .modal`.

## Yeni sürüm yayınlama

Sürüm etiketi (`@v0.1.0`) CDN önbelleğini ve kıran değişiklikleri kontrol altında tutar. Etiket elle atılmaz:

1. `package.json` içindeki `version` artırılır (ör. `0.2.0`).
2. README ve AGENTS.md'deki CDN bağlantıları aynı sürüme güncellenir.
3. Değişiklik `main`'e girdiğinde `.github/workflows/release.yml` `v0.2.0` etiketini ve `build/` dosyaları ekli GitHub Release'i otomatik oluşturur.

Var olan bir etiket yeniden oluşturulmaz; yayınlanmış bir sürümün içeriği değişmez.

## Önizleme

`preview.html` tarayıcıda açılır. `build/` altındaki dosyaları okur, bu yüzden önce build çalışmış olmalı.

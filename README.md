# design-system

Tüm projelerde kullanılan kişisel görsel dil.

| Dosya | İçerik |
|---|---|
| `tokens.json` | Tek kaynak: renk, font, boşluk, köşe, gölge, animasyon (DTCG 2025.10 formatı) |
| `DESIGN.md` | Üç katmanlı rehber: sabit (kimlik), esnek (varsayılan), serbest (ifade) |
| `AGENTS.md` | Bu görsel dili kullanan yapay zeka için kısa talimatlar (`CLAUDE.md` onu okur) |
| `build/tokens.css` | `tokens.json` dosyasından üretilen CSS değişkenleri (elle düzenlenmez) |
| `preview.html` | Bütün bileşenlerin canlı önizlemesi |
| `typst/` | typst-for-web teması (`ds`) ve onunla yazılmış beş örnek site |
| `examples/` | Tasarım sistemiyle yapılmış örnek siteler (`index.html` hepsini listeler) |

## Kullanım

Token değiştirildikten sonra CSS yeniden üretilir:

```sh
npm install
npm run build
```

Bir projede kullanmak için `build/tokens.css` dosyası sayfaya eklenir:

```html
<link rel="stylesheet" href="tokens.css">
```

Sonra değişkenler doğrudan kullanılır: `var(--semantic-accent)`, `var(--space-4)`, `var(--radius-md)`.

## Önizleme

`preview.html` tarayıcıda açılır. `build/tokens.css` dosyasını okur, bu yüzden önce build çalışmış olmalı.

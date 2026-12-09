# Typst siteleri

`efe-clk/typst-for-web` (`tfw` 0.4.0) ile yazılmış, bu görsel dili kullanan örnek siteler.

| Klasör | İçerik |
|---|---|
| `themes/ds/` | tfw'nin `default` teması, design-system token'larıyla giydirilmiş hâli. `assets/css/_tokens.css` = `build/tokens.css` kopyası |
| `sites/notebook/` | Blog: koleksiyon, sayfalama, etiketler, kategoriler, beslemeler |
| `sites/ds-docs/` | Bu görsel dilin belgeleri |
| `sites/electronics/` | MathML formüller, Typst ile hesaplanan tablolar, çizilmiş devre |
| `sites/projects/` | Proje kataloğu |
| `sites/romlab-news/` | Haber sitesi, sayfalama, etkinlikler |

Her sitenin `themes/ds` klasörü `../../themes/ds` bağlantısıdır; tema tek yerde durur.

## Derlemek

```sh
cd typst/sites/notebook
tfw dev --open     # canlı önizleme
tfw build          # dist/
```

## Yeni bir siteye tema eklemek

```sh
tfw new sitem --lang tr
mkdir -p sitem/themes && cp -r typst/themes/ds sitem/themes/
```

`site.toml`'a `theme = "ds"` ve isteğe bağlı olarak `[extra] mark = "AB"` (başlıktaki kare) yazılır. Ana sayfa için `template: "home.html"`; alanları `themes/ds/templates/home.html` dosyasının başında.

Token'lar değişince temanın kopyası kendiliğinden güncellenir: repo kökünde `npm run build`, `build/tokens.css` dosyasını üretir ve `themes/ds/assets/css/_tokens.css` üzerine kopyalar. Elle kopyalamaya gerek yok.

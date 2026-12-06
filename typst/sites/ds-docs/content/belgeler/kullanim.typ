#metadata((title: "Kullanım", weight: 6, summary: "Bir projeye tek satırla eklemek.", toc: true))<frontmatter>

= Bağlantı

Repo herkese açık olduğu için CSS doğrudan jsDelivr'den alınabilir:

```html
<link rel="stylesheet"
  href="https://cdn.jsdelivr.net/gh/efe-clk/design-system@main/build/tokens.css">
```

= Değişkenler

```css
.kart {
  background: var(--semantic-surface);
  border: 1px solid var(--semantic-border);
  border-radius: var(--radius-lg);
  padding: var(--space-6);
}
```

= Token değiştirmek

```sh
# tokens.json düzenlendikten sonra
npm run build    # build/tokens.css yeniden üretilir
```

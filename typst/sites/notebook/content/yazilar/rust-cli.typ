#import "@tfw/web:0.1.0": class

#metadata((
  title: "Rust ile ilk komut satırı aracı",
  date: datetime(year: 2026, month: 12, day: 4),
  summary: "clap, anyhow ve bir dosya sayacı. Sıfırdan yayınlanabilir bir araca.",
  tags: ("rust", "cli"),
  categories: "Yazılım",
))<frontmatter>

Bir klasördeki dosyaları uzantılarına göre sayan küçük bir araç yazalım. Amaç dili öğrenmek değil, bitmiş bir şeye ulaşmak.

= Proje

```sh
cargo new say
cd say
cargo add clap --features derive
cargo add anyhow
```

= Kod

```rust
use clap::Parser;
use std::collections::BTreeMap;

#[derive(Parser)]
struct Args {
    /// Taranacak klasör
    dir: std::path::PathBuf,
}

fn main() -> anyhow::Result<()> {
    let args = Args::parse();
    let mut counts = BTreeMap::new();
    for entry in std::fs::read_dir(&args.dir)? {
        let path = entry?.path();
        let ext = path.extension().and_then(|e| e.to_str()).unwrap_or("-");
        *counts.entry(ext.to_owned()).or_insert(0) += 1;
    }
    for (ext, n) in counts {
        println!("{ext:>8} {n}");
    }
    Ok(())
}
```

#class("note")[`anyhow::Result` sayesinde her `?` hatayı yukarı taşır; `main` hata dönerse program mesajı yazıp 1 koduyla çıkar.]

= Sonuç

#table(
  columns: 2,
  table.header[Uzantı][Dosya],
  [`rs`], [12],
  [`toml`], [2],
  [`md`], [3],
)

Aynı aracı bir sonraki yazıda alt klasörlere de inecek şekilde genişleteceğiz.#footnote[`walkdir` paketiyle, birkaç satırda.]

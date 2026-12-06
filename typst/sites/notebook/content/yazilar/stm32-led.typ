#metadata((
  title: "STM32'de ilk LED, Rust ile",
  date: datetime(year: 2026, month: 11, day: 12),
  summary: "Embassy, probe-rs ve yanıp sönen bir ışık.",
  tags: ("rust", "gömülü", "stm32"),
  categories: "Donanım",
))<frontmatter>

Gömülü Rust'ta "merhaba dünya" bir LED'dir.

```rust
#[embassy_executor::main]
async fn main(_spawner: Spawner) {
    let p = embassy_stm32::init(Default::default());
    let mut led = Output::new(p.PC13, Level::High, Speed::Low);
    loop {
        led.toggle();
        Timer::after_millis(500).await;
    }
}
```

`probe-rs run` kartı yazıp çıktıyı terminale getiriyor; ayrı bir hata ayıklayıcıya gerek kalmıyor.

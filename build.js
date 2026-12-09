import { copyFile } from 'node:fs/promises';
import StyleDictionary from 'style-dictionary';

const hex = (c) => (c && typeof c === 'object' ? c.hex : c);

// DTCG gradient -> CSS linear-gradient (135°)
StyleDictionary.registerTransform({
  name: 'ds/gradient',
  type: 'value',
  transitive: true,
  filter: (t) => (t.$type ?? t.type) === 'gradient',
  transform: (t) => {
    const stops = t.$value ?? t.value;
    return `linear-gradient(135deg, ${stops.map((s) => `${hex(s.color)} ${Math.round(s.position * 100)}%`).join(', ')})`;
  },
});

// Harf aralığı: em olarak yazılır
StyleDictionary.registerTransform({
  name: 'ds/letter-spacing-em',
  type: 'value',
  filter: (t) => t.path.includes('letter-spacing'),
  transform: (t) => {
    const raw = t.original.$value ?? t.original.value;
    const n = Number(raw && typeof raw === 'object' ? raw.value : Number.parseFloat(raw));
    if (!Number.isFinite(n)) throw new Error(`Harf aralığı okunamadı: ${t.path.join('.')}`);
    return `${n}em`;
  },
});

const tokens = new StyleDictionary({
  source: ['tokens.json'],
  platforms: {
    css: {
      transforms: [...StyleDictionary.hooks.transformGroups.css, 'ds/gradient', 'ds/letter-spacing-em'],
      buildPath: 'build/',
      files: [{
        destination: 'tokens.css',
        format: 'css/variables',
        options: { outputReferences: (token) => (token.$type ?? token.type) !== 'gradient' },
      }],
    },
  },
});

const layout = new StyleDictionary({
  source: ['layout.tokens.json'],
  platforms: {
    css: {
      transformGroup: 'css',
      buildPath: 'build/',
      files: [{ destination: 'layout.css', format: 'css/variables' }],
    },
  },
});

await tokens.buildAllPlatforms();
await layout.buildAllPlatforms();

// Dağıtılan bileşen dosyası kaynaktan üretilir; doğrudan build/ altında düzenlenmez.
await copyFile('src/components.css', 'build/components.css');

// Typst teması aynı üretilen token dosyasını kullanır; iki kopyanın ayrışmasını engeller.
await copyFile('build/tokens.css', 'typst/themes/ds/assets/css/_tokens.css');

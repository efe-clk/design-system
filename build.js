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
  transform: (t) => `${(t.original.$value ?? t.original.value).value}em`,
});

const sd = new StyleDictionary({
  source: ['tokens.json'],
  platforms: {
    css: {
      transforms: [...StyleDictionary.hooks.transformGroups.css, 'ds/gradient', 'ds/letter-spacing-em'],
      buildPath: 'build/',
      files: [{
        destination: 'tokens.css',
        format: 'css/variables',
        options: { outputReferences: (token) => (token.$type ?? token.type) !== 'gradient' }
      }]
    }
  }
});
await sd.buildAllPlatforms();

// Generiert PNG-Icons fuer die PWA aus dem SVG
// Aufruf: node generate-icons.js
// Benoetigt: npm install sharp (einmalig in diesem Ordner)

const fs = require('fs');
const path = require('path');

async function generateIcons() {
  let sharp;
  try {
    sharp = require('sharp');
  } catch {
    console.log('Installiere sharp...');
    const { execSync } = require('child_process');
    execSync('npm install sharp', { stdio: 'inherit' });
    sharp = require('sharp');
  }

  const svgPath = path.join(__dirname, 'frontend', 'public', 'icon.svg');
  const svgBuffer = fs.readFileSync(svgPath);
  const outDir = path.join(__dirname, 'frontend', 'public');

  const sizes = [
    { name: 'icon-192.png', size: 192 },
    { name: 'icon-512.png', size: 512 },
    { name: 'apple-touch-icon.png', size: 180 },
    { name: 'favicon-32.png', size: 32 },
  ];

  for (const { name, size } of sizes) {
    await sharp(svgBuffer)
      .resize(size, size)
      .png()
      .toFile(path.join(outDir, name));
    console.log(`✓ ${name} (${size}x${size})`);
  }

  console.log('\nAlle Icons erstellt! Frontend neu bauen: cd frontend && npm run build');
}

generateIcons().catch(console.error);

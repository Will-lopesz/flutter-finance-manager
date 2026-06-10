import { Resvg } from '@resvg/resvg-js';
import { writeFileSync } from 'fs';

// Rode a partir da raiz do projeto: `node assets/icon/generate.mjs`
const PROJ = process.cwd();
const FONT = PROJ + '/assets/fonts/Poppins-Bold.ttf';
const OUT = PROJ + '/assets/icon/';

const cx = 512, cy = 512, r = 300, sw = 50;
const P = (deg) => {
  const a = (deg * Math.PI) / 180;
  return [cx + r * Math.cos(a), cy - r * Math.sin(a)]; // y-up math angle
};

// gap centered at top (90deg). arc the LONG way clockwise.
const gap = 72;
const startDeg = 90 + gap / 2;   // left of gap
const endDeg = 90 - gap / 2;     // right of gap (= path head)
const [sx, sy] = P(startDeg);
const [ex, ey] = P(endDeg);
// large-arc=1, sweep=0 -> down the left side, bottom, up the right side to right-of-gap
const ring = `M ${sx.toFixed(1)} ${sy.toFixed(1)} A ${r} ${r} 0 1 0 ${ex.toFixed(1)} ${ey.toFixed(1)}`;

// clean arrowhead at the path head (endDeg). flow is clockwise; tip points up into the gap.
function arrowhead(deg, size, color) {
  const [px, py] = P(deg);
  const a = (deg * Math.PI) / 180;
  const tip = [-Math.sin(a), -Math.cos(a)];      // tangent along clockwise flow at head
  const perp = [-tip[1], tip[0]];                // base across the stroke
  const T = [px + tip[0] * size, py + tip[1] * size];
  const b1 = [px + perp[0] * size * 0.85, py + perp[1] * size * 0.85];
  const b2 = [px - perp[0] * size * 0.85, py - perp[1] * size * 0.85];
  return `<polygon points="${T[0].toFixed(1)},${T[1].toFixed(1)} ${b1[0].toFixed(1)},${b1[1].toFixed(1)} ${b2[0].toFixed(1)},${b2[1].toFixed(1)}" fill="${color}" stroke-linejoin="round"/>`;
}

const defs = `
  <linearGradient id="bg" x1="0" y1="0" x2="1024" y2="1024" gradientUnits="userSpaceOnUse">
    <stop offset="0" stop-color="#38BDF8"/><stop offset="1" stop-color="#818CF8"/>
  </linearGradient>
  <filter id="sh" x="-30%" y="-30%" width="160%" height="160%">
    <feDropShadow dx="0" dy="14" stdDeviation="18" flood-color="#0B0F19" flood-opacity="0.25"/>
  </filter>`;

const glyph = `
  <g filter="url(#sh)">
    <path d="${ring}" stroke="#FFFFFF" stroke-width="${sw}" fill="none" stroke-linecap="round"/>
    ${arrowhead(endDeg, 62, '#34D399')}
    <text x="512" y="512" font-family="Poppins" font-weight="700" font-size="248"
          fill="#FFFFFF" text-anchor="middle" dominant-baseline="central">R$</text>
  </g>`;

const icon = `<svg width="1024" height="1024" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
  <defs>${defs}</defs>
  <rect width="1024" height="1024" rx="232" fill="url(#bg)"/>
  ${glyph}
</svg>`;

// foreground: glyph scaled into adaptive safe zone, transparent bg
const foreground = `<svg width="1024" height="1024" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
  <defs>${defs}</defs>
  <g transform="translate(512 512) scale(0.78) translate(-512 -512)">${glyph}</g>
</svg>`;

// background: full-bleed gradient, no glyph (system masks the shape)
const background = `<svg width="1024" height="1024" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
  <defs>${defs}</defs>
  <rect width="1024" height="1024" fill="url(#bg)"/>
</svg>`;

function render(svg, file) {
  const r = new Resvg(svg, { font: { fontFiles: [FONT], defaultFontFamily: 'Poppins', loadSystemFonts: false }, fitTo: { mode: 'width', value: 1024 } });
  writeFileSync(file, r.render().asPng());
}
render(icon, OUT + 'icon.png');
render(foreground, OUT + 'foreground.png');
render(background, OUT + 'background.png');
// persist editable vector source
writeFileSync(OUT + 'icon.svg', icon);
writeFileSync(OUT + 'foreground.svg', foreground);
writeFileSync(OUT + 'background.svg', background);
console.log('png + svg source OK');

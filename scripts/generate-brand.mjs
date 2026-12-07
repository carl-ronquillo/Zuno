#!/usr/bin/env node
/**
 * Generates Zuno 5x7 dot-matrix Z brand SVGs (dark, light, adaptive foreground,
 * adaptive monochrome) in assets/brand/.
 */
import fs from "node:fs";
import path from "node:path";

const outDir = path.resolve(process.cwd(), "assets/brand");
fs.mkdirSync(outDir, { recursive: true });

const coords = [
  [0, 0], [1, 0], [2, 0], [3, 0], [4, 0],
  [4, 1], [3, 2], [2, 3], [1, 4], [0, 5],
  [0, 6], [1, 6], [2, 6], [3, 6], [4, 6],
];

function buildSvg({ bg, dotColor, accentColor, size = 512, padding = 112 }) {
  const pitchX = (size - padding * 2) / 4;
  const pitchY = (size - padding * 2) / 6;
  const pitch = Math.min(pitchX, pitchY);
  const gridW = pitch * 4;
  const gridH = pitch * 6;
  const ox = (size - gridW) / 2;
  const oy = (size - gridH) / 2;
  const radius = pitch * 0.34;

  const circles = coords.map(([c, r]) => {
    const isAccent = c === 4 && r === 6;
    const fill = isAccent ? accentColor : dotColor;
    return `  <circle cx="${(ox + c * pitch).toFixed(1)}" cy="${(oy + r * pitch).toFixed(1)}" r="${radius.toFixed(1)}" fill="${fill}" />`;
  }).join("\n");

  const rect = bg ? `  <rect width="${size}" height="${size}" fill="${bg}" />\n` : "";
  return `<svg xmlns="http://www.w3.org/2000/svg" width="${size}" height="${size}" viewBox="0 0 ${size} ${size}">\n${rect}${circles}\n</svg>\n`;
}

fs.writeFileSync(
  path.join(outDir, "zuno_logo_dark.svg"),
  buildSvg({ bg: "#111217", dotColor: "#DFE5EB", accentColor: "#EF233C" }),
);
fs.writeFileSync(
  path.join(outDir, "zuno_logo_light.svg"),
  buildSvg({ bg: "#DFE5EB", dotColor: "#111217", accentColor: "#EF233C" }),
);
fs.writeFileSync(
  path.join(outDir, "zuno_icon_foreground.svg"),
  buildSvg({ bg: null, dotColor: "#DFE5EB", accentColor: "#EF233C", padding: 150 }),
);
fs.writeFileSync(
  path.join(outDir, "zuno_icon_monochrome.svg"),
  buildSvg({ bg: null, dotColor: "#FFFFFF", accentColor: "#FFFFFF", padding: 150 }),
);

console.log("Generated Zuno brand SVGs in assets/brand/.");

// Genera los SVG a partir de las fuentes DOT versionadas. Requiere Graphviz (dot).
const fs = require('fs');
const path = require('path');
const {execFileSync} = require('child_process');
for (const file of fs.readdirSync(__dirname).filter(x => x.endsWith('.dot'))) {
  execFileSync('dot', ['-Tsvg', path.join(__dirname,file), '-o', path.join(__dirname,file.replace(/\.dot$/,'.svg'))]);
}

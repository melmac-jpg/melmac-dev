const fs = require('fs');
const path = require('path');

function walk(dir) {
    let results = [];
    const list = fs.readdirSync(dir);
    list.forEach(function(file) {
        file = path.join(dir, file);
        const stat = fs.statSync(file);
        if (stat && stat.isDirectory()) { 
            results = results.concat(walk(file));
        } else { 
            results.push(file);
        }
    });
    return results;
}

const srcDir = path.join(__dirname, 'src');
const files = walk(srcDir);

files.forEach(file => {
    if (file.endsWith('.scss')) {
        let content = fs.readFileSync(file, 'utf8');
        if (content.includes("@import '~")) {
            content = content.replace(/@import '~/g, "@import '");
            fs.writeFileSync(file, content, 'utf8');
        }
    }
});

const pkgPath = path.join(__dirname, 'package.json');
const pkgData = JSON.parse(fs.readFileSync(pkgPath, 'utf8'));

pkgData.dependencies['@bluehalo/ngx-leaflet'] = '^18.0.1';
pkgData.dependencies['@popperjs/core'] = '^2.11.8';

fs.writeFileSync(pkgPath, JSON.stringify(pkgData, null, 2), 'utf8');

console.log('Updated SCSS imports and package.json');

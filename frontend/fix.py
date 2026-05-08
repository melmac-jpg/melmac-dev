import os
import json

# Replace SCSS imports
src_dir = r'c:\Users\otero\Documents\Proyectos\Melmac\melmac\frontend\src'
for root, dirs, files in os.walk(src_dir):
    for file in files:
        if file.endswith('.scss'):
            path = os.path.join(root, file)
            with open(path, 'r', encoding='utf-8') as f:
                content = f.read()
            if "@import '~" in content:
                content = content.replace("@import '~", "@import '")
                with open(path, 'w', encoding='utf-8') as f:
                    f.write(content)

# Update package.json
pkg_path = r'c:\Users\otero\Documents\Proyectos\Melmac\melmac\frontend\package.json'
with open(pkg_path, 'r', encoding='utf-8') as f:
    data = json.load(f)

data['dependencies']['@bluehalo/ngx-leaflet'] = '^18.0.1'
data['dependencies']['@popperjs/core'] = '^2.11.8'

with open(pkg_path, 'w', encoding='utf-8') as f:
    json.dump(data, f, indent=2)

print('Updated SCSS imports and package.json')

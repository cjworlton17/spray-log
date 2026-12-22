#!/bin/sh
# Puts the Leaflet map library inside index.html so the app is a single file.
set -e; cd "$(dirname "$0")"; T=$(mktemp -d)
curl -fsSL https://registry.npmjs.org/leaflet/-/leaflet-1.9.4.tgz | tar xz -C "$T"
python3 - "$T/package/dist" <<'PY'
import sys,re,pathlib
d=pathlib.Path(sys.argv[1]); s=pathlib.Path("app.src.html").read_text()
css=re.sub(r"url\(images/[^)]*layers[^)]*\)","none",(d/"leaflet.css").read_text())
js=re.sub(r"//# sourceMappingURL.*","",(d/"leaflet.js").read_text())
pathlib.Path("index.html").write_text(s.replace("/*LEAFLET_CSS*/",css).replace("/*LEAFLET_JS*/",js))
PY
rm -r "$T"

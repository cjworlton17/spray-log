# Spray log

A roadside spray log that runs in a phone or tablet browser. It maps each boom section by GPS, keeps two or more mixes separate, records roads driven but not sprayed, and exports to Shapefile, KML and CSV.

Sections are switched by tapping. The app does not read the sprayer's valves or measure flow; amounts are rate × acres unless you enter the console total.

Records and settings stay in the browser on each device. Nothing is uploaded, so download records daily.

## Files

- `index.html`: the finished app
- `app.src.html`: the code to edit
- `build.sh`: rebuilds `index.html` from the code, with the Leaflet map library (BSD-2-Clause) included

Maps: OpenStreetMap contributors and USGS The National Map.

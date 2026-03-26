# Hazard Suceava – Slope Susceptibility Analysis

## Overview
This project performs a geomorphological analysis of slope susceptibility using Digital Elevation Model (DEM) data derived from SRTM (Shuttle Radar Topography Mission). The analysis is implemented in R using the `terra` package.

The main objective is to identify and classify terrain slope in order to assess potential hazard susceptibility in the Obcina Bucovinei area (Suceava County, Romania).

---

## Data Source
- **Dataset**: SRTM 1 Arc-Second Global DEM  
- **Provider**: USGS EarthExplorer  
- **Resolution**: ~30 meters  

> Note: Raw DEM data is not included in this repository due to file size constraints.

---

## Methodology
The workflow consists of the following steps:

1. **Data Import**
   - Two adjacent DEM tiles are loaded using `terra::rast()`

2. **Mosaic Creation**
   - DEM tiles are merged into a single raster using `terra::mosaic()`

3. **Slope Calculation**
   - Terrain slope is computed in degrees using:
     ```r
     terrain(dem, v = "slope", unit = "degrees")
     ```

4. **Reclassification**
   - Slope values are grouped into susceptibility classes:
     - 0–5° → Very Low
     - 5–15° → Low
     - 15–30° → Moderate
     - >30° → High

5. **Visualization**
   - A thematic map is generated using custom color gradients

6. **Export**
   - Final output is exported as a `.png` image

---

## Technologies Used
- **R**
- **terra package**
- Raster-based spatial analysis

---

## Project Structure
hazard-suceava/
│
├── scripts/ # R scripts for analysis
├── output/ # Generated maps (PNG)
├── data/ # (excluded) DEM raster files
├── README.md
└── hazard_suceava.Rproj

## Output
The final result is a slope susceptibility map highlighting terrain instability risk zones based on slope gradient classification.
### Slope Susceptibility Map – Obcina Bucovinei Area (Suceava County)
![Slope Susceptibility Map](hazard_suceava/output/slope_map_suceava.png)
---

## Author
**Laurentiu Ghivnici**  
Geomorphology Project | 2026

---

## Notes
This project is intended for academic and educational purposes, demonstrating basic GIS raster analysis workflows in R.

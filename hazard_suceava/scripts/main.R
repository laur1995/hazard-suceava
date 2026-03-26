library(terra)

# 1. Citirea DEM-urilor
dem1 <- rast("data/n47_e025_1arc_v3.tif")
dem2 <- rast("data/n47_e026_1arc_v3.tif")

# 2. Unirea rasterelor
dem <- mosaic(dem1, dem2)

# 3. Afisare DEM
plot(dem, main = "Digital Elevation Model - Suceava")

# 4. Calculul pantei in grade
slope <- terrain(dem, v = "slope", unit = "degrees")

# 5. Afisare panta
plot(slope, main = "Slope Map - Suceava")

# 6. Reclasificarea pantei in clase de susceptibilitate
slope_class <- classify(
  slope,
  matrix(c(
    0, 5, 1,
    5, 15, 2,
    15, 30, 3,
    30, 90, 4
  ), ncol = 3, byrow = TRUE)
)

# 7. Afisare simpla a claselor
plot(slope_class, main = "Slope Classes - Suceava")

# 8. Salvarea rasterului clasificat
writeRaster(
  slope_class,
  "output/slope_classes.tif",
  overwrite = TRUE
)

# 9. Harta finala afisata in RStudio
plot(
  slope_class,
  col = c("darkgreen", "yellow", "orange", "red"),
  main = "Slope Susceptibility Map - Suceava",
  axes = TRUE,
  legend = FALSE
)

legend(
  "topright",
  legend = c(
    "1 - Risc foarte mic (0-5°)",
    "2 - Risc mic (5-15°)",
    "3 - Risc mediu (15-30°)",
    "4 - Risc ridicat (>30°)"
  ),
  fill = c("darkgreen", "yellow", "orange", "red"),
  title = "Clase de risc",
  bty = "n",
  cex = 0.9
)

mtext(
  "Author: Laurentiu Ghivnici | Geomorphology project | 2026",
  side = 1,
  line = 3,
  cex = 0.9
)

# 10. Exportul hartii finale ca imagine PNG
png("output/slope_map_suceava.png", width = 1400, height = 1000)

plot(
  slope_class,
  col = c("darkgreen", "yellow", "orange", "red"),
  main = "Slope Susceptibility Map - Obcina Bucovinei",
  axes = TRUE,
  legend = FALSE,
  cex.main = 1.5
)

legend(
  "topright",
  legend = c(
    "Very low (0–5°)",
    "Low (5–15°)",
    "Moderate (15–30°)",
    "High (>30°)"
  ),
  fill = c("darkgreen", "yellow", "orange", "red"),
  title = "Slope classes",
  bg = "white",        # 🔥 fundal alb (important)
  box.col = "black",   # contur legendă
  cex = 1,             # mărime text
  title.cex = 1.1
)

mtext(
  "Author: Laurentiu Ghivnici | Geomorphology project | 2026",
  side = 1,
  line = 3,
  cex = 1
)

dev.off()
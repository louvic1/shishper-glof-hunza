# When a surging glacier dams a valley: the 2022 Shishper glacial lake outburst flood (Hunza, Karakoram)

How did the Shishper Glacier advance between 2016 and 2022, how large was the ice-dammed lake it created, and what did the flood of May 2022 put at risk downstream? A three-date Sentinel-2 comparison in the Hunza Valley (Gilgit-Baltistan, northern Pakistan).

> **En bref (FR)** — Carte des risques d'une crue soudaine de lac glaciaire (GLOF) au glacier Shishper, vallée de la Hunza (Karakoram). Trois images Sentinel-2 (2016, avril 2022, mai 2022) montrent l'avancée du glacier (≈ 1,1 km), la formation d'un lac de barrage glaciaire (≈ 0,18 km² d'eau libre, détecté par NDWI) et sa vidange brutale le 7 mai 2022, qui a emporté le pont de la Karakoram Highway à Hassanabad. Travail d'équipe réalisé dans le cadre du cours GEO1112 (Système Terre 1), Université de Montréal, automne 2026.

![Final map: three-panel comparison of the Shishper Glacier, 2016 – April 2022 – May 2022](figures/carte_finale.png)

## Context

The Karakoram is one of the few mountain ranges where many glaciers are stable or advancing, the so-called *Karakoram Anomaly* (Hewitt, 2005), partly because thick debris cover slows ice melt (Collier et al., 2015). Some of these glaciers **surge**: they advance rapidly for a few years after long quiet phases.

Between 2017 and 2019, the Shishper (Shispare) Glacier surged across the outlet of the neighbouring Muchuhar Glacier and blocked its meltwater, creating an **ice-dammed lake** (Bhambri et al., 2020). Ice dams are unstable: meltwater enlarges subglacial channels until the dam fails and the lake drains suddenly. This is a *glacial lake outburst flood* (GLOF). On **7 May 2022**, such an outburst sent a debris-laden flood down the Hassanabad stream and destroyed the Hassanabad bridge of the **Karakoram Highway (KKH)**, the main road between Pakistan and China. Early warnings and evacuations prevented casualties, but roads, houses and farmland were damaged (Charles, 2022; Mondal et al., 2023; Hussain & Khan, 2023).

This project maps that sequence (cause, threat, event) from free satellite and open data.

## Data

| Source | Sensor / type | Dates | Resolution | Access |
|---|---|---|---|---|
| Copernicus Sentinel-2 L1C (`COPERNICUS/S2_HARMONIZED`) | MSI, top-of-atmosphere reflectance | 2016-05-21, 2022-04-30, 2022-05-25 | 10 m (B2, B3, B4, B8) | Google Earth Engine |
| NASADEM (`NASA/NASADEM_HGT/001`) | Digital elevation model | ~2000 | 30 m | Google Earth Engine |
| OpenStreetMap | Roads, bridges, streams, settlements | snapshot 2026-11-16 | vector | Overpass API (copy in `data/osm_brut.json`) |
| Natural Earth (QGIS world map) | Country boundaries, disputed borders | — | small scale | bundled with QGIS |
| Glacier fronts | Manual digitizing on Sentinel-2 | 2016, 2022 | ~10 m | `data/fronts_glaciaires.gpkg` |

## Method

**1. Image selection.** I listed every Sentinel-2 scene over the glacier, then inspected the low-cloud candidates visually, because a low cloud percentage says nothing about snow cover or a frozen lake. I kept one image per stage: **21 May 2016** (before the surge, same season as the 2022 images), **30 April 2022** (lake visible and ice-free, one week before the outburst) and **25 May 2022** (lake drained, 0.6 % clouds). All three come from the same top-of-atmosphere collection, because the atmospherically corrected product (`S2_SR_HARMONIZED`) was not available here for 2016. Using one collection keeps the comparison consistent.

**2. Neutral grey background.** Each image is converted to a grey mean of the red, green and blue bands, with the **same contrast stretch** on all three dates. This way, only meaningful features carry colour: cold colours for ice and water, warm colours for hazard and exposed assets.

**3. Water detection with NDWI.** NDWI = (Green − NIR) / (Green + NIR) (McFeeters, 1996), computed with bands B3 and B8. Water absorbs near-infrared, so its NDWI is positive. I sampled reference points before choosing a threshold:

| Surface | NDWI |
|---|---|
| Lake, 30 April 2022 | +0.20 (silty glacial water) |
| Snow | +0.03 to +0.06 |
| Glacier ice, rock | −0.06 to −0.12 |
| Vegetation | −0.4 to −0.6 |

A threshold alone also captured **shadows on snow**. Under diffuse blue skylight they look like water to NDWI. I therefore added three filters:
- **slope < 15°** (NASADEM), because a lake surface is flat, while shadows fall on steep slopes;
- a **morphological closing** (one-pixel dilation then erosion), to fill small holes inside the lake;
- a **minimum patch size** of 100 pixels (0.01 km²).

Detection is restricted to a **study zone** around the glacier confluence. This avoids counting supraglacial ponds or the Hunza River, which are unrelated to the ice dam. The water mask is computed on a fixed 10 m UTM grid, so the result does not depend on display scale.

![Choosing the NDWI threshold: false detections from shadows on snow](figures/seuils_ndwi.png)
![Adding the slope filter: only the lake remains](figures/filtre_pente.png)

**4. Glacier fronts.** I digitized the glacier terminus by hand in QGIS on the 2016 and 2022 images. It is the downstream edge of the debris-covered ice, recognised by its hummocky texture and by the point where the stream emerges. The 2016 front is supported by **vegetation just downstream**, visible in true colour and in a SWIR/NIR/red composite. Vegetation cannot grow on active ice, and the 2022 ice lobe later covered that same vegetation.

![Glacier fronts 2016 (white) and 2022 (cyan); green vegetation below the 2016 front](figures/verif_front_2016.png)

**5. Exposure layers (OpenStreetMap).**
- **Flood path:** the stream from the lake to the Hunza River, 9.8 km long.
- **Destroyed bridge:** the KKH bridge that *intersects* the flood path. It was found by computation, not by eye: the two other KKH bridges in the frame are 4.8 km and 6.2 km away.
- **Exposed villages:** settlements within **2 km** of the flood path. Distances show a natural break between 1.68 km (Aliabad) and 2.12 km (the next village).

**6. Layout.** The map is laid out in QGIS (tabloid, 1:55 000, UTM 43N, true north). The three panels share an identical extent and each follows a *map theme*, so the hazard appears progressively from left to right.

## Results

| | 21 May 2016 | 30 April 2022 | 25 May 2022 |
|---|---|---|---|
| Open water in the study zone | 0 km² | **0.179 km²** | 0 km² |
| Glacier front | reference | **~1.14 km further downstream** | — |

- The Shishper front advanced **~1.1 km** down-valley between May 2016 and April 2022 (1 137 m tip to tip; 1 142 m measured independently in QGIS), while most glaciers worldwide retreat.
- The lake was full on 5 May 2022 and gone on 10 May 2022, which is consistent with the outburst reported on **7 May 2022**.
- The flood path crosses the KKH at the Hassanabad bridge. Four settlements (Hassanabad, Shayar Nagar, Murtazabad, Aliabad) lie within 2 km of it.

![The confluence in natural colour, 2016 vs 2022: the surge and the lake](figures/jonction_2016_2022.png)

**What this does not show:** flood depth, inundated area or actual damage. The villages are within 2 km of the flood path, which describes **proximity, not flooding**. Mapping a real flood zone would require a hydraulic model.

## Limitations

- **Resolution.** At 10 m per pixel, the bridge and individual houses are not visible. They are represented by symbols from OpenStreetMap.
- **Top-of-atmosphere reflectance.** It has no atmospheric correction. This is acceptable for a ratio index such as NDWI on a single scene, but values are not directly comparable to surface-reflectance studies.
- **Lake area is a minimum.** Floating ice is excluded, and 30 April may not be the lake's maximum: the 5 May image, closer to the outburst, is partly cloudy.
- **The NDWI threshold was tuned on this scene.** It is not a transferable rule.
- **The slope comes from NASADEM (c. 2000),** before the surge. The present-day surface of the glacier differs.
- **Manual digitizing.** The fronts carry an uncertainty of about ±20–30 m, larger where debris cover hides the ice edge.
- **No field validation.** OpenStreetMap completeness in the area is unknown.

## Reproduce

```bash
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
earthengine authenticate          # requires a Google Earth Engine account and cloud project
```

1. In `01_images_ndwi.ipynb`, set your own Earth Engine project in `ee.Initialize(project=...)`, then run all cells. The notebook exports the three grey backgrounds (`data/*.tif`, not versioned) and the lake polygons.
2. Run `02_couches_enjeux.ipynb`. It reads the saved OSM snapshot by default and exports the exposure layers.
3. Open `carte_glof_shishper.qgz` in QGIS 4.2. Layer styles, map themes and the layout are stored in the project.

## Repository structure

```
├── 01_images_ndwi.ipynb        # Sentinel-2: grey backgrounds, NDWI lake detection
├── 02_couches_enjeux.ipynb     # OpenStreetMap: flood path, KKH, bridge, exposed villages
├── data/                       # inputs and vector outputs (rasters are regenerated, not versioned)
├── figures/                    # figures used in this README
├── carte_glof_shishper.qgz     # QGIS project: styles, map themes, layout
└── carte_glof_shishper.pdf     # final map (tabloid)
```

## Credits and licences

Team project (three students) for GEO1112 *Système Terre 1*, Université de Montréal, fall 2026. This repository is maintained by Louvic Bélanger-Claveau. The Python code was written with the help of Claude Code.

- Code: MIT licence. Map and figures: CC BY 4.0.
- Contains modified Copernicus Sentinel-2 data (2016, 2022). NASADEM: NASA. Natural Earth: public domain.
- © OpenStreetMap contributors. Data available under the Open Database License (ODbL). The derived layers in `data/` remain under ODbL.

## References

- Bhambri, R. et al. (2020). The hazardous 2017–2019 surge and river damming by Shispare Glacier, Karakoram. *Scientific Reports*, 10, 4685. https://doi.org/10.1038/s41598-020-61277-8
- Charles, K. (2022, June 10). Timely warnings avert loss of life from surging glacier in Pakistan. *Dialogue Earth*. https://dialogue.earth/en/climate/timely-warnings-avert-loss-of-life-shishper-glacier-pakistan/
- Collier, E. et al. (2015). Impact of debris cover on glacier ablation and atmosphere–glacier feedbacks in the Karakoram. *The Cryosphere*, 9, 1617–1632. https://doi.org/10.5194/tc-9-1617-2015
- Hewitt, K. (2005). The Karakoram Anomaly? Glacier expansion and the 'elevation effect', Karakoram Himalaya. *Mountain Research and Development*, 25(4), 332–340.
- Hussain, W. & Khan, M. A. (2023). Climate change-induced glacial lake outburst floods in Hunza Valley of Pakistan. *Environment, Development and Sustainability*, 26, 11515–11539. https://doi.org/10.1007/s10668-023-03396-6
- McFeeters, S. K. (1996). The use of the Normalized Difference Water Index (NDWI) in the delineation of open water features. *International Journal of Remote Sensing*, 17(7), 1425–1432.
- Mondal, S. K. et al. (2023). Causes and effects of Shisper glacial lake outburst flood event in Karakoram in 2022. *Geomatics, Natural Hazards and Risk*, 14(1), 2264460. https://doi.org/10.1080/19475705.2023.2264460

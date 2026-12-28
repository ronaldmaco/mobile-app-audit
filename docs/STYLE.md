# Visual style

One idea, taken from the method: **the reported bug is one cell of the impact map.** The rest of the map is the work.

- **The drawing is the information.** The banner is an impact map: the reported bug, two more places broken by the same cause, one cell not tested and the rest working. It is an illustration, not a measured result, and shows no figures.
- **Strong colour only for what is broken.** What works stays quiet.
- **Never colour alone.** Each state has its own shape, so the map also reads in grey.
- **"Not tested" is always drawn.** Leaving it out would look like a pass.
- **Few words, no decoration.** No gradients and no emoji in headings. System fonts only.

| Use | Shape | Day | Night |
|---|---|---|---|
| Background | | `#f3f5f9` | `#121826` |
| Text | | `#172033` | `#e8ecf4` |
| Secondary text, "not tested" | Dashed outline, empty | `#4a566b` | `#a3afc2` |
| Works | Quiet cell with a tick | `#dbe2ec`, tick `#4f6480` | `#263145`, tick `#8fa3c0` |
| Reported bug | Solid cell with a cross | `#b93815` | `#ff8a65` |
| Same cause | Outlined cell with a cross | `#b93815` | `#ff8a65` |

Text and marks have a contrast of at least 4.5 to 1 with what is behind them, in both modes. Check it again after changing a colour.

`assets/banner-day.svg` and `assets/banner-night.svg` follow the reader's GitHub theme. `assets/social-preview.png` (1280 x 640) is the image for shared links; it is uploaded by hand in the repository settings.

# Classic (VRS) Aircraft Silhouettes

This repository focuses on **basic ICAO type designator** silhouettes: one generic icon per aircraft **type**, named like the usual VRS / tar1090 convention (for example `A320.bmp`, `B738.bmp`). That keeps lookup simple—match the reported type code to a single file. It is **not** aimed at per-operator liveries, per-registration specials, or other artwork that needs airline or registration-aware rules and a much larger, shifting file set.

The sections below list where to get packs, typical VRS / tar1090 usage, and (for rikgale) what is mirrored here versus what you should pull from upstream when you need richer matching.

## About these silhouettes

These assets are **old and low resolution** by modern standards: they were drawn for **Virtual Radar Server**, which used small side-view bitmaps so maps stayed fast on the hardware of the era. The format and naming stuck around because it is simple and well understood.

**tar1090** and similar ADS-B map stacks still ship or accept this same silhouette set today. You will not get crisp, high-DPI aircraft art—but you **do** get coverage for a **very large number of ICAO type codes** and variants, which is why the packs remain popular despite the pixel count.


## Sources

### Fuzz The Pi Guy

- **Silhouettes page:** [fuzzthepiguy.tech/silhouettes/](https://fuzzthepiguy.tech/silhouettes/)
- **Google Drive (flags & silhouettes):** [VRS flags and sil — Google Drive](https://drive.google.com/drive/folders/1lJvGq0UbSXZCKn7ynHGcx16JoP2bcSSf?usp=sharing)

The page links a download (“VRS Download”) and the Drive folder contains **Aircraft Silhouettes** and **Operator Logos** subfolders you can download.

### rikgale — VRSOperatorFlags (GitHub)

- **Repository:** [github.com/rikgale/VRSOperatorFlags](https://github.com/rikgale/VRSOperatorFlags)

Upstream offers **more than type-only silhouettes**: **operator logos**, **operator- and type-specific silhouettes**, combined naming schemes, and CSVs that describe those mappings (e.g. `OperatorFlagsList.csv`). Those are useful if your stack resolves art by airline or operator-plus-type, but they add **complexity**—more files, different lookup rules, and more to update when upstream changes. This repo sticks to the plain **type designator** silhouette zips and `Silhouettes.csv`; pull the rest straight from [VRSOperatorFlags](https://github.com/rikgale/VRSOperatorFlags) when you need that behaviour.

Maintained packs there include **Silhouettes.zip**, transparent and DV variants, **operator flags**, operator/type sils, and related listings. See that repo’s README for full filenames and folder names (`Silhouettes`, `OperatorFlags`, etc.).

### Vendored copy under `rikgale/`

This repo includes a mirror of only the **type-designator** silhouette artifacts from **VRSOperatorFlags** (GPL-3.0)—not the operator-logo or operator/type packs.

**Silhouettes vs transparent vs DV**

| Pack | What it is |
|------|------------|
| **Silhouettes** | Regular **side-view** silhouette—the classic filled / VRS-style side profile. |
| **TransparentSilhouettes** | Same **side view** as above, but the image uses a **transparent** background instead of a solid colour. |
| **DVSilhouettes** | **Filled** (non-transparent) images that include both the **side-view** silhouette and a **down-view** (planform) icon in one file—same dual-view idea as the transparent DV pack, for stacks that want opaque backgrounds. |
| **TransparentDVSilhouettes** | **Transparent**; each image combines the **side-view** silhouette with a small **down-view** (planform) icon so you get both the usual side sil and a top-down hint in one file—where your map stack supports DV assets. |

| Path | Upstream file |
|------|----------------|
| `rikgale/Silhouettes.csv` | `Silhouettes.csv` |
| `rikgale/Silhouettes/` | contents of `Silhouettes.zip` |
| `rikgale/TransparentSilhouettes/` | contents of `TransparentSilhouettes.zip` |
| `rikgale/DVSilhouettes/` | contents of `DVSilhouettes.zip` |
| `rikgale/TransparentDVSilhouettes/` | contents of `TransparentDVSilhouettes.zip` |

Refresh from GitHub (overwrites those paths):

```bash
./scripts/update-rikgale.sh
```

Requires `curl` and `unzip`. Zips are cached under `rikgale/.downloads/` (gitignored); commit the extracted folders and CSV when you want to update the repo.

## License and attribution

Licensing differs by pack. Check each source:

- **VRSOperatorFlags** is distributed under **GPL-3.0** — see [its LICENSE](https://github.com/rikgale/VRSOperatorFlags/blob/main/LICENSE).
- Other collections may have their own terms; use them according to the author’s instructions.

When redistributing or merging artwork, respect the original licenses and give credit where required.

## Disclaimer

**Fuzz The Pi Guy / Drive:** use the official links above.

**rikgale:** `rikgale/` is a vendored subset from [VRSOperatorFlags](https://github.com/rikgale/VRSOperatorFlags); keep license and attribution when redistributing.

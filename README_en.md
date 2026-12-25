# Z-CVTool

> **Z-series open-source navigation**: this project is part of the Z-series open-source ecosystem. Project entry [zpascal.net/capability/cvtool.html](https://zpascal.net/capability/cvtool.html) · Capability and download overview [zpascal.net](https://zpascal.net/) · Desktop workbench [Z-Studio](https://zpascal.net/zstudio.html) · GitHub [@PassByYou888](https://github.com/PassByYou888) · Feedback [Issues](https://github.com/PassByYou888/Z-CVTool/issues)

> Chinese version: [README.md](README.md) | English version: [README_en.md](README_en.md)

> **Development philosophy: human-centered, AI-assisted.** All of Lao Zhang's projects follow this principle: without AI, people can still competently take over and continue the existing development. For example, you can take a repository's code and carry on development completely independently of AI, relying on the source code, documentation and standard engineering workflows; AI is a force that accelerates development, not a barrier to taking over a project.

**A standalone image-processing and computer-vision toolbox in pure Object Pascal (Delphi / Free Pascal): 60 `Z.MemoryRaster.CVTOOL.*` units cover filtering, morphology, edges, thresholding, corners, feature detectors, template matching, Hough transforms, contours and connected components, segmentation, geometric transforms, optical flow, QR codes and EAN-13 barcodes. It depends only on the raster and render engines, and ships 78 runnable Lazarus lab benches with a screenshot for each.**

[Chinese](README.md) · English

---

## What this is

Z-CVTool is the self-contained open-source extraction of the CVTOOL layer from the upstream Z Render tree. `src/` holds 60 `Z.MemoryRaster.CVTOOL.*` units (31,406 lines of Pascal) written from public image-processing and computer-vision literature with OpenCV-style function semantics. `dep/` is the minimal compile-time closure with only the base library, the raster engine and the render engine. `demo/` contains 78 Lazarus / LCL lab benches; every one can run unattended via `--selftest` and produce a UI screenshot.

- **CV first, broad operator coverage** — arithmetic and logic, colour spaces (Gray / HSV / HLS / channel split and merge / LUT / normalise), blur and filters (Box / Gaussian / Median / Bilateral / separable convolution / Gabor / Sobel / Scharr / Laplacian), morphology (binary / grey / distance transform), thresholding (global / Otsu / adaptive / CLAHE), edges (Canny), corners (Harris / Shi-Tomasi / FAST), features (ORB / BRISK / SIFT / SURF / HOG), matching and geometry estimation (six template-matching methods, homography, affine, RANSAC, camera model and undistortion), Hough transforms (lines / circles), contours and shapes (findContours / convex hull / fitting / Hu moments / shape matching), connected components and blobs, segmentation (flood fill / K-means / watershed / GrabCut / MSER), resampling and warping (resize / pyramids / affine / perspective / remap / polar / flip, rotate, concat), optical flow and phase correlation, inpainting and seamless cloning, QR decoding and EAN-13 barcode decoding.
- **Only the raster and render engines** — `dep/raster/` (216 files, 157 `.pas`) is the `Z.MemoryRaster` raster container with in-memory JPEG / PNG / WEBP / JPEG-LS codecs, the AGG anti-aliased rasteriser and bitmap-font rasterisation. `dep/render/` is just `Z.DrawEngine.pas` (2D drawing core) and `Z.DrawEngine.LCL.OpenGL.pas` (LCL OpenGL canvas backend). `dep/base/` (86 files) is the minimal Z base library. FFmpeg, H.264 / H.265, MiniAudio, Opus, GBK and other Z family modules are not included.
- **One working plane, `TRasterPlane8`** — every operator works on a single-channel 8-bit plane (row-major, no padding, exactly `Width * Height` bytes). `BuildFromRaster` / `ToRaster` bridge to and from `TMRaster` image objects, so intermediate results never need to be encoded to files.
- **The 78 demos are the documentation** — 17 overview and classic-pipeline benches (`_601`–`_617`) chain operators into complete workflows, and 61 per-unit parameter benches (`_618`–`_678`) put each adjustable knob on its own interactive cards. Every window uses a font of at least 12pt and spells out its purpose and click path; all screenshots are laid out at the end of this file.
- **Both compilers pass a smoke build** — Free Pascal 3.2.2 Win64 (`-Mdelphi -O2`): 253 units, 426,369 lines, 30.5 s. Delphi 13 `dcc64` 37.0: 254 units, 431,993 lines, 15.14 s.

Good fits: local image-processing pipelines in Delphi / Lazarus desktop software, machine-vision preprocessing (thresholding, morphology, contour measurement, template localisation, code reading), algorithm teaching and parameter-tuning benches, and an upper CV toolbox over Z-Raster. If you only need image decode / encode / drawing, use [Z-Raster](https://github.com/PassByYou888/Z-Raster) directly.

---

## Repository layout

- `src/` — the CV core: 60 `Z.MemoryRaster.CVTOOL.*.pas` units, 31,406 lines. Unit map and line counts: [`docs/units.md`](docs/units.md).
- `dep/` — minimal dependency closure: 304 files (195 `.pas`, 105 `.inc`, 2 `.obj`, 1 `.rc`, 1 `.RES`), 286,012 lines. See [`dep/README_en.md`](dep/README_en.md).
- `docs/` — documentation index, `TRasterPlane8` conventions and a minimal example ([`docs/README_en.md`](docs/README_en.md)), and the 60-unit map ([`docs/units.md`](docs/units.md)).
- `demo/` — 78 `_NNN_CvTool_*` projects (`.lpi` / `.lpr` / `.res` / `.lfm` / `.pas` / `*Page.pas`), the shared `Common/` shell, 11 real test assets in `assets/`, build and self-test scripts, `pmmake.pms`, and 78 JPG screenshots in `screenshots/`. See [`demo/README_en.md`](demo/README_en.md).
- `source-data/` — auditable build inputs: the CodeBuilder export configuration and the PascalUnitRewriter (PRP) job, models and reports; see [`source-data/README_en.md`](source-data/README_en.md).
- `LICENSES/` — seven third-party licence texts and an index; attributions, modification notes and residual risks are in [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).
- `LICENSE` (GPL-3.0), `README.md`, `llms.txt`, `.gitattributes`, `.gitignore`.

---

## Minimal integration

Add `src`, `dep/base`, `dep/raster` and `dep/render` to the compiler unit search path (the Delphi Library Path, or FPC `-Fu` / `-Fi`) and reference the units you need in `uses`. The example below loads a PNG, builds a binary mask with automatic Otsu thresholding and saves the mask as PNG:

```pascal
uses
  Z.Core, Z.MemoryRaster, Z.MemoryRaster.CVTOOL.Base, Z.MemoryRaster.CVTOOL.Threshold;

var
  Src, OutRaster: TMRaster;
  Plane, Mask: TRasterPlane8;
  T: Byte;
begin
  Src := NewRaster;
  try
    Src.LoadFromFile('input.png');

    Plane := TRasterPlane8.Create;
    Mask := TRasterPlane8.Create;
    try
      Plane.BuildFromRaster(Src);              // default (R+G+B)/3 grey
      T := OtsuThresholdPlane(Plane);          // automatic Otsu threshold
      ThresholdPlaneTo(Plane, Mask, T, 255);   // default ttBinary: > T becomes 255, otherwise 0

      OutRaster := Mask.ToRaster;
      try
        OutRaster.SaveToPNGFile('output.png');
      finally
        DisposeObject(OutRaster);
      end;
    finally
      DisposeObject(Plane);
      DisposeObject(Mask);
    end;
  finally
    DisposeObject(Src);
  end;
end;
```

Note that the default grey conversion in `Z.MemoryRaster` is the arithmetic mean `(R + G + B) / 3`, not BT.601; call `gmLuma` explicitly when comparing against OpenCV. Signatures, edge cases and further conventions live in `docs/README_en.md` and the unit comments; a complete runnable example is `demo/_602_CvTool_GrayThreshold/`.

---

## Build and verification

From the repository root (requires Lazarus 2.x / 3.x, which bundles FPC 3.2.2):

```powershell
powershell -ExecutionPolicy Bypass -File demo\Build_Demos.ps1
powershell -ExecutionPolicy Bypass -File demo\Run_Demos.ps1
```

`Build_Demos.ps1` calls `lazbuild` on all 78 `.lpi` projects in turn (executables go to `demo\Binary`, shared units to `demo\Temp\lib\shared`), then copies the inputs declared in each page from `demo\assets\` next to the executable. `Run_Demos.ps1` runs all 78 with `--selftest`, checks exit codes and `<project>_selftest.txt`, and writes the summary to `demo\Temp\selftest_summary.txt`. `demo\pmmake.pms` is the equivalent pmmake description and regenerates the `.lpi` files with `pmmake demo\pmmake.pms`.

Measured for this release (Windows x64):

- CodeBuilder export: 5 rules, 364 files selected and exported (`src` 60, `dep/base` 86, `dep/raster` 216, `dep/render` 2), 219 `{$I ...Z.Define.inc}` directives normalised, 0 bad directives, 0 errors.
- PascalUnitRewriter (PRP): the namespace is unchanged in this round, so the job has empty `units` / `symbols` / `custom` lists and is an identity run. All 877 reviewed files under the repository were compared by MD5; after writing back 2 demo project files that were normalised (line endings unified to CRLF), the difference is 0.
- Free Pascal 3.2.2 Win64 smoke build (`-Mdelphi -O2`, repository paths only, no external library paths): 253 units (60 CV units + 193 dependency units), 426,369 lines, 30.5 s, exit 0; excludes the LCL unit `Z.DrawEngine.LCL.OpenGL.pas`.
- Delphi 13 (Studio 37.0) `dcc64` Win64 smoke build: 254 units (60 + 194, again without the LCL unit), 431,993 lines, 15.14 s, 254 `.dcu` files, exit 0; compile only, no Delphi executable is run. The Delphi branch additionally compiles `Z.MD5.pas` (with `Z.MD5_64.obj`) and `Z.Delphi.JsonDataObjects.pas`.
- Demo build and self-test: 78 `lazbuild` projects built 78/78; 78 `--selftest` runs passed 78/78 (exit=0, TOTAL_FAIL=0, result=PASS for every bench). Logs are archived under `source-data/verification/`.
- Screenshots: 78 `--selftest` UI PNGs (1460×980) were converted to quality-50 JPGs (`demo/screenshots/`) by a small `png2jpg` tool compiled against MemoryRaster; each JPEG header and dimensions were verified before the PNG was deleted. Measured size: PNG 17,407,361 bytes, JPG 8,739,807 bytes (for three text-dense benches, `_605`, `_606` and `_613`, the JPG is slightly larger than the PNG; the other 75 JPGs are smaller).
- Minimal example: the Otsu threshold sample in `docs/README_en.md` and this README was compiled and run on FPC 3.2.2 Win64 (input 720×540 test image, printed `OTSU=126` and wrote a binary PNG).

Verification boundary: only Windows x64 (FPC 3.2.2 / Delphi 13) was built and run. Linux, macOS and ARM are untested. `demo/` contains Lazarus / LCL projects only, with no Delphi demo projects. Demo self-tests exercise the main paths and typical parameters, not bit-exact equivalence with OpenCV; known differences (grey conversion, integral images and others) are listed in `docs/README_en.md`.

---

## Licensing and legal risk checklist (read before use)

The root `LICENSE` is GNU GPL v3.0. Before using, modifying or distributing this repository, assess the four points below yourself. **This checklist is not legal advice and makes no warranty of title.**

1. **GPL-3.0 obligations**: if you distribute the code (including modified versions) or link it into a program you distribute, GPL-3.0 requires you to provide the corresponding source and keep copyright and licence notices. Internal use or use in GPL-3.0-compatible projects is lower risk; evaluate your compliance path before closed-source commercial distribution.
2. **Third-party licences**: `dep/` is not entirely original to the author. It includes AGG 2.4 (AGG-2.4 licence), IJG JPEG (IJG licence), libwebp-derived code (BSD-3-Clause), CharLS reference logic (BSD-3-Clause), pascal_jls and JsonDataObjects (MIT), mbed TLS Blowfish (Apache-2.0) and MD5 x64 assembly (used here under LGPL-3.0-or-later). Full texts and per-item notes are in `LICENSES/` and `THIRD_PARTY_NOTICES.md`.
3. **Incompletely verified origins**: the original font licence of the built-in bitmap font `dep/raster/MemoryRaster_DefaultFont.RES` is not recorded; the Serpent / MARS / Twofish reference implementations noted in `Z.Cipher.imp_*.inc` carry no separate licence statement; the demo asset `demo/assets/cvtool_lena.png` is a public test image and not original to this repository. Replace or document them before commercial release.
4. **Algorithms and patents**: SIFT, SURF and related feature algorithms have a historical patent background (varying by jurisdiction and use). The GPL-3.0 licence covers copyright only and grants no patent licence or freedom-to-operate analysis; evaluate this yourself if you use those units commercially.
5. **No warranty**: the repository is provided "as is", without any express or implied warranty; verify numerical results, recognition rates and performance on your own data.

---

## Algorithms, copyright and patents

Of the 60 CVTOOL units in `src/`, 57 unit headers explicitly cite `Source of truth: modules/...` or `Ported from` and name OpenCV source files, which is evidence of OpenCV-derived/ported code. Those parts remain subject to OpenCV 4.x **Apache-2.0** (earlier 3.x: BSD-3-Clause) attribution, NOTICE, modification-statement and license obligations. The repository does not contain the full OpenCV project and does not link OpenCV shared libraries, but the affected units are not described here as wholly independent rewrites without OpenCV provenance. The raster codecs, AGG rasteriser and JPEG-LS path under `dep/raster/` are distributed under their respective upstream licences with original notices kept. Per-file attribution, upstream links, licence compatibility and modification notes are in `THIRD_PARTY_NOTICES.md`; third-party licence texts are in `LICENSES/`.

---

## Licence

GNU General Public License v3.0; see [`LICENSE`](LICENSE). Third-party licences: [`LICENSES/README.md`](LICENSES/README.md). For commercial licensing that is incompatible with GPL-3.0, contact the author.

---

## Related projects: the Z audio/video technology family

These repositories belong to the same Object Pascal family by Lao Zhang (PassByYou888). They have **no mandatory code dependency** on each other and can be used separately, but they form one technology stack; this repository is its image-processing and computer-vision branch.

- Raster and render foundation: [Z-Raster](https://github.com/PassByYou888/Z-Raster) — raster container, in-memory image codecs, AGG rasterisation and the 2D drawing engine; `dep/raster/` and `dep/render/` here come from this layer.
- Audio/video application framework (upper layer, gathers the codec libraries): [Z-MediaKit](https://github.com/PassByYou888/Z-MediaKit).
- Video support libraries: [Z-H264](https://github.com/PassByYou888/Z-H264), [Z-H265](https://github.com/PassByYou888/Z-H265).
- Audio support libraries: [MiniAudioPortPascal](https://github.com/PassByYou888/MiniAudioPortPascal), [Z-MP3](https://github.com/PassByYou888/Z-MP3), [Z-AAC](https://github.com/PassByYou888/Z-AAC), [Z-Flac](https://github.com/PassByYou888/Z-Flac), [Z-Opus](https://github.com/PassByYou888/Z-Opus).
- Build tooling: [Z-PasMake](https://github.com/PassByYou888/Z-PasMake) — the project generator and builder used by `demo/pmmake.pms`.

**Where this repository fits**: Z-CVTool sits on top of Z-Raster, taking its raster engine (`Z.MemoryRaster`, AGG, in-memory JPEG / PNG / WEBP / JPEG-LS codecs) and render engine (`Z.DrawEngine` and the LCL OpenGL backend) as its foundation and adding 60 CV operator units and 78 runnable lab benches. It does not depend on the video codecs or audio libraries; to process video frames or audio, combine it with Z-MediaKit, Z-H264, Z-H265 or the audio family — decode frames on the video side, hand them to the raster layer, then process them with the operators here.

---

## Technology Systems

Classified by source files:

- Rendering & Graphics (S09)
- Core Library (S01)

---

## Code Statistics

- Code lines (non-empty, non-comment): 291,341
- Physical lines: 374,697
- Code files: 602
- Language breakdown: Pascal 291,215 (100.0%); Shell/Bat/PS 126 (0.0%)
- Counting rules: code lines are non-empty, non-comment lines; binaries and form/project descriptor files are excluded.

---

## Hypothetical AI Regeneration Cost Estimate

> Note: This repository was not necessarily written entirely by AI; much of the code may be human-written. The figures below are only a hypothetical budget for regenerating the entire codebase with AI from scratch, not actual expenses. Based on December 2026 API list prices (1 USD ≈ 7.1 CNY), assuming daytime work (no DeepSeek off-peak discount) and, based on statistical estimates, an average of 3 or more failed attempts per project; here we conservatively assume 3 failures (1 success + 3 failed retries = 4 attempts in total), with 5x source tokens for input and 2x for output per attempt, excluding caching and Batch discounts.
>
> No project is conjured out of thin air: every project is built through repeated failures, setbacks, and retries, which is the normal way an AI agent develops software. Before agents and the AI era became mainstream, the author also frequently overturned his own designs and architectures; each overturn was a step forward, and each overturn meant starting over from scratch. Traces of this evolution can be seen in projects such as ZServer4D and in the path from ZNet to ZNetV2.

- Source size: about 3,579,565 tokens (estimated at 3.34 characters/token)
- Estimated token consumption: about 71,591,300 input tokens, about 28,636,520 output tokens
- DeepSeek (deepseek-v4-pro daytime): about ¥1,418 ($200)
- Claude (Claude Sonnet 5.5/5.6): about ¥3,050 ($430)
- GPT (GPT-6.2 Sol): about ¥3,050 ($430)

---

## Demo screenshots

All 78 images below were produced by running each bench with `--selftest` on Windows x64. The original PNGs were converted to same-named JPGs with MemoryRaster's `SaveToJpegYCbCrFile(..., 50)` and stored in `demo/screenshots/`. Each caption gives the project name, what the bench demonstrates and the unit tags it covers.

### Overview and classic pipelines (`_601`–`_617`, 17 benches)

**`_601_CvTool_Overview`** — CVTOOL capability board (tags: Base, Gaussian, Canny, ORB, Components).

![_601_CvTool_Overview — CVTOOL capability board](demo/screenshots/_601_CvTool_Overview.jpg)

**`_602_CvTool_GrayThreshold`** — Grey, colour and threshold (tags: Base, Threshold, Color).

![_602_CvTool_GrayThreshold — Grey, colour and threshold](demo/screenshots/_602_CvTool_GrayThreshold.jpg)

**`_603_CvTool_Filters`** — Denoise filters (tags: Family, Blur, Bilateral, Gaussian).

![_603_CvTool_Filters — Denoise filters](demo/screenshots/_603_CvTool_Filters.jpg)

**`_604_CvTool_Edges`** — Edge operators (tags: Family, Deriv, Canny).

![_604_CvTool_Edges — Edge operators](demo/screenshots/_604_CvTool_Edges.jpg)

**`_605_CvTool_Morphology`** — Morphology operators (tags: Family, Morph).

![_605_CvTool_Morphology — Morphology operators](demo/screenshots/_605_CvTool_Morphology.jpg)

**`_606_CvTool_Components`** — Components and moments (tags: Family, Components, Distance, Moments).

![_606_CvTool_Components — Components and moments](demo/screenshots/_606_CvTool_Components.jpg)

**`_607_CvTool_Geometry`** — Resample and warp (tags: Family, Resize, Pyr, Warp, Remap).

![_607_CvTool_Geometry — Resample and warp](demo/screenshots/_607_CvTool_Geometry.jpg)

**`_608_CvTool_Corners`** — Corner detectors (tags: Family, Corner, Fast).

![_608_CvTool_Corners — Corner detectors](demo/screenshots/_608_CvTool_Corners.jpg)

**`_609_CvTool_Matching`** — ORB and BRISK matching (tags: Family, Orb, Brisk).

![_609_CvTool_Matching — ORB and BRISK matching](demo/screenshots/_609_CvTool_Matching.jpg)

**`_610_CvTool_SiftSurf`** — SIFT and SURF (tags: Family, Sift, Surf).

![_610_CvTool_SiftSurf — SIFT and SURF](demo/screenshots/_610_CvTool_SiftSurf.jpg)

**`_611_CvTool_Hough`** — Hough circles (tags: Family, Hough).

![_611_CvTool_Hough — Hough circles](demo/screenshots/_611_CvTool_Hough.jpg)

**`_612_CvTool_TemplateMatch`** — Template matching (tags: Family, TemplateMatch).

![_612_CvTool_TemplateMatch — Template matching](demo/screenshots/_612_CvTool_TemplateMatch.jpg)

**`_613_CvTool_Codes`** — QR and EAN-13 (tags: Family, QRCode, Barcode).

![_613_CvTool_Codes — QR and EAN-13](demo/screenshots/_613_CvTool_Codes.jpg)

**`_614_CvTool_InpaintClahe`** — Inpaint and CLAHE (tags: Family, Inpaint, Clahe).

![_614_CvTool_InpaintClahe — Inpaint and CLAHE](demo/screenshots/_614_CvTool_InpaintClahe.jpg)

**`_615_CvTool_MserBlobHog`** — MSER, blobs and HOG (tags: Family, Mser, BlobDetector, HOG).

![_615_CvTool_MserBlobHog — MSER, blobs and HOG](demo/screenshots/_615_CvTool_MserBlobHog.jpg)

**`_616_CvTool_Pipeline`** — One pipeline, end to end.

![_616_CvTool_Pipeline — One pipeline, end to end](demo/screenshots/_616_CvTool_Pipeline.jpg)

**`_617_CvTool_Invariants`** — Invariants and exactness (tags: Moments, DistanceTransform, Color).

![_617_CvTool_Invariants — Invariants and exactness](demo/screenshots/_617_CvTool_Invariants.jpg)

### Per-unit parameter benches (`_618`–`_678`, 61 benches)

**`_618_CvTool_Resample`** — Resampling: kernels, aliasing, pyramids (tags: Resize, Pyr).

![_618_CvTool_Resample — Resampling: kernels, aliasing, pyramids](demo/screenshots/_618_CvTool_Resample.jpg)

**`_619_CvTool_BinaryDesc`** — Binary descriptors: Brisk and Orb (tags: Brisk, Orb).

![_619_CvTool_BinaryDesc — Binary descriptors: Brisk and Orb](demo/screenshots/_619_CvTool_BinaryDesc.jpg)

**`_620_CvTool_ColorRange`** — Colour spaces and range masks (tags: Color, InRange).

![_620_CvTool_ColorRange — Colour spaces and range masks](demo/screenshots/_620_CvTool_ColorRange.jpg)

**`_621_CvTool_Arithmetic`** — Pixel arithmetic, LUT, normalise (tags: Arithmetic, LUT, Normalize).

![_621_CvTool_Arithmetic — Pixel arithmetic, LUT, normalise](demo/screenshots/_621_CvTool_Arithmetic.jpg)

**`_622_CvTool_Border`** — Border extrapolation and polar warp (tags: Border, WarpPolar).

![_622_CvTool_Border — Border extrapolation and polar warp](demo/screenshots/_622_CvTool_Border.jpg)

**`_623_CvTool_Contours`** — Contours, hulls and shape matching (tags: Contours, Shape).

![_623_CvTool_Contours — Contours, hulls and shape matching](demo/screenshots/_623_CvTool_Contours.jpg)

**`_624_CvTool_ShapeFit`** — Fitting geometry to contours (tags: Shape, Contours).

![_624_CvTool_ShapeFit — Fitting geometry to contours](demo/screenshots/_624_CvTool_ShapeFit.jpg)

**`_625_CvTool_Histogram`** — Histograms, statistics, reductions.

![_625_CvTool_Histogram — Histograms, statistics, reductions](demo/screenshots/_625_CvTool_Histogram.jpg)

**`_626_CvTool_Segment`** — Flood fill, k-means, watershed, grabcut.

![_626_CvTool_Segment — Flood fill, k-means, watershed, grabcut](demo/screenshots/_626_CvTool_Segment.jpg)

**`_627_CvTool_GeometryOps`** — Flip, transpose, rotate, concat, subpix.

![_627_CvTool_GeometryOps — Flip, transpose, rotate, concat, subpix](demo/screenshots/_627_CvTool_GeometryOps.jpg)

**`_628_CvTool_Filters2D`** — Custom kernels, separable, variance, gabor.

![_628_CvTool_Filters2D — Custom kernels, separable, variance, gabor](demo/screenshots/_628_CvTool_Filters2D.jpg)

**`_629_CvTool_Motion3D`** — Phase correlate, optical flow, homography, projection.

![_629_CvTool_Motion3D — Phase correlate, optical flow, homography, projection](demo/screenshots/_629_CvTool_Motion3D.jpg)

**`_630_CvTool_PhotoColor`** — Otsu, Hough lines, seamless clone, HLS.

![_630_CvTool_PhotoColor — Otsu, Hough lines, seamless clone, HLS](demo/screenshots/_630_CvTool_PhotoColor.jpg)

**`_631_CvTool_ChannelsAlg`** — Channels and linear algebra.

![_631_CvTool_ChannelsAlg — Channels and linear algebra](demo/screenshots/_631_CvTool_ChannelsAlg.jpg)

**`_632_CvTool_DerivModes`** — Derivative kernels, threshold modes, undistortion.

![_632_CvTool_DerivModes — Derivative kernels, threshold modes, undistortion](demo/screenshots/_632_CvTool_DerivModes.jpg)

**`_633_CvTool_Pyramid`** — Gaussian pyramid, exactly.

![_633_CvTool_Pyramid — Gaussian pyramid, exactly](demo/screenshots/_633_CvTool_Pyramid.jpg)

**`_634_CvTool_Clahe`** — CLAHE, tile by tile.

![_634_CvTool_Clahe — CLAHE, tile by tile](demo/screenshots/_634_CvTool_Clahe.jpg)

**`_635_CvTool_FloodFill`** — Flood fill, by the rules.

![_635_CvTool_FloodFill — Flood fill, by the rules](demo/screenshots/_635_CvTool_FloodFill.jpg)

**`_636_CvTool_GrabCut`** — GrabCut convergence.

![_636_CvTool_GrabCut — GrabCut convergence](demo/screenshots/_636_CvTool_GrabCut.jpg)

**`_637_CvTool_Bilateral`** — Bilateral, knob by knob.

![_637_CvTool_Bilateral — Bilateral, knob by knob](demo/screenshots/_637_CvTool_Bilateral.jpg)

**`_638_CvTool_HoughGrid`** — Hough accumulator resolution.

![_638_CvTool_HoughGrid — Hough accumulator resolution](demo/screenshots/_638_CvTool_HoughGrid.jpg)

**`_639_CvTool_CannyParams`** — Canny: aperture, hysteresis, L1 or L2.

![_639_CvTool_CannyParams — Canny: aperture, hysteresis, L1 or L2](demo/screenshots/_639_CvTool_CannyParams.jpg)

**`_640_CvTool_KMeans`** — K-means quantization: how many levels?.

![_640_CvTool_KMeans — K-means quantization: how many levels?](demo/screenshots/_640_CvTool_KMeans.jpg)

**`_641_CvTool_Watershed`** — Watershed: markers decide the basins.

![_641_CvTool_Watershed — Watershed: markers decide the basins](demo/screenshots/_641_CvTool_Watershed.jpg)

**`_642_CvTool_HuMatch`** — Hu moments: rotate, scale, match.

![_642_CvTool_HuMatch — Hu moments: rotate, scale, match](demo/screenshots/_642_CvTool_HuMatch.jpg)

**`_643_CvTool_Surf`** — SURF: threshold, octaves and invariance.

![_643_CvTool_Surf — SURF: threshold, octaves and invariance](demo/screenshots/_643_CvTool_Surf.jpg)

**`_644_CvTool_Inpaint`** — Inpaint: radius, hole width and method.

![_644_CvTool_Inpaint — Inpaint: radius, hole width and method](demo/screenshots/_644_CvTool_Inpaint.jpg)

**`_645_CvTool_QrRobust`** — QR: blur, scale, quiet zone, noise.

![_645_CvTool_QrRobust — QR: blur, scale, quiet zone, noise](demo/screenshots/_645_CvTool_QrRobust.jpg)

**`_646_CvTool_BarcodeWalls`** — Barcode: module width, rows, blur, tilt.

![_646_CvTool_BarcodeWalls — Barcode: module width, rows, blur, tilt](demo/screenshots/_646_CvTool_BarcodeWalls.jpg)

**`_647_CvTool_HogGrid`** — HOG: cell, block stride, bins.

![_647_CvTool_HogGrid — HOG: cell, block stride, bins](demo/screenshots/_647_CvTool_HogGrid.jpg)

**`_648_CvTool_FlowParams`** — Optical flow: window, levels, threshold.

![_648_CvTool_FlowParams — Optical flow: window, levels, threshold](demo/screenshots/_648_CvTool_FlowParams.jpg)

**`_649_CvTool_ThresholdModes`** — Threshold: level, auto, polarity.

![_649_CvTool_ThresholdModes — Threshold: level, auto, polarity](demo/screenshots/_649_CvTool_ThresholdModes.jpg)

**`_650_CvTool_MorphShapes`** — Morphology: shape, size, iteration.

![_650_CvTool_MorphShapes — Morphology: shape, size, iteration](demo/screenshots/_650_CvTool_MorphShapes.jpg)

**`_651_CvTool_ComponentLabels`** — Components: connectivity, area, stats.

![_651_CvTool_ComponentLabels — Components: connectivity, area, stats](demo/screenshots/_651_CvTool_ComponentLabels.jpg)

**`_652_CvTool_HoughBins`** — Hough: rho step, theta step, votes.

![_652_CvTool_HoughBins — Hough: rho step, theta step, votes](demo/screenshots/_652_CvTool_HoughBins.jpg)

**`_653_CvTool_ResizeMethods`** — Resize: nearest, linear, area, cubic.

![_653_CvTool_ResizeMethods — Resize: nearest, linear, area, cubic](demo/screenshots/_653_CvTool_ResizeMethods.jpg)

**`_654_CvTool_BlurKernels`** — Blur: box, gaussian, median, bilateral.

![_654_CvTool_BlurKernels — Blur: box, gaussian, median, bilateral](demo/screenshots/_654_CvTool_BlurKernels.jpg)

**`_655_CvTool_RemapWarp`** — Remap vs warpAffine.

![_655_CvTool_RemapWarp — Remap vs warpAffine](demo/screenshots/_655_CvTool_RemapWarp.jpg)

**`_656_CvTool_DistanceFields`** — Distance: L1, L2 and chamfer.

![_656_CvTool_DistanceFields — Distance: L1, L2 and chamfer](demo/screenshots/_656_CvTool_DistanceFields.jpg)

**`_657_CvTool_ChannelPlanes`** — Channels: split, merge, alpha.

![_657_CvTool_ChannelPlanes — Channels: split, merge, alpha](demo/screenshots/_657_CvTool_ChannelPlanes.jpg)

**`_658_CvTool_AffineFit`** — Affine and perspective fit.

![_658_CvTool_AffineFit — Affine and perspective fit](demo/screenshots/_658_CvTool_AffineFit.jpg)

**`_659_CvTool_FilterExtra`** — Separable, squared box, Gabor.

![_659_CvTool_FilterExtra — Separable, squared box, Gabor](demo/screenshots/_659_CvTool_FilterExtra.jpg)

**`_660_CvTool_PolarShift`** — Polar: rotation becomes a shift.

![_660_CvTool_PolarShift — Polar: rotation becomes a shift](demo/screenshots/_660_CvTool_PolarShift.jpg)

**`_661_CvTool_Accumulators`** — Accumulate, reduce, sort.

![_661_CvTool_Accumulators — Accumulate, reduce, sort](demo/screenshots/_661_CvTool_Accumulators.jpg)

**`_662_CvTool_ShapeMetric`** — MatchShapes: what it ignores.

![_662_CvTool_ShapeMetric — MatchShapes: what it ignores](demo/screenshots/_662_CvTool_ShapeMetric.jpg)

**`_663_CvTool_GreyMorph`** — Grey morphology: the probe wins.

![_663_CvTool_GreyMorph — Grey morphology: the probe wins](demo/screenshots/_663_CvTool_GreyMorph.jpg)

**`_664_CvTool_ColorSpaces`** — Colour spaces: HSV, HLS, back.

![_664_CvTool_ColorSpaces — Colour spaces: HSV, HLS, back](demo/screenshots/_664_CvTool_ColorSpaces.jpg)

**`_665_CvTool_PyramidRecon`** — Pyramids: what Laplacian puts back.

![_665_CvTool_PyramidRecon — Pyramids: what Laplacian puts back](demo/screenshots/_665_CvTool_PyramidRecon.jpg)

**`_666_CvTool_MomentOrientation`** — Moments: which way the blob points.

![_666_CvTool_MomentOrientation — Moments: which way the blob points](demo/screenshots/_666_CvTool_MomentOrientation.jpg)

**`_667_CvTool_TransformAlgebra`** — Affine algebra: order, pivot, inverse.

![_667_CvTool_TransformAlgebra — Affine algebra: order, pivot, inverse](demo/screenshots/_667_CvTool_TransformAlgebra.jpg)

**`_668_CvTool_StatsNorms`** — Statistics: norms, ties, 64 bit sums.

![_668_CvTool_StatsNorms — Statistics: norms, ties, 64 bit sums](demo/screenshots/_668_CvTool_StatsNorms.jpg)

**`_669_CvTool_NormalizeModes`** — Normalize: Alpha, Beta and four norms.

![_669_CvTool_NormalizeModes — Normalize: Alpha, Beta and four norms](demo/screenshots/_669_CvTool_NormalizeModes.jpg)

**`_670_CvTool_BlobFilters`** — Blobs: threshold, area, circularity.

![_670_CvTool_BlobFilters — Blobs: threshold, area, circularity](demo/screenshots/_670_CvTool_BlobFilters.jpg)

**`_671_CvTool_MserScale`** — MSER: delta, variation, both polarities.

![_671_CvTool_MserScale — MSER: delta, variation, both polarities](demo/screenshots/_671_CvTool_MserScale.jpg)

**`_672_CvTool_TemplateAlgebra`** — Template match: six methods, one peak.

![_672_CvTool_TemplateAlgebra — Template match: six methods, one peak](demo/screenshots/_672_CvTool_TemplateAlgebra.jpg)

**`_673_CvTool_SvdRank`** — PCA and SVD: rank, energy, conditioning.

![_673_CvTool_SvdRank — PCA and SVD: rank, energy, conditioning](demo/screenshots/_673_CvTool_SvdRank.jpg)

**`_674_CvTool_HomographyFit`** — Homography: four points, outliers, degenerate sets.

![_674_CvTool_HomographyFit — Homography: four points, outliers, degenerate sets](demo/screenshots/_674_CvTool_HomographyFit.jpg)

**`_675_CvTool_CameraModel`** — Camera model: Rodrigues, project, undistort.

![_675_CvTool_CameraModel — Camera model: Rodrigues, project, undistort](demo/screenshots/_675_CvTool_CameraModel.jpg)

**`_676_CvTool_SiftScale`** — SIFT: scale, orientation, descriptor.

![_676_CvTool_SiftScale — SIFT: scale, orientation, descriptor](demo/screenshots/_676_CvTool_SiftScale.jpg)

**`_677_CvTool_FastArc`** — FAST: the arc, the gate, the suppression.

![_677_CvTool_FastArc — FAST: the arc, the gate, the suppression](demo/screenshots/_677_CvTool_FastArc.jpg)

**`_678_CvTool_FlipAxis`** — Flip and transpose: mirrors, axes, handedness.

![_678_CvTool_FlipAxis — Flip and transpose: mirrors, axes, handedness](demo/screenshots/_678_CvTool_FlipAxis.jpg)

---

## About the author

Lao Zhang (PassByYou888), author of the Z family of open-source Pascal libraries. GitHub: <https://github.com/PassByYou888>.

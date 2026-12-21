# demo — seventy-eight Z-CVTool lab benches (Lazarus / Free Pascal)

All 78 LCL demos exercise the 60 `Z.MemoryRaster.CVTOOL.*` units in `src/`. They are split into an overview / classic pipeline block (`_601` to `_617`) and per-unit parameter labs (`_618` to `_678`). Every project depends only on `..\src`, `..\dep` and `demo\Common` inside the repository and builds with Lazarus / FPC (LCL). The demo shell paints on a `Z.DrawEngine.LCL.OpenGL` canvas and needs no third-party component packages beyond Lazarus' own `LCL` and `LazOpenGLContext`.

Every window uses at least 12 pt text and states its purpose and click path on screen. Every demo supports unattended self-testing: `<project>.exe --selftest` writes `<project>_selftest.txt`, `<project>_board.png`, `<project>_screen.png` and `<project>_run.log` next to the executable and exits with 0 or 1 according to the self-test result. All screenshots are laid out at the end of the repository front-page README, with the JPG files under `demo/screenshots/`.

## Build and run

From the repository root:

```powershell
powershell -ExecutionPolicy Bypass -File demo\Build_Demos.ps1
```

The script discovers all 78 `_NNN_CvTool_*` projects by folder name and builds each with `lazbuild`; intermediate units go to `demo\Temp\lib\shared` and executables to `demo\Binary`. It then scans each `*Page.pas` for `cvtool_<name>.png` requests and copies the matching photo from `demo\assets\` to `demo\Binary\<project>_<name>.png` (demos look up their inputs by executable name plus suffix). Append `-Run` to build and then call `demo\Run_Demos.ps1`, which runs `--selftest` on all 78 demos and checks exit codes. `demo\Binary` and `demo\Temp` are build outputs and are ignored by `.gitignore`.

A single demo can also be built or run directly:

```powershell
lazbuild demo\_601_CvTool_Overview\_601_CvTool_Overview.lpi
.\demo\Binary\_601_CvTool_Overview.exe --selftest
```

`demo\pmmake.pms` is the equivalent pmmake description (`pmmake demo\pmmake.pms --build --mode=Release`); the `.lpi` files are generated and corrected to relative paths by pmmake. Without pmmake installed, just run `Build_Demos.ps1`.

## Directory notes

- `Build_Demos.ps1` — unified build script for the 78 demos; also copies the test assets from `assets/` into `Binary/` under per-demo names.
- `Run_Demos.ps1` — runs `--selftest` on all 78 demos, checks exit codes and `<project>_selftest.txt`, and writes `demo/Temp/selftest_summary.txt`.
- `pmmake.pms` — pmmake description; `unitpath` covers `.`, `Common`, `..\src`, `..\dep\base`, `..\dep\raster`, `..\dep\render`.
- `Common/` — shared demo shell: `CvToolDemo.Kit.pas` (cards, board, sliders, assets and self-test output), `CvToolDemo.Canvas.pas`, `CvToolDemo.Page.pas`, `CvToolDemo.Surface.pas/.lfm`.
- `assets/` — 11 deduplicated real test images (`cvtool_lena.png`, `cvtool_shapes.png`, `cvtool_doc.png`, `cvtool_noisy.png`, `cvtool_template.png`, `cvtool_template_eye.png`, `cvtool_barcode.png`, `cvtool_qr.png`, `cvtool_inpaint.png`, `cvtool_inpaint_mask.png`, `cvtool_surf_a.png`).
- `screenshots/` — 78 JPEG (quality 50) UI screenshots produced by each demo's `--selftest` run; the source PNGs stay in `demo/Binary/<project>_screen.png` and are not committed.
- `_601_CvTool_Overview/` to `_678_CvTool_FlipAxis/` — the 78 demo projects; each folder holds `.lpi`, `.lpr`, `.res`, the form `.lfm/.pas` and `*Page.pas`.

## Demo list: overview and classic pipeline (`_601` to `_617`)

- **`_601_CvTool_Overview`** — CVTOOL capability board (6 cards; tags: Base,Gaussian,Canny,ORB,Components). Auto run: `_601_CvTool_Overview.exe --selftest`.
- **`_602_CvTool_GrayThreshold`** — Grey, colour and threshold (6 cards; tags: Base,Threshold,Color). Auto run: `_602_CvTool_GrayThreshold.exe --selftest`.
- **`_603_CvTool_Filters`** — Denoise filters (6 cards; tags: Family,Blur,Bilateral,Gaussian). Auto run: `_603_CvTool_Filters.exe --selftest`.
- **`_604_CvTool_Edges`** — Edge operators (7 cards; tags: Family,Deriv,Canny). Auto run: `_604_CvTool_Edges.exe --selftest`.
- **`_605_CvTool_Morphology`** — Morphology operators (8 cards; tags: Family,Morph). Auto run: `_605_CvTool_Morphology.exe --selftest`.
- **`_606_CvTool_Components`** — Components and moments (8 cards; tags: Family,Components,Distance,Moments). Auto run: `_606_CvTool_Components.exe --selftest`.
- **`_607_CvTool_Geometry`** — Resample and warp (8 cards; tags: Family,Resize,Pyr,Warp,Remap). Auto run: `_607_CvTool_Geometry.exe --selftest`.
- **`_608_CvTool_Corners`** — Corner detectors (8 cards; tags: Family,Corner,Fast). Auto run: `_608_CvTool_Corners.exe --selftest`.
- **`_609_CvTool_Matching`** — ORB and BRISK matching (7 cards; tags: Family,Orb,Brisk). Auto run: `_609_CvTool_Matching.exe --selftest`.
- **`_610_CvTool_SiftSurf`** — SIFT and SURF (8 cards; tags: Family,Sift,Surf). Auto run: `_610_CvTool_SiftSurf.exe --selftest`.
- **`_611_CvTool_Hough`** — Hough circles (6 cards; tags: Family,Hough). Auto run: `_611_CvTool_Hough.exe --selftest`.
- **`_612_CvTool_TemplateMatch`** — Template matching (8 cards; tags: Family,TemplateMatch). Auto run: `_612_CvTool_TemplateMatch.exe --selftest`.
- **`_613_CvTool_Codes`** — QR and EAN-13 (8 cards; tags: Family,QRCode,Barcode). Auto run: `_613_CvTool_Codes.exe --selftest`.
- **`_614_CvTool_InpaintClahe`** — Inpaint and CLAHE (9 cards; tags: Family,Inpaint,Clahe). Auto run: `_614_CvTool_InpaintClahe.exe --selftest`.
- **`_615_CvTool_MserBlobHog`** — MSER, blobs and HOG (9 cards; tags: Family,Mser,BlobDetector,HOG). Auto run: `_615_CvTool_MserBlobHog.exe --selftest`.
- **`_616_CvTool_Pipeline`** — One pipeline, end to end (10 cards). Auto run: `_616_CvTool_Pipeline.exe --selftest`.
- **`_617_CvTool_Invariants`** — Invariants and exactness (8 cards; tags: Moments,DistanceTransform,Color). Auto run: `_617_CvTool_Invariants.exe --selftest`.

## Demo list: per-unit parameter labs (`_618` to `_678`)

- **`_618_CvTool_Resample`** — Resampling: kernels, aliasing, pyramids (6 cards; tags: Resize,Pyr). Auto run: `_618_CvTool_Resample.exe --selftest`.
- **`_619_CvTool_BinaryDesc`** — Binary descriptors: Brisk and Orb (6 cards; tags: Brisk,Orb). Auto run: `_619_CvTool_BinaryDesc.exe --selftest`.
- **`_620_CvTool_ColorRange`** — Colour spaces and range masks (6 cards; tags: Color,InRange). Auto run: `_620_CvTool_ColorRange.exe --selftest`.
- **`_621_CvTool_Arithmetic`** — Pixel arithmetic, LUT, normalise (6 cards; tags: Arithmetic,LUT,Normalize). Auto run: `_621_CvTool_Arithmetic.exe --selftest`.
- **`_622_CvTool_Border`** — Border extrapolation and polar warp (6 cards; tags: Border,WarpPolar). Auto run: `_622_CvTool_Border.exe --selftest`.
- **`_623_CvTool_Contours`** — Contours, hulls and shape matching (6 cards; tags: Contours,Shape). Auto run: `_623_CvTool_Contours.exe --selftest`.
- **`_624_CvTool_ShapeFit`** — Fitting geometry to contours (6 cards; tags: Shape,Contours). Auto run: `_624_CvTool_ShapeFit.exe --selftest`.
- **`_625_CvTool_Histogram`** — Histograms, statistics, reductions (6 cards). Auto run: `_625_CvTool_Histogram.exe --selftest`.
- **`_626_CvTool_Segment`** — Flood fill, k-means, watershed, grabcut (6 cards). Auto run: `_626_CvTool_Segment.exe --selftest`.
- **`_627_CvTool_GeometryOps`** — Flip, transpose, rotate, concat, subpix (6 cards). Auto run: `_627_CvTool_GeometryOps.exe --selftest`.
- **`_628_CvTool_Filters2D`** — Custom kernels, separable, variance, gabor (6 cards). Auto run: `_628_CvTool_Filters2D.exe --selftest`.
- **`_629_CvTool_Motion3D`** — Phase correlate, optical flow, homography, projection (6 cards). Auto run: `_629_CvTool_Motion3D.exe --selftest`.
- **`_630_CvTool_PhotoColor`** — Otsu, Hough lines, seamless clone, HLS (6 cards). Auto run: `_630_CvTool_PhotoColor.exe --selftest`.
- **`_631_CvTool_ChannelsAlg`** — Channels and linear algebra (6 cards). Auto run: `_631_CvTool_ChannelsAlg.exe --selftest`.
- **`_632_CvTool_DerivModes`** — Derivative kernels, threshold modes, undistortion (6 cards). Auto run: `_632_CvTool_DerivModes.exe --selftest`.
- **`_633_CvTool_Pyramid`** — Gaussian pyramid, exactly (6 cards). Auto run: `_633_CvTool_Pyramid.exe --selftest`.
- **`_634_CvTool_Clahe`** — CLAHE, tile by tile (6 cards). Auto run: `_634_CvTool_Clahe.exe --selftest`.
- **`_635_CvTool_FloodFill`** — Flood fill, by the rules (6 cards). Auto run: `_635_CvTool_FloodFill.exe --selftest`.
- **`_636_CvTool_GrabCut`** — GrabCut convergence (6 cards). Auto run: `_636_CvTool_GrabCut.exe --selftest`.
- **`_637_CvTool_Bilateral`** — Bilateral, knob by knob (6 cards). Auto run: `_637_CvTool_Bilateral.exe --selftest`.
- **`_638_CvTool_HoughGrid`** — Hough accumulator resolution (6 cards). Auto run: `_638_CvTool_HoughGrid.exe --selftest`.
- **`_639_CvTool_CannyParams`** — Canny: aperture, hysteresis, L1 or L2 (6 cards). Auto run: `_639_CvTool_CannyParams.exe --selftest`.
- **`_640_CvTool_KMeans`** — K-means quantization: how many levels? (6 cards). Auto run: `_640_CvTool_KMeans.exe --selftest`.
- **`_641_CvTool_Watershed`** — Watershed: markers decide the basins (6 cards). Auto run: `_641_CvTool_Watershed.exe --selftest`.
- **`_642_CvTool_HuMatch`** — Hu moments: rotate, scale, match (6 cards). Auto run: `_642_CvTool_HuMatch.exe --selftest`.
- **`_643_CvTool_Surf`** — SURF: threshold, octaves and invariance (6 cards). Auto run: `_643_CvTool_Surf.exe --selftest`.
- **`_644_CvTool_Inpaint`** — Inpaint: radius, hole width and method (6 cards). Auto run: `_644_CvTool_Inpaint.exe --selftest`.
- **`_645_CvTool_QrRobust`** — QR: blur, scale, quiet zone, noise (6 cards). Auto run: `_645_CvTool_QrRobust.exe --selftest`.
- **`_646_CvTool_BarcodeWalls`** — Barcode: module width, rows, blur, tilt (6 cards). Auto run: `_646_CvTool_BarcodeWalls.exe --selftest`.
- **`_647_CvTool_HogGrid`** — HOG: cell, block stride, bins (6 cards). Auto run: `_647_CvTool_HogGrid.exe --selftest`.
- **`_648_CvTool_FlowParams`** — Optical flow: window, levels, threshold (6 cards). Auto run: `_648_CvTool_FlowParams.exe --selftest`.
- **`_649_CvTool_ThresholdModes`** — Threshold: level, auto, polarity (6 cards). Auto run: `_649_CvTool_ThresholdModes.exe --selftest`.
- **`_650_CvTool_MorphShapes`** — Morphology: shape, size, iteration (6 cards). Auto run: `_650_CvTool_MorphShapes.exe --selftest`.
- **`_651_CvTool_ComponentLabels`** — Components: connectivity, area, stats (6 cards). Auto run: `_651_CvTool_ComponentLabels.exe --selftest`.
- **`_652_CvTool_HoughBins`** — Hough: rho step, theta step, votes (6 cards). Auto run: `_652_CvTool_HoughBins.exe --selftest`.
- **`_653_CvTool_ResizeMethods`** — Resize: nearest, linear, area, cubic (6 cards). Auto run: `_653_CvTool_ResizeMethods.exe --selftest`.
- **`_654_CvTool_BlurKernels`** — Blur: box, gaussian, median, bilateral (6 cards). Auto run: `_654_CvTool_BlurKernels.exe --selftest`.
- **`_655_CvTool_RemapWarp`** — Remap vs warpAffine (6 cards). Auto run: `_655_CvTool_RemapWarp.exe --selftest`.
- **`_656_CvTool_DistanceFields`** — Distance: L1, L2 and chamfer (6 cards). Auto run: `_656_CvTool_DistanceFields.exe --selftest`.
- **`_657_CvTool_ChannelPlanes`** — Channels: split, merge, alpha (6 cards). Auto run: `_657_CvTool_ChannelPlanes.exe --selftest`.
- **`_658_CvTool_AffineFit`** — Affine and perspective fit (6 cards). Auto run: `_658_CvTool_AffineFit.exe --selftest`.
- **`_659_CvTool_FilterExtra`** — Separable, squared box, Gabor (6 cards). Auto run: `_659_CvTool_FilterExtra.exe --selftest`.
- **`_660_CvTool_PolarShift`** — Polar: rotation becomes a shift (6 cards). Auto run: `_660_CvTool_PolarShift.exe --selftest`.
- **`_661_CvTool_Accumulators`** — Accumulate, reduce, sort (6 cards). Auto run: `_661_CvTool_Accumulators.exe --selftest`.
- **`_662_CvTool_ShapeMetric`** — MatchShapes: what it ignores (6 cards). Auto run: `_662_CvTool_ShapeMetric.exe --selftest`.
- **`_663_CvTool_GreyMorph`** — Grey morphology: the probe wins (6 cards). Auto run: `_663_CvTool_GreyMorph.exe --selftest`.
- **`_664_CvTool_ColorSpaces`** — Colour spaces: HSV, HLS, back (6 cards). Auto run: `_664_CvTool_ColorSpaces.exe --selftest`.
- **`_665_CvTool_PyramidRecon`** — Pyramids: what Laplacian puts back (6 cards). Auto run: `_665_CvTool_PyramidRecon.exe --selftest`.
- **`_666_CvTool_MomentOrientation`** — Moments: which way the blob points (6 cards). Auto run: `_666_CvTool_MomentOrientation.exe --selftest`.
- **`_667_CvTool_TransformAlgebra`** — Affine algebra: order, pivot, inverse (6 cards). Auto run: `_667_CvTool_TransformAlgebra.exe --selftest`.
- **`_668_CvTool_StatsNorms`** — Statistics: norms, ties, 64 bit sums (6 cards). Auto run: `_668_CvTool_StatsNorms.exe --selftest`.
- **`_669_CvTool_NormalizeModes`** — Normalize: Alpha, Beta and four norms (6 cards). Auto run: `_669_CvTool_NormalizeModes.exe --selftest`.
- **`_670_CvTool_BlobFilters`** — Blobs: threshold, area, circularity (6 cards). Auto run: `_670_CvTool_BlobFilters.exe --selftest`.
- **`_671_CvTool_MserScale`** — MSER: delta, variation, both polarities (6 cards). Auto run: `_671_CvTool_MserScale.exe --selftest`.
- **`_672_CvTool_TemplateAlgebra`** — Template match: six methods, one peak (6 cards). Auto run: `_672_CvTool_TemplateAlgebra.exe --selftest`.
- **`_673_CvTool_SvdRank`** — PCA and SVD: rank, energy, conditioning (6 cards). Auto run: `_673_CvTool_SvdRank.exe --selftest`.
- **`_674_CvTool_HomographyFit`** — Homography: four points, outliers, degenerate sets (6 cards). Auto run: `_674_CvTool_HomographyFit.exe --selftest`.
- **`_675_CvTool_CameraModel`** — Camera model: Rodrigues, project, undistort (6 cards). Auto run: `_675_CvTool_CameraModel.exe --selftest`.
- **`_676_CvTool_SiftScale`** — SIFT: scale, orientation, descriptor (6 cards). Auto run: `_676_CvTool_SiftScale.exe --selftest`.
- **`_677_CvTool_FastArc`** — FAST: the arc, the gate, the suppression (6 cards). Auto run: `_677_CvTool_FastArc.exe --selftest`.
- **`_678_CvTool_FlipAxis`** — Flip and transpose: mirrors, axes, handedness (6 cards). Auto run: `_678_CvTool_FlipAxis.exe --selftest`.

## Screenshots

All 78 screenshots are embedded at the end of the repository front-page README; you can also open the [`screenshots/`](screenshots/) folder for the same-named JPG files.

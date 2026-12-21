# demo — 七十八台 Z-CVTool 实验台（Lazarus / Free Pascal）

这 78 台 LCL 演示全部围绕 `src/` 的 60 个 `Z.MemoryRaster.CVTOOL.*` 单元展开，分为总览与经典流水线（`_601`～`_617`）以及逐单元的参数实验台（`_618`～`_678`）两部分。所有工程只依赖仓库内的 `..\src`、`..\dep` 与 `demo\Common`，使用 Lazarus / FPC（LCL）构建；演示界面由 `Z.DrawEngine.LCL.OpenGL` 画布承载，不需要额外的第三方组件库。

所有窗口的正文不小于 12pt，并在窗口内写明用途与点击路径。每台演示都支持无人值守自测：`<工程名>.exe --selftest` 会在可执行文件同目录写出 `<工程名>_selftest.txt`、`<工程名>_board.png`、`<工程名>_screen.png` 与 `<工程名>_run.log`，然后按自测结果返回退出码 0 或 1。全部界面截图平铺在仓库首页 README 末尾的「演示截图」一节，JPG 文件位于 `demo/screenshots/`。

## 构建与运行

在仓库根目录执行：

```powershell
powershell -ExecutionPolicy Bypass -File demo\Build_Demos.ps1
```

脚本会按目录名发现全部 78 个 `_NNN_CvTool_*` 工程并调用 `lazbuild` 逐一构建，中间单元输出到 `demo\Temp\lib\shared`，可执行文件输出到 `demo\Binary`；随后扫描每台 `*Page.pas` 里出现的 `cvtool_<name>.png`，把 `demo\assets\` 中对应的真实素材复制为 `demo\Binary\<工程名>_<name>.png`（演示按可执行文件名加后缀查找素材）。在构建命令后追加 `-Run` 可在构建完成后调用 `demo\Run_Demos.ps1` 依次执行全部 78 台的 `--selftest` 并汇总退出码。`demo\Binary` 与 `demo\Temp` 是构建产物目录，已被 `.gitignore` 忽略。

也可以单独构建或运行某一台：

```powershell
lazbuild demo\_601_CvTool_Overview\_601_CvTool_Overview.lpi
.\demo\Binary\_601_CvTool_Overview.exe --selftest
```

`demo\pmmake.pms` 是等价的 pmmake 工程描述（`pmmake demo\pmmake.pms --build --mode=Release`），`.lpi` 由 pmmake 生成并校正为相对路径；没有安装 pmmake 时直接运行 `Build_Demos.ps1` 即可。

## 目录说明

- `Build_Demos.ps1` — 78 台演示的统一构建脚本，并负责把 `assets/` 的测试素材按演示名复制到 `Binary/`。
- `Run_Demos.ps1` — 依次运行 78 台 `--selftest`，检查退出码与 `<工程名>_selftest.txt` 是否存在，汇总写到 `demo/Temp/selftest_summary.txt`。
- `pmmake.pms` — pmmake 描述：`unitpath` 指向 `.`、`Common`、`..\src`、`..\dep\base`、`..\dep\raster`、`..\dep\render`。
- `Common/` — 演示共用外壳：`CvToolDemo.Kit.pas`（卡片、看板、滑块、素材与自测输出）、`CvToolDemo.Canvas.pas`、`CvToolDemo.Page.pas`、`CvToolDemo.Surface.pas/.lfm`。
- `assets/` — 11 张去重后的真实测试素材（`cvtool_lena.png`、`cvtool_shapes.png`、`cvtool_doc.png`、`cvtool_noisy.png`、`cvtool_template.png`、`cvtool_template_eye.png`、`cvtool_barcode.png`、`cvtool_qr.png`、`cvtool_inpaint.png`、`cvtool_inpaint_mask.png`、`cvtool_surf_a.png`）。
- `screenshots/` — 78 张 JPEG（质量 50）界面截图，全部由对应实验台的 `--selftest` 运行生成；PNG 原图在 `demo/Binary/<工程名>_screen.png`，不提交。
- `_601_CvTool_Overview/` 到 `_678_CvTool_FlipAxis/` — 78 个演示工程，每个目录包含 `.lpi`、`.lpr`、`.res`、窗体 `.lfm/.pas` 与 `*Page.pas`。

## 演示清单：总览与经典流水线（`_601`～`_617`）

- **`_601_CvTool_Overview`** — CVTOOL capability board（6 张卡片；标签：Base,Gaussian,Canny,ORB,Components）。自动运行：`_601_CvTool_Overview.exe --selftest`。
- **`_602_CvTool_GrayThreshold`** — Grey, colour and threshold（6 张卡片；标签：Base,Threshold,Color）。自动运行：`_602_CvTool_GrayThreshold.exe --selftest`。
- **`_603_CvTool_Filters`** — Denoise filters（6 张卡片；标签：Family,Blur,Bilateral,Gaussian）。自动运行：`_603_CvTool_Filters.exe --selftest`。
- **`_604_CvTool_Edges`** — Edge operators（7 张卡片；标签：Family,Deriv,Canny）。自动运行：`_604_CvTool_Edges.exe --selftest`。
- **`_605_CvTool_Morphology`** — Morphology operators（8 张卡片；标签：Family,Morph）。自动运行：`_605_CvTool_Morphology.exe --selftest`。
- **`_606_CvTool_Components`** — Components and moments（8 张卡片；标签：Family,Components,Distance,Moments）。自动运行：`_606_CvTool_Components.exe --selftest`。
- **`_607_CvTool_Geometry`** — Resample and warp（8 张卡片；标签：Family,Resize,Pyr,Warp,Remap）。自动运行：`_607_CvTool_Geometry.exe --selftest`。
- **`_608_CvTool_Corners`** — Corner detectors（8 张卡片；标签：Family,Corner,Fast）。自动运行：`_608_CvTool_Corners.exe --selftest`。
- **`_609_CvTool_Matching`** — ORB and BRISK matching（7 张卡片；标签：Family,Orb,Brisk）。自动运行：`_609_CvTool_Matching.exe --selftest`。
- **`_610_CvTool_SiftSurf`** — SIFT and SURF（8 张卡片；标签：Family,Sift,Surf）。自动运行：`_610_CvTool_SiftSurf.exe --selftest`。
- **`_611_CvTool_Hough`** — Hough circles（6 张卡片；标签：Family,Hough）。自动运行：`_611_CvTool_Hough.exe --selftest`。
- **`_612_CvTool_TemplateMatch`** — Template matching（8 张卡片；标签：Family,TemplateMatch）。自动运行：`_612_CvTool_TemplateMatch.exe --selftest`。
- **`_613_CvTool_Codes`** — QR and EAN-13（8 张卡片；标签：Family,QRCode,Barcode）。自动运行：`_613_CvTool_Codes.exe --selftest`。
- **`_614_CvTool_InpaintClahe`** — Inpaint and CLAHE（9 张卡片；标签：Family,Inpaint,Clahe）。自动运行：`_614_CvTool_InpaintClahe.exe --selftest`。
- **`_615_CvTool_MserBlobHog`** — MSER, blobs and HOG（9 张卡片；标签：Family,Mser,BlobDetector,HOG）。自动运行：`_615_CvTool_MserBlobHog.exe --selftest`。
- **`_616_CvTool_Pipeline`** — One pipeline, end to end（10 张卡片）。自动运行：`_616_CvTool_Pipeline.exe --selftest`。
- **`_617_CvTool_Invariants`** — Invariants and exactness（8 张卡片；标签：Moments,DistanceTransform,Color）。自动运行：`_617_CvTool_Invariants.exe --selftest`。

## 演示清单：逐单元参数实验台（`_618`～`_678`）

- **`_618_CvTool_Resample`** — Resampling: kernels, aliasing, pyramids（6 张卡片；标签：Resize,Pyr）。自动运行：`_618_CvTool_Resample.exe --selftest`。
- **`_619_CvTool_BinaryDesc`** — Binary descriptors: Brisk and Orb（6 张卡片；标签：Brisk,Orb）。自动运行：`_619_CvTool_BinaryDesc.exe --selftest`。
- **`_620_CvTool_ColorRange`** — Colour spaces and range masks（6 张卡片；标签：Color,InRange）。自动运行：`_620_CvTool_ColorRange.exe --selftest`。
- **`_621_CvTool_Arithmetic`** — Pixel arithmetic, LUT, normalise（6 张卡片；标签：Arithmetic,LUT,Normalize）。自动运行：`_621_CvTool_Arithmetic.exe --selftest`。
- **`_622_CvTool_Border`** — Border extrapolation and polar warp（6 张卡片；标签：Border,WarpPolar）。自动运行：`_622_CvTool_Border.exe --selftest`。
- **`_623_CvTool_Contours`** — Contours, hulls and shape matching（6 张卡片；标签：Contours,Shape）。自动运行：`_623_CvTool_Contours.exe --selftest`。
- **`_624_CvTool_ShapeFit`** — Fitting geometry to contours（6 张卡片；标签：Shape,Contours）。自动运行：`_624_CvTool_ShapeFit.exe --selftest`。
- **`_625_CvTool_Histogram`** — Histograms, statistics, reductions（6 张卡片）。自动运行：`_625_CvTool_Histogram.exe --selftest`。
- **`_626_CvTool_Segment`** — Flood fill, k-means, watershed, grabcut（6 张卡片）。自动运行：`_626_CvTool_Segment.exe --selftest`。
- **`_627_CvTool_GeometryOps`** — Flip, transpose, rotate, concat, subpix（6 张卡片）。自动运行：`_627_CvTool_GeometryOps.exe --selftest`。
- **`_628_CvTool_Filters2D`** — Custom kernels, separable, variance, gabor（6 张卡片）。自动运行：`_628_CvTool_Filters2D.exe --selftest`。
- **`_629_CvTool_Motion3D`** — Phase correlate, optical flow, homography, projection（6 张卡片）。自动运行：`_629_CvTool_Motion3D.exe --selftest`。
- **`_630_CvTool_PhotoColor`** — Otsu, Hough lines, seamless clone, HLS（6 张卡片）。自动运行：`_630_CvTool_PhotoColor.exe --selftest`。
- **`_631_CvTool_ChannelsAlg`** — Channels and linear algebra（6 张卡片）。自动运行：`_631_CvTool_ChannelsAlg.exe --selftest`。
- **`_632_CvTool_DerivModes`** — Derivative kernels, threshold modes, undistortion（6 张卡片）。自动运行：`_632_CvTool_DerivModes.exe --selftest`。
- **`_633_CvTool_Pyramid`** — Gaussian pyramid, exactly（6 张卡片）。自动运行：`_633_CvTool_Pyramid.exe --selftest`。
- **`_634_CvTool_Clahe`** — CLAHE, tile by tile（6 张卡片）。自动运行：`_634_CvTool_Clahe.exe --selftest`。
- **`_635_CvTool_FloodFill`** — Flood fill, by the rules（6 张卡片）。自动运行：`_635_CvTool_FloodFill.exe --selftest`。
- **`_636_CvTool_GrabCut`** — GrabCut convergence（6 张卡片）。自动运行：`_636_CvTool_GrabCut.exe --selftest`。
- **`_637_CvTool_Bilateral`** — Bilateral, knob by knob（6 张卡片）。自动运行：`_637_CvTool_Bilateral.exe --selftest`。
- **`_638_CvTool_HoughGrid`** — Hough accumulator resolution（6 张卡片）。自动运行：`_638_CvTool_HoughGrid.exe --selftest`。
- **`_639_CvTool_CannyParams`** — Canny: aperture, hysteresis, L1 or L2（6 张卡片）。自动运行：`_639_CvTool_CannyParams.exe --selftest`。
- **`_640_CvTool_KMeans`** — K-means quantization: how many levels?（6 张卡片）。自动运行：`_640_CvTool_KMeans.exe --selftest`。
- **`_641_CvTool_Watershed`** — Watershed: markers decide the basins（6 张卡片）。自动运行：`_641_CvTool_Watershed.exe --selftest`。
- **`_642_CvTool_HuMatch`** — Hu moments: rotate, scale, match（6 张卡片）。自动运行：`_642_CvTool_HuMatch.exe --selftest`。
- **`_643_CvTool_Surf`** — SURF: threshold, octaves and invariance（6 张卡片）。自动运行：`_643_CvTool_Surf.exe --selftest`。
- **`_644_CvTool_Inpaint`** — Inpaint: radius, hole width and method（6 张卡片）。自动运行：`_644_CvTool_Inpaint.exe --selftest`。
- **`_645_CvTool_QrRobust`** — QR: blur, scale, quiet zone, noise（6 张卡片）。自动运行：`_645_CvTool_QrRobust.exe --selftest`。
- **`_646_CvTool_BarcodeWalls`** — Barcode: module width, rows, blur, tilt（6 张卡片）。自动运行：`_646_CvTool_BarcodeWalls.exe --selftest`。
- **`_647_CvTool_HogGrid`** — HOG: cell, block stride, bins（6 张卡片）。自动运行：`_647_CvTool_HogGrid.exe --selftest`。
- **`_648_CvTool_FlowParams`** — Optical flow: window, levels, threshold（6 张卡片）。自动运行：`_648_CvTool_FlowParams.exe --selftest`。
- **`_649_CvTool_ThresholdModes`** — Threshold: level, auto, polarity（6 张卡片）。自动运行：`_649_CvTool_ThresholdModes.exe --selftest`。
- **`_650_CvTool_MorphShapes`** — Morphology: shape, size, iteration（6 张卡片）。自动运行：`_650_CvTool_MorphShapes.exe --selftest`。
- **`_651_CvTool_ComponentLabels`** — Components: connectivity, area, stats（6 张卡片）。自动运行：`_651_CvTool_ComponentLabels.exe --selftest`。
- **`_652_CvTool_HoughBins`** — Hough: rho step, theta step, votes（6 张卡片）。自动运行：`_652_CvTool_HoughBins.exe --selftest`。
- **`_653_CvTool_ResizeMethods`** — Resize: nearest, linear, area, cubic（6 张卡片）。自动运行：`_653_CvTool_ResizeMethods.exe --selftest`。
- **`_654_CvTool_BlurKernels`** — Blur: box, gaussian, median, bilateral（6 张卡片）。自动运行：`_654_CvTool_BlurKernels.exe --selftest`。
- **`_655_CvTool_RemapWarp`** — Remap vs warpAffine（6 张卡片）。自动运行：`_655_CvTool_RemapWarp.exe --selftest`。
- **`_656_CvTool_DistanceFields`** — Distance: L1, L2 and chamfer（6 张卡片）。自动运行：`_656_CvTool_DistanceFields.exe --selftest`。
- **`_657_CvTool_ChannelPlanes`** — Channels: split, merge, alpha（6 张卡片）。自动运行：`_657_CvTool_ChannelPlanes.exe --selftest`。
- **`_658_CvTool_AffineFit`** — Affine and perspective fit（6 张卡片）。自动运行：`_658_CvTool_AffineFit.exe --selftest`。
- **`_659_CvTool_FilterExtra`** — Separable, squared box, Gabor（6 张卡片）。自动运行：`_659_CvTool_FilterExtra.exe --selftest`。
- **`_660_CvTool_PolarShift`** — Polar: rotation becomes a shift（6 张卡片）。自动运行：`_660_CvTool_PolarShift.exe --selftest`。
- **`_661_CvTool_Accumulators`** — Accumulate, reduce, sort（6 张卡片）。自动运行：`_661_CvTool_Accumulators.exe --selftest`。
- **`_662_CvTool_ShapeMetric`** — MatchShapes: what it ignores（6 张卡片）。自动运行：`_662_CvTool_ShapeMetric.exe --selftest`。
- **`_663_CvTool_GreyMorph`** — Grey morphology: the probe wins（6 张卡片）。自动运行：`_663_CvTool_GreyMorph.exe --selftest`。
- **`_664_CvTool_ColorSpaces`** — Colour spaces: HSV, HLS, back（6 张卡片）。自动运行：`_664_CvTool_ColorSpaces.exe --selftest`。
- **`_665_CvTool_PyramidRecon`** — Pyramids: what Laplacian puts back（6 张卡片）。自动运行：`_665_CvTool_PyramidRecon.exe --selftest`。
- **`_666_CvTool_MomentOrientation`** — Moments: which way the blob points（6 张卡片）。自动运行：`_666_CvTool_MomentOrientation.exe --selftest`。
- **`_667_CvTool_TransformAlgebra`** — Affine algebra: order, pivot, inverse（6 张卡片）。自动运行：`_667_CvTool_TransformAlgebra.exe --selftest`。
- **`_668_CvTool_StatsNorms`** — Statistics: norms, ties, 64 bit sums（6 张卡片）。自动运行：`_668_CvTool_StatsNorms.exe --selftest`。
- **`_669_CvTool_NormalizeModes`** — Normalize: Alpha, Beta and four norms（6 张卡片）。自动运行：`_669_CvTool_NormalizeModes.exe --selftest`。
- **`_670_CvTool_BlobFilters`** — Blobs: threshold, area, circularity（6 张卡片）。自动运行：`_670_CvTool_BlobFilters.exe --selftest`。
- **`_671_CvTool_MserScale`** — MSER: delta, variation, both polarities（6 张卡片）。自动运行：`_671_CvTool_MserScale.exe --selftest`。
- **`_672_CvTool_TemplateAlgebra`** — Template match: six methods, one peak（6 张卡片）。自动运行：`_672_CvTool_TemplateAlgebra.exe --selftest`。
- **`_673_CvTool_SvdRank`** — PCA and SVD: rank, energy, conditioning（6 张卡片）。自动运行：`_673_CvTool_SvdRank.exe --selftest`。
- **`_674_CvTool_HomographyFit`** — Homography: four points, outliers, degenerate sets（6 张卡片）。自动运行：`_674_CvTool_HomographyFit.exe --selftest`。
- **`_675_CvTool_CameraModel`** — Camera model: Rodrigues, project, undistort（6 张卡片）。自动运行：`_675_CvTool_CameraModel.exe --selftest`。
- **`_676_CvTool_SiftScale`** — SIFT: scale, orientation, descriptor（6 张卡片）。自动运行：`_676_CvTool_SiftScale.exe --selftest`。
- **`_677_CvTool_FastArc`** — FAST: the arc, the gate, the suppression（6 张卡片）。自动运行：`_677_CvTool_FastArc.exe --selftest`。
- **`_678_CvTool_FlipAxis`** — Flip and transpose: mirrors, axes, handedness（6 张卡片）。自动运行：`_678_CvTool_FlipAxis.exe --selftest`。

## 截图

78 张截图全部平铺在仓库首页 README 末尾的「演示截图」；也可以直接打开 [`screenshots/`](screenshots/) 目录查看同名 JPG 文件。

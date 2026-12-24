# Z-CVTool

> **Z 系开源项目导航**：本项目属于 Z 系开源生态。项目入口 [zpascal.net/capability/cvtool.html](https://zpascal.net/capability/cvtool.html) · 能力与下载总览 [zpascal.net](https://zpascal.net/) · 桌面工作台 [Z-Studio](https://zpascal.net/zstudio.html) · 开源主页 [GitHub @PassByYou888](https://github.com/PassByYou888) · 问题反馈 [Issues](https://github.com/PassByYou888/Z-CVTool/issues)


> **开发理念：以人类为中心，借助 AI 的力量。** 老张的所有项目都坚持这一原则：离开 AI 之后，人类仍然可以胜任并接手现有的开发。例如，你现在使用一个仓库的代码继续开发，可以完全脱离 AI，依靠源码、文档和常规工程流程独立完成；AI 只是加速开发的力量，不是接手项目的门槛。

**纯 Object Pascal 的独立图像处理与计算机视觉工具箱（Delphi / Free Pascal 双编译器）：60 个 `Z.MemoryRaster.CVTOOL.*` 单元覆盖滤波、形态学、边缘、阈值、角点、特征点、模板匹配、霍夫变换、轮廓与连通域、图像分割、几何变换、光流、二维码与 EAN-13 条码；只依赖光栅引擎与渲染引擎，自带 78 台可运行的 Lazarus 实验台和逐张界面截图。**

简体中文 · [English](README_en.md)

---

## 这个项目是什么

Z-CVTool 是把 Z 系母体的 Render 目录里的 CVTOOL 体系剥离出来的自足开源仓库。`src/` 是 60 个 `Z.MemoryRaster.CVTOOL.*` 单元（31,406 行 Pascal），按公开图像处理与计算机视觉算法文献、配合 OpenCV 风格的函数口径编写；`dep/` 是按编译闭包导出的最小依赖层，只有基础库、光栅引擎和渲染引擎三层；`demo/` 是 78 台 Lazarus / LCL 实验台，每台都能用 `--selftest` 无人值守运行并产出界面截图。

- **CV 为主，算子覆盖完整** — 算术与逻辑、色彩空间（Gray / HSV / HLS / 通道拆分合并 / LUT / 归一化）、模糊与滤波（Box / Gaussian / Median / Bilateral / 可分离卷积 / Gabor / Sobel / Scharr / Laplacian）、形态学（二值 / 灰度 / 距离变换）、阈值（全局 / Otsu / 自适应 / CLAHE）、边缘（Canny）、角点（Harris / Shi-Tomasi / FAST）、特征点（ORB / BRISK / SIFT / SURF / HOG）、匹配与几何估计（模板匹配 6 种方法、单应、仿射、RANSAC、相机模型与去畸变）、霍夫变换（直线 / 圆）、轮廓与形状（findContours / 凸包 / 拟合 / Hu 矩 / 形状匹配）、连通域与 blob、分割（洪泛填充 / K-means / 分水岭 / GrabCut / MSER）、重采样与几何变换（resize / 金字塔 / 仿射 / 透视 / remap / 极坐标 / 翻转旋转拼接）、光流与相位相关、图像修复与接缝克隆、二维码识别与 EAN-13 条码识别。
- **只依赖光栅与渲染** — `dep/raster/`（216 个文件，157 个 `.pas`）是 `Z.MemoryRaster` 光栅容器及其内存 JPEG / PNG / WEBP / JPEG-LS 编解码、AGG 抗锯齿光栅化器与位图字体栅格化；`dep/render/` 只有 `Z.DrawEngine.pas`（2D 绘制核心）与 `Z.DrawEngine.LCL.OpenGL.pas`（LCL OpenGL 画布后端）；`dep/base/`（86 个文件）是最小 Z 基础库。不包含 FFmpeg、H.264 / H.265、MiniAudio、Opus、GBK 等其它 Z 系模块。
- **统一工作平面 `TRasterPlane8`** — 全部算子工作在单通道 8 位平面（行主序、无 padding、恰好 `Width * Height` 字节），用 `BuildFromRaster` / `ToRaster` 与 `TMRaster` 图片对象双向桥接；中间结果不需要反复编码成图片文件。
- **78 台演示即文档** — 17 台总览与经典流水线（`_601`～`_617`）把一条条完整链路串起来，61 台逐单元参数实验台（`_618`～`_678`）把每个可调旋钮单独做成可交互卡片；所有窗口正文不小于 12pt 并写明用途与点击路径，全部界面截图在本文末尾平铺。
- **双编译器冒烟通过** — Free Pascal 3.2.2 Win64（`-Mdelphi -O2`）253 个单元、426,369 行、30.5 秒编译通过；Delphi 13 `dcc64` 37.0 254 个单元、431,993 行、15.14 秒编译通过。

适用场景：Delphi / Lazarus 桌面软件里的本地图像处理流水线、机器视觉预处理（二值化、形态学、轮廓测量、模板定位、码识别）、算法教学与参数调参实验台，以及作为 Z-Raster 光栅能力的上层 CV 工具库。如果你只需要图像解码 / 编码 / 绘制，直接用 [Z-Raster](https://github.com/PassByYou888/Z-Raster) 即可，不必带入本仓库。

---

## 仓库结构

- `src/` — CV 核心，60 个 `Z.MemoryRaster.CVTOOL.*.pas`，31,406 行；单元地图与行数见 [`docs/units.md`](docs/units.md)。
- `dep/` — 最小依赖闭包，304 个文件（195 个 `.pas`、105 个 `.inc`、2 个 `.obj`、1 个 `.rc`、1 个 `.RES`），286,012 行；说明见 [`dep/README.md`](dep/README.md)。
- `docs/` — 文档导航、`TRasterPlane8` 核心约定与最小接入示例（[`docs/README.md`](docs/README.md)）、60 个单元地图（[`docs/units.md`](docs/units.md)）。
- `demo/` — 78 个 `_NNN_CvTool_*` 演示工程（`.lpi` / `.lpr` / `.res` / `.lfm` / `.pas` / `*Page.pas`）、共用外壳 `Common/`、11 张真实测试素材 `assets/`、构建与自测脚本、`pmmake.pms`、`screenshots/` 78 张 JPG 截图；清单见 [`demo/README.md`](demo/README.md)。
- `source-data/` — 可审计的构建数据源：CodeBuilder 导出配置与 PascalUnitRewriter（PRP）任务单、模型与报告；说明见 [`source-data/README.md`](source-data/README.md)。
- `LICENSES/` — 7 份第三方许可全文与说明；第三方归属、修改声明与残余风险见 [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)。
- `LICENSE`（GPL-3.0）、`README_en.md`、`llms.txt`、`.gitattributes`、`.gitignore`。

---

## 最小接入

把 `src`、`dep/base`、`dep/raster`、`dep/render` 加入编译器的单元搜索路径（Delphi 的 Library Path 或 FPC 的 `-Fu` / `-Fi`），在 `uses` 中引用需要的单元即可。下面的例子读取一张 PNG，用 Otsu 自动阈值生成二值掩码并写回 PNG：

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
      Plane.BuildFromRaster(Src);              // 默认 (R+G+B)/3 灰度
      T := OtsuThresholdPlane(Plane);          // Otsu 自动阈值
      ThresholdPlaneTo(Plane, Mask, T, 255);   // 默认 ttBinary：大于 T 记 255，否则 0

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

注意 `Z.MemoryRaster` 默认灰度是算术平均 `(R + G + B) / 3`，不是 BT.601；与 OpenCV 对照时请显式调用 `gmLuma`。函数签名、边界与更多约定以 `docs/README.md` 和源文件注释为准；完整可运行示例见 `demo/_602_CvTool_GrayThreshold/`。

---

## 构建与验证

在仓库根目录执行（需要 Lazarus 2.x / 3.x，自带 FPC 3.2.2）：

```powershell
powershell -ExecutionPolicy Bypass -File demo\Build_Demos.ps1
powershell -ExecutionPolicy Bypass -File demo\Run_Demos.ps1
```

`Build_Demos.ps1` 依次调用 `lazbuild` 构建 78 个 `.lpi`（可执行文件在 `demo\Binary`，中间单元在 `demo\Temp\lib\shared`），并按页面里声明的文件名把 `demo\assets\` 的素材复制到可执行文件旁边；`Run_Demos.ps1` 以 `--selftest` 依次运行 78 台并核对 `<工程名>_selftest.txt`，汇总写入 `demo\Temp\selftest_summary.txt`。`demo\pmmake.pms` 是等价的 pmmake 描述，可用 `pmmake demo\pmmake.pms` 重新生成 `.lpi`。

本轮发布实测记录（Windows x64）：

- CodeBuilder 导出：5 条规则，选中并导出 364 个文件（`src` 60、`dep/base` 86、`dep/raster` 216、`dep/render` 2），规范化 `{$I ...Z.Define.inc}` 指令 219 处，指令错误 0、错误 0。
- PascalUnitRewriter（PRP）：本轮不改命名空间，任务单 `units` / `symbols` / `custom` 全为空，属恒等运行；对仓库工作树的 877 个受审文件逐一比对 MD5，回写 2 个被规范化（行尾统一为 CRLF）的演示工程文件后差异为 0。
- Free Pascal 3.2.2 Win64 冒烟（`-Mdelphi -O2`，仅使用仓库路径、不依赖外部库路径）：253 个单元（60 个 CV 单元 + 193 个依赖单元）、426,369 行、30.5 秒、exit 0；不含 LCL 的 `Z.DrawEngine.LCL.OpenGL.pas`。
- Delphi 13（Studio 37.0）`dcc64` Win64 冒烟：254 个单元（60 + 194，同样不含 LCL 单元）、431,993 行、15.14 秒、254 个 `.dcu`、exit 0；只做编译，不运行 Delphi 可执行文件。Delphi 分支会额外编译 `Z.MD5.pas`（含 `Z.MD5_64.obj`）与 `Z.Delphi.JsonDataObjects.pas`。
- 演示构建与自测：78 台 `lazbuild` 构建 78/78 通过；78 台 `--selftest` 78/78 通过（每台 exit=0、TOTAL_FAIL=0、result=PASS），汇总见 `source-data/verification/`。
- 截图：78 张 `--selftest` 界面 PNG（1460×980）用 MemoryRaster 自行编译的 `png2jpg` 转成质量 50 的 JPG（`demo/screenshots/`），逐张校验 JPEG 文件头与尺寸后删除 PNG 原图；体积实测原始 PNG 17,407,361 字节，JPG 8,739,807 字节（其中 `_605`、`_606`、`_613` 三张文字密集的截图 JPG 略大于对应 PNG，其余 75 张 JPG 更小）。
- 最小示例：`docs/README.md` 与首页的 Otsu 阈值示例已在 FPC 3.2.2 Win64 上编译并运行通过（输入 720×540 测试图，输出 `OTSU=126` 与二值 PNG）。

验证边界：本项目只在 Windows x64（FPC 3.2.2 / Delphi 13）做过编译与演示运行验证，尚未在 Linux、macOS、ARM 平台实测；`demo/` 是 Lazarus / LCL 工程，不提供 Delphi 演示工程。演示与算子自测覆盖的是各单元的主路径与典型参数，不代表与 OpenCV 逐位等价；`docs/README.md` 已列明灰度口径、积分图等已知差异。

---

## 授权与法律风险自评清单（使用前必读）

本仓库根目录 `LICENSE` 为 GNU GPL v3.0。使用、修改或分发之前请自行完成下面四步快速自评；**本清单不是法律意见，也不构成权利无瑕疵担保**。

1. **GPL-3.0 分发义务**：如果你分发本仓库代码（包括修改版）或把它链接进自己的程序并对外分发，需要按 GPL-3.0 提供对应源码、保留版权与许可声明。仅内部使用或在 GPL-3.0 兼容项目中使用则风险较低；闭源商业分发前请评估合规路径。
2. **第三方组件许可**：`dep/` 不是全部作者原创，包含 AGG 2.4（AGG-2.4 许可）、IJG JPEG（IJG 许可）、libwebp 派生（BSD-3-Clause）、CharLS 参考（BSD-3-Clause）、pascal_jls 与 JsonDataObjects（MIT）、mbed TLS Blowfish（Apache-2.0）、MD5 x64 汇编（本仓库按 LGPL-3.0-or-later 使用），以及 CVTool 派生单元所引用的 OpenCV（OpenCV 4.x 为 Apache-2.0，早期 3.x 为 BSD-3-Clause）。全文与逐项说明见 `LICENSES/` 与 `THIRD_PARTY_NOTICES.md`，请逐份核对是否满足你的分发方式。
3. **尚未完全核实来源的内容**：内置默认位图字体 `dep/raster/MemoryRaster_DefaultFont.RES` 的原始字体许可未记录；`Z.Cipher.imp_*.inc` 中 Serpent / MARS / Twofish 参考实现注释未单独声明许可；演示素材 `demo/assets/cvtool_lena.png` 是公开测试图，不属本仓库原创。商业发布前应替换或补齐许可证明。
4. **算法与专利**：SIFT、SURF 等特征算法存在历史专利背景（依司法辖区与用途而不同）；本仓库的 GPL-3.0 许可只涉及著作权，不提供专利授权或 FTO（自由实施）分析。若在商业产品中使用相关单元，请自行评估。
5. **无担保**：本仓库按“现状”提供，不附带任何明示或暗示担保；算子数值、识别率与性能需在你的数据上自行验证。

---

## 算法、著作权与专利说明

`src/` 的 60 个 CVTOOL 单元中，有 57 个文件头明确写有 `Source of truth: modules/...` 或 `Ported from` 并点名 OpenCV 源码文件，属于 OpenCV 的派生/移植线索；相关部分按 OpenCV 4.x 的 **Apache-2.0**（早期 3.x 为 BSD-3-Clause）保留 OpenCV 版权、NOTICE、修改声明与许可义务。仓库不包含完整 OpenCV 工程，也不链接 OpenCV 动态库，但不再将相关单元表述为“完全不含 OpenCV 源码”的独立重写。`dep/raster/` 内的光栅编解码、AGG 光栅化器、JPEG-LS 路径等按各自上游许可分发并保留原版权提示。逐文件归属、上游链接、许可兼容性与修改声明见 `THIRD_PARTY_NOTICES.md`，第三方许可全文在 `LICENSES/`。

---

## 许可证

GNU General Public License v3.0，全文见 [`LICENSE`](LICENSE)。第三方组件许可见 [`LICENSES/README.md`](LICENSES/README.md)。如果你需要不兼容 GPL-3.0 的商业授权，请联系作者讨论。

---

## 相关项目：Z 系音视频技术体系

这些仓库同属作者老张（PassByYou888）的 Object Pascal 技术体系。它们之间**没有强制代码依赖**，每个仓库都可以单独取用；但技术层次上属于同一个整体，本仓库是其中的图像处理与计算机视觉分支。

- 光栅与渲染底座：[Z-Raster](https://github.com/PassByYou888/Z-Raster) — 光栅容器、内存图像编解码、AGG 光栅化与 2D 绘制引擎；本仓库的 `dep/raster/` 与 `dep/render/` 就来自这一层。
- 音视频应用框架（上层，集结编解码库）：[Z-MediaKit](https://github.com/PassByYou888/Z-MediaKit).
- 基础视频支持库：[Z-H264](https://github.com/PassByYou888/Z-H264)、[Z-H265](https://github.com/PassByYou888/Z-H265).
- 基础音频支持库：[MiniAudioPortPascal](https://github.com/PassByYou888/MiniAudioPortPascal)、[Z-MP3](https://github.com/PassByYou888/Z-MP3)、[Z-AAC](https://github.com/PassByYou888/Z-AAC)、[Z-Flac](https://github.com/PassByYou888/Z-Flac)、[Z-Opus](https://github.com/PassByYou888/Z-Opus).
- 构建工具：[Z-PasMake](https://github.com/PassByYou888/Z-PasMake) — `demo/pmmake.pms` 使用的工程生成与构建工具。

**本仓库在体系中的位置**：Z-CVTool 位于 Z-Raster 之上，把光栅引擎（`Z.MemoryRaster`、AGG、JPEG / PNG / WEBP / JPEG-LS 内存编解码）与渲染引擎（`Z.DrawEngine` 及 LCL OpenGL 后端）作为底座，向上提供 60 个 CV 算子单元和 78 台可运行实验台。它不依赖视频编解码与音频库；需要处理视频帧或音频时，可与 Z-MediaKit、Z-H264、Z-H265 或音频家族组合使用——由视频侧解码出帧、交给光栅层，再用本仓库的算子处理。

---

## 技术体系构成

按项目源码文件归类：

- 渲染与图形体系（S09）
- 基础库体系（S01）

---

## 代码量统计

- 代码行（非空、非注释）：291,341 行
- 物理行：374,697 行
- 代码文件：602 个
- 语言构成：Pascal 291,215 行（100.0%）；Shell/Bat/PS 126 行（0.0%）
- 统计口径：代码行为非空且非注释行，不统计二进制、窗体与工程描述文件。

---

## AI 重生成成本假设估算

> 说明：本仓库代码不一定是全部由 AI 生成，很多可能由人工编写；以下仅为“如果本项目全部代码由 AI 从零重新生成”的假设性估算，不代表实际发生费用。价格按 2026 年 12 月 API 标价（1 美元 ≈ 7.1 元人民币）；假设白天工作（不使用 DeepSeek 夜间空闲折扣），按统计学估算，平均每个项目会失败 3 次以上；这里按 3 次失败保守计算（1 次成功 + 3 次失败重试，共 4 次尝试），每轮尝试按源码 token 的输入 5 倍、输出 2 倍计算，不含缓存与 Batch 折扣。
>
> 所有项目都不是凭空造出来的，而是在反反复复的失败、跌倒与重试中不断尝试做出来的，这也是 AI 智能体开发项目的常态。在智能体与 AI 时代普及之前，作者经常推翻自己的设计与架构；每一次推翻都是一次进步，每一次推翻也都是从头再来。大家可以从 ZServer4D，以及从 ZNet 到 ZNetV2 等项目的演进中看到这种蛛丝马迹。

- 源码规模：约 3,579,565 tokens（按 3.34 字符/token 抽样换算）
- 假设 token 消耗：输入约 71,591,300 tokens、输出约 28,636,520 tokens
- DeepSeek（deepseek-v4-pro 白天价）：约 ¥1,418（$200）
- Claude（Claude Sonnet 5.5/5.6）：约 ¥3,050（$430）
- GPT（GPT-6.2 Sol）：约 ¥3,050（$430）

---

## 演示截图

以下 78 张图片均由各实验台的 `--selftest` 在 Windows x64 下实际运行生成，原始 PNG 经 MemoryRaster 的 `SaveToJpegYCbCrFile(..., 50)` 转为同名 JPG，存放在 `demo/screenshots/`；每张图上方一行说明标明工程名、实验台用途与覆盖的单元标签。

### 总览与经典流水线（`_601`～`_617`，17 台）

**`_601_CvTool_Overview`** — CVTOOL capability board（标签：Base、Gaussian、Canny、ORB、Components）。

![_601_CvTool_Overview — CVTOOL capability board](demo/screenshots/_601_CvTool_Overview.jpg)

**`_602_CvTool_GrayThreshold`** — Grey, colour and threshold（标签：Base、Threshold、Color）。

![_602_CvTool_GrayThreshold — Grey, colour and threshold](demo/screenshots/_602_CvTool_GrayThreshold.jpg)

**`_603_CvTool_Filters`** — Denoise filters（标签：Family、Blur、Bilateral、Gaussian）。

![_603_CvTool_Filters — Denoise filters](demo/screenshots/_603_CvTool_Filters.jpg)

**`_604_CvTool_Edges`** — Edge operators（标签：Family、Deriv、Canny）。

![_604_CvTool_Edges — Edge operators](demo/screenshots/_604_CvTool_Edges.jpg)

**`_605_CvTool_Morphology`** — Morphology operators（标签：Family、Morph）。

![_605_CvTool_Morphology — Morphology operators](demo/screenshots/_605_CvTool_Morphology.jpg)

**`_606_CvTool_Components`** — Components and moments（标签：Family、Components、Distance、Moments）。

![_606_CvTool_Components — Components and moments](demo/screenshots/_606_CvTool_Components.jpg)

**`_607_CvTool_Geometry`** — Resample and warp（标签：Family、Resize、Pyr、Warp、Remap）。

![_607_CvTool_Geometry — Resample and warp](demo/screenshots/_607_CvTool_Geometry.jpg)

**`_608_CvTool_Corners`** — Corner detectors（标签：Family、Corner、Fast）。

![_608_CvTool_Corners — Corner detectors](demo/screenshots/_608_CvTool_Corners.jpg)

**`_609_CvTool_Matching`** — ORB and BRISK matching（标签：Family、Orb、Brisk）。

![_609_CvTool_Matching — ORB and BRISK matching](demo/screenshots/_609_CvTool_Matching.jpg)

**`_610_CvTool_SiftSurf`** — SIFT and SURF（标签：Family、Sift、Surf）。

![_610_CvTool_SiftSurf — SIFT and SURF](demo/screenshots/_610_CvTool_SiftSurf.jpg)

**`_611_CvTool_Hough`** — Hough circles（标签：Family、Hough）。

![_611_CvTool_Hough — Hough circles](demo/screenshots/_611_CvTool_Hough.jpg)

**`_612_CvTool_TemplateMatch`** — Template matching（标签：Family、TemplateMatch）。

![_612_CvTool_TemplateMatch — Template matching](demo/screenshots/_612_CvTool_TemplateMatch.jpg)

**`_613_CvTool_Codes`** — QR and EAN-13（标签：Family、QRCode、Barcode）。

![_613_CvTool_Codes — QR and EAN-13](demo/screenshots/_613_CvTool_Codes.jpg)

**`_614_CvTool_InpaintClahe`** — Inpaint and CLAHE（标签：Family、Inpaint、Clahe）。

![_614_CvTool_InpaintClahe — Inpaint and CLAHE](demo/screenshots/_614_CvTool_InpaintClahe.jpg)

**`_615_CvTool_MserBlobHog`** — MSER, blobs and HOG（标签：Family、Mser、BlobDetector、HOG）。

![_615_CvTool_MserBlobHog — MSER, blobs and HOG](demo/screenshots/_615_CvTool_MserBlobHog.jpg)

**`_616_CvTool_Pipeline`** — One pipeline, end to end。

![_616_CvTool_Pipeline — One pipeline, end to end](demo/screenshots/_616_CvTool_Pipeline.jpg)

**`_617_CvTool_Invariants`** — Invariants and exactness（标签：Moments、DistanceTransform、Color）。

![_617_CvTool_Invariants — Invariants and exactness](demo/screenshots/_617_CvTool_Invariants.jpg)

### 逐单元参数实验台（`_618`～`_678`，61 台）

**`_618_CvTool_Resample`** — Resampling: kernels, aliasing, pyramids（标签：Resize、Pyr）。

![_618_CvTool_Resample — Resampling: kernels, aliasing, pyramids](demo/screenshots/_618_CvTool_Resample.jpg)

**`_619_CvTool_BinaryDesc`** — Binary descriptors: Brisk and Orb（标签：Brisk、Orb）。

![_619_CvTool_BinaryDesc — Binary descriptors: Brisk and Orb](demo/screenshots/_619_CvTool_BinaryDesc.jpg)

**`_620_CvTool_ColorRange`** — Colour spaces and range masks（标签：Color、InRange）。

![_620_CvTool_ColorRange — Colour spaces and range masks](demo/screenshots/_620_CvTool_ColorRange.jpg)

**`_621_CvTool_Arithmetic`** — Pixel arithmetic, LUT, normalise（标签：Arithmetic、LUT、Normalize）。

![_621_CvTool_Arithmetic — Pixel arithmetic, LUT, normalise](demo/screenshots/_621_CvTool_Arithmetic.jpg)

**`_622_CvTool_Border`** — Border extrapolation and polar warp（标签：Border、WarpPolar）。

![_622_CvTool_Border — Border extrapolation and polar warp](demo/screenshots/_622_CvTool_Border.jpg)

**`_623_CvTool_Contours`** — Contours, hulls and shape matching（标签：Contours、Shape）。

![_623_CvTool_Contours — Contours, hulls and shape matching](demo/screenshots/_623_CvTool_Contours.jpg)

**`_624_CvTool_ShapeFit`** — Fitting geometry to contours（标签：Shape、Contours）。

![_624_CvTool_ShapeFit — Fitting geometry to contours](demo/screenshots/_624_CvTool_ShapeFit.jpg)

**`_625_CvTool_Histogram`** — Histograms, statistics, reductions。

![_625_CvTool_Histogram — Histograms, statistics, reductions](demo/screenshots/_625_CvTool_Histogram.jpg)

**`_626_CvTool_Segment`** — Flood fill, k-means, watershed, grabcut。

![_626_CvTool_Segment — Flood fill, k-means, watershed, grabcut](demo/screenshots/_626_CvTool_Segment.jpg)

**`_627_CvTool_GeometryOps`** — Flip, transpose, rotate, concat, subpix。

![_627_CvTool_GeometryOps — Flip, transpose, rotate, concat, subpix](demo/screenshots/_627_CvTool_GeometryOps.jpg)

**`_628_CvTool_Filters2D`** — Custom kernels, separable, variance, gabor。

![_628_CvTool_Filters2D — Custom kernels, separable, variance, gabor](demo/screenshots/_628_CvTool_Filters2D.jpg)

**`_629_CvTool_Motion3D`** — Phase correlate, optical flow, homography, projection。

![_629_CvTool_Motion3D — Phase correlate, optical flow, homography, projection](demo/screenshots/_629_CvTool_Motion3D.jpg)

**`_630_CvTool_PhotoColor`** — Otsu, Hough lines, seamless clone, HLS。

![_630_CvTool_PhotoColor — Otsu, Hough lines, seamless clone, HLS](demo/screenshots/_630_CvTool_PhotoColor.jpg)

**`_631_CvTool_ChannelsAlg`** — Channels and linear algebra。

![_631_CvTool_ChannelsAlg — Channels and linear algebra](demo/screenshots/_631_CvTool_ChannelsAlg.jpg)

**`_632_CvTool_DerivModes`** — Derivative kernels, threshold modes, undistortion。

![_632_CvTool_DerivModes — Derivative kernels, threshold modes, undistortion](demo/screenshots/_632_CvTool_DerivModes.jpg)

**`_633_CvTool_Pyramid`** — Gaussian pyramid, exactly。

![_633_CvTool_Pyramid — Gaussian pyramid, exactly](demo/screenshots/_633_CvTool_Pyramid.jpg)

**`_634_CvTool_Clahe`** — CLAHE, tile by tile。

![_634_CvTool_Clahe — CLAHE, tile by tile](demo/screenshots/_634_CvTool_Clahe.jpg)

**`_635_CvTool_FloodFill`** — Flood fill, by the rules。

![_635_CvTool_FloodFill — Flood fill, by the rules](demo/screenshots/_635_CvTool_FloodFill.jpg)

**`_636_CvTool_GrabCut`** — GrabCut convergence。

![_636_CvTool_GrabCut — GrabCut convergence](demo/screenshots/_636_CvTool_GrabCut.jpg)

**`_637_CvTool_Bilateral`** — Bilateral, knob by knob。

![_637_CvTool_Bilateral — Bilateral, knob by knob](demo/screenshots/_637_CvTool_Bilateral.jpg)

**`_638_CvTool_HoughGrid`** — Hough accumulator resolution。

![_638_CvTool_HoughGrid — Hough accumulator resolution](demo/screenshots/_638_CvTool_HoughGrid.jpg)

**`_639_CvTool_CannyParams`** — Canny: aperture, hysteresis, L1 or L2。

![_639_CvTool_CannyParams — Canny: aperture, hysteresis, L1 or L2](demo/screenshots/_639_CvTool_CannyParams.jpg)

**`_640_CvTool_KMeans`** — K-means quantization: how many levels?。

![_640_CvTool_KMeans — K-means quantization: how many levels?](demo/screenshots/_640_CvTool_KMeans.jpg)

**`_641_CvTool_Watershed`** — Watershed: markers decide the basins。

![_641_CvTool_Watershed — Watershed: markers decide the basins](demo/screenshots/_641_CvTool_Watershed.jpg)

**`_642_CvTool_HuMatch`** — Hu moments: rotate, scale, match。

![_642_CvTool_HuMatch — Hu moments: rotate, scale, match](demo/screenshots/_642_CvTool_HuMatch.jpg)

**`_643_CvTool_Surf`** — SURF: threshold, octaves and invariance。

![_643_CvTool_Surf — SURF: threshold, octaves and invariance](demo/screenshots/_643_CvTool_Surf.jpg)

**`_644_CvTool_Inpaint`** — Inpaint: radius, hole width and method。

![_644_CvTool_Inpaint — Inpaint: radius, hole width and method](demo/screenshots/_644_CvTool_Inpaint.jpg)

**`_645_CvTool_QrRobust`** — QR: blur, scale, quiet zone, noise。

![_645_CvTool_QrRobust — QR: blur, scale, quiet zone, noise](demo/screenshots/_645_CvTool_QrRobust.jpg)

**`_646_CvTool_BarcodeWalls`** — Barcode: module width, rows, blur, tilt。

![_646_CvTool_BarcodeWalls — Barcode: module width, rows, blur, tilt](demo/screenshots/_646_CvTool_BarcodeWalls.jpg)

**`_647_CvTool_HogGrid`** — HOG: cell, block stride, bins。

![_647_CvTool_HogGrid — HOG: cell, block stride, bins](demo/screenshots/_647_CvTool_HogGrid.jpg)

**`_648_CvTool_FlowParams`** — Optical flow: window, levels, threshold。

![_648_CvTool_FlowParams — Optical flow: window, levels, threshold](demo/screenshots/_648_CvTool_FlowParams.jpg)

**`_649_CvTool_ThresholdModes`** — Threshold: level, auto, polarity。

![_649_CvTool_ThresholdModes — Threshold: level, auto, polarity](demo/screenshots/_649_CvTool_ThresholdModes.jpg)

**`_650_CvTool_MorphShapes`** — Morphology: shape, size, iteration。

![_650_CvTool_MorphShapes — Morphology: shape, size, iteration](demo/screenshots/_650_CvTool_MorphShapes.jpg)

**`_651_CvTool_ComponentLabels`** — Components: connectivity, area, stats。

![_651_CvTool_ComponentLabels — Components: connectivity, area, stats](demo/screenshots/_651_CvTool_ComponentLabels.jpg)

**`_652_CvTool_HoughBins`** — Hough: rho step, theta step, votes。

![_652_CvTool_HoughBins — Hough: rho step, theta step, votes](demo/screenshots/_652_CvTool_HoughBins.jpg)

**`_653_CvTool_ResizeMethods`** — Resize: nearest, linear, area, cubic。

![_653_CvTool_ResizeMethods — Resize: nearest, linear, area, cubic](demo/screenshots/_653_CvTool_ResizeMethods.jpg)

**`_654_CvTool_BlurKernels`** — Blur: box, gaussian, median, bilateral。

![_654_CvTool_BlurKernels — Blur: box, gaussian, median, bilateral](demo/screenshots/_654_CvTool_BlurKernels.jpg)

**`_655_CvTool_RemapWarp`** — Remap vs warpAffine。

![_655_CvTool_RemapWarp — Remap vs warpAffine](demo/screenshots/_655_CvTool_RemapWarp.jpg)

**`_656_CvTool_DistanceFields`** — Distance: L1, L2 and chamfer。

![_656_CvTool_DistanceFields — Distance: L1, L2 and chamfer](demo/screenshots/_656_CvTool_DistanceFields.jpg)

**`_657_CvTool_ChannelPlanes`** — Channels: split, merge, alpha。

![_657_CvTool_ChannelPlanes — Channels: split, merge, alpha](demo/screenshots/_657_CvTool_ChannelPlanes.jpg)

**`_658_CvTool_AffineFit`** — Affine and perspective fit。

![_658_CvTool_AffineFit — Affine and perspective fit](demo/screenshots/_658_CvTool_AffineFit.jpg)

**`_659_CvTool_FilterExtra`** — Separable, squared box, Gabor。

![_659_CvTool_FilterExtra — Separable, squared box, Gabor](demo/screenshots/_659_CvTool_FilterExtra.jpg)

**`_660_CvTool_PolarShift`** — Polar: rotation becomes a shift。

![_660_CvTool_PolarShift — Polar: rotation becomes a shift](demo/screenshots/_660_CvTool_PolarShift.jpg)

**`_661_CvTool_Accumulators`** — Accumulate, reduce, sort。

![_661_CvTool_Accumulators — Accumulate, reduce, sort](demo/screenshots/_661_CvTool_Accumulators.jpg)

**`_662_CvTool_ShapeMetric`** — MatchShapes: what it ignores。

![_662_CvTool_ShapeMetric — MatchShapes: what it ignores](demo/screenshots/_662_CvTool_ShapeMetric.jpg)

**`_663_CvTool_GreyMorph`** — Grey morphology: the probe wins。

![_663_CvTool_GreyMorph — Grey morphology: the probe wins](demo/screenshots/_663_CvTool_GreyMorph.jpg)

**`_664_CvTool_ColorSpaces`** — Colour spaces: HSV, HLS, back。

![_664_CvTool_ColorSpaces — Colour spaces: HSV, HLS, back](demo/screenshots/_664_CvTool_ColorSpaces.jpg)

**`_665_CvTool_PyramidRecon`** — Pyramids: what Laplacian puts back。

![_665_CvTool_PyramidRecon — Pyramids: what Laplacian puts back](demo/screenshots/_665_CvTool_PyramidRecon.jpg)

**`_666_CvTool_MomentOrientation`** — Moments: which way the blob points。

![_666_CvTool_MomentOrientation — Moments: which way the blob points](demo/screenshots/_666_CvTool_MomentOrientation.jpg)

**`_667_CvTool_TransformAlgebra`** — Affine algebra: order, pivot, inverse。

![_667_CvTool_TransformAlgebra — Affine algebra: order, pivot, inverse](demo/screenshots/_667_CvTool_TransformAlgebra.jpg)

**`_668_CvTool_StatsNorms`** — Statistics: norms, ties, 64 bit sums。

![_668_CvTool_StatsNorms — Statistics: norms, ties, 64 bit sums](demo/screenshots/_668_CvTool_StatsNorms.jpg)

**`_669_CvTool_NormalizeModes`** — Normalize: Alpha, Beta and four norms。

![_669_CvTool_NormalizeModes — Normalize: Alpha, Beta and four norms](demo/screenshots/_669_CvTool_NormalizeModes.jpg)

**`_670_CvTool_BlobFilters`** — Blobs: threshold, area, circularity。

![_670_CvTool_BlobFilters — Blobs: threshold, area, circularity](demo/screenshots/_670_CvTool_BlobFilters.jpg)

**`_671_CvTool_MserScale`** — MSER: delta, variation, both polarities。

![_671_CvTool_MserScale — MSER: delta, variation, both polarities](demo/screenshots/_671_CvTool_MserScale.jpg)

**`_672_CvTool_TemplateAlgebra`** — Template match: six methods, one peak。

![_672_CvTool_TemplateAlgebra — Template match: six methods, one peak](demo/screenshots/_672_CvTool_TemplateAlgebra.jpg)

**`_673_CvTool_SvdRank`** — PCA and SVD: rank, energy, conditioning。

![_673_CvTool_SvdRank — PCA and SVD: rank, energy, conditioning](demo/screenshots/_673_CvTool_SvdRank.jpg)

**`_674_CvTool_HomographyFit`** — Homography: four points, outliers, degenerate sets。

![_674_CvTool_HomographyFit — Homography: four points, outliers, degenerate sets](demo/screenshots/_674_CvTool_HomographyFit.jpg)

**`_675_CvTool_CameraModel`** — Camera model: Rodrigues, project, undistort。

![_675_CvTool_CameraModel — Camera model: Rodrigues, project, undistort](demo/screenshots/_675_CvTool_CameraModel.jpg)

**`_676_CvTool_SiftScale`** — SIFT: scale, orientation, descriptor。

![_676_CvTool_SiftScale — SIFT: scale, orientation, descriptor](demo/screenshots/_676_CvTool_SiftScale.jpg)

**`_677_CvTool_FastArc`** — FAST: the arc, the gate, the suppression。

![_677_CvTool_FastArc — FAST: the arc, the gate, the suppression](demo/screenshots/_677_CvTool_FastArc.jpg)

**`_678_CvTool_FlipAxis`** — Flip and transpose: mirrors, axes, handedness。

![_678_CvTool_FlipAxis — Flip and transpose: mirrors, axes, handedness](demo/screenshots/_678_CvTool_FlipAxis.jpg)

---

## 关于作者

老张（PassByYou888），Z 系开源 Pascal 库作者。GitHub：<https://github.com/PassByYou888>。

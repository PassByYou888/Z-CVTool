# THIRD_PARTY_NOTICES — 第三方来源、版权与许可说明

本文档记录 `Z-CVTool` 仓库（GitHub: `PassByYou888/Z-CVTool`）中不属于作者（老张 / PassByYou888）完全原创的代码、表格、算法移植与资源，以及它们各自的版权和许可。本文档与 [`LICENSES/`](LICENSES/) 一起构成仓库的第三方许可合规材料；**不是法律意见**。

## 0. 总体结论

- 本仓库根目录 [`LICENSE`](LICENSE) 为 GNU GPL v3.0 全文，仓库整体按 GPL-3.0 分发。
- `src/` 是母体 `<core-lib>\Render` 中的 `Z.MemoryRaster.CVTOOL.*` 60 个单元（图像处理与计算机视觉算子），文件头自述为 **"upstream derived support layer"**；其中 57 个单元的文件头明确引用 OpenCV `modules/...` 源码路径或标注 `Ported from`，应按 OpenCV 4.x（Apache-2.0；早期 3.x 为 BSD-3-Clause）保留版权、NOTICE、修改声明与许可义务。仓库不包含完整 OpenCV 工程，也不链接 OpenCV 动态库，但相关单元不再表述为与 OpenCV 无关的独立重写。
- `dep/` 是从 Z 系母体代码经 CodeBuilder 按编译闭包导出的依赖层：`dep/base`（Z 基础库）、`dep/raster`（光栅引擎 `Z.MemoryRaster*` / `Z.Agg.*` / `Z.JLS.*` 及内置图像编解码）、`dep/render`（渲染引擎 `Z.DrawEngine.pas` 与 LCL OpenGL 后端 `Z.DrawEngine.LCL.OpenGL.pas`）。这些文件不是全部作者原创：包含作者的 Z 基础库、光栅库与渲染引擎，也包含下列第三方组件、移植与参考实现。
- 本轮**未改命名空间**：单元名保持母体的 `Z.MemoryRaster.CVTOOL.*` / `Z.*` 原名（见 `source-data/pascal-unit-rewriter/job.json`，PRP 空规则身份运行）。
- 本仓库只包含光栅与渲染两条依赖链，不包含 FFmpeg、H.264 / H.265、MiniAudio、Opus、GBK 等其它 Z 系模块。

## 1. 逐项归属与许可

### 1.1 CV 核心算子（`src/Z.MemoryRaster.CVTOOL.*.pas`，60 个单元）

- **版权**: Copyright (C) 2024-2026 老张 (PassByYou888)。
- **来源**: 按公开图像处理/计算机视觉算法文献与 OpenCV 风格 API 口径移植、重写的 Pascal 实现（`CVTOOL.Base.pas` 文件头注明 "upstream derived support layer"）；`demo/` 中的 78 台演示逐台说明其算法口径与参数。
- **许可**: GPL-3.0（作者编写部分）。
- **注意**: 57 个单元的文件头点名 OpenCV 源码文件，属于 OpenCV 4.x 派生/移植线索（Apache-2.0，早期 3.x BSD-3-Clause），须保留 OpenCV 归属、NOTICE 与修改声明；仓库不包含完整 OpenCV 工程。SIFT / SURF 等算法存在历史专利背景（见第 2 节）。

### 1.2 Z 基础库（`dep/base/Z.*.pas` 与 `Z.Core.*.inc` 等）

- **文件**: `Z.Core.pas`、`Z.PascalStrings.pas`、`Z.UPascalStrings.pas`、`Z.MemoryStream.pas`、`Z.Geometry2D.pas`、`Z.Geometry3D.pas`、`Z.Geometry.Low.pas`、`Z.ListEngine.pas`、`Z.DFE.pas`、`Z.Expression.pas`、`Z.OpCode.pas`、`Z.Number.pas`、`Z.Parsing.pas`、`Z.Status.pas`、`Z.Notify.pas`、`Z.Cadencer.pas`、`Z.BulletMovementEngine.pas`、`Z.FragmentBuffer.pas`、`Z.HashList.Templet.pas`、`Z.FPC.GenericList.pas`、`Z.Line2D.Templet.pas`、`Z.TextDataEngine.pas`、`Z.UnicodeMixedLib.pas`、`Z.UReplace.pas`、`Z.Json.pas`、`Z.ZDB2.pas`、`Z.Compress.pas`、`Z.Cipher.pas`（含 `Z.Cipher.imp_*.inc`）、`Z.AES.pas`、`Z.Int128.pas`、`Z.MD5.pas`（含汇编对象 `Z.MD5_32.obj`、`Z.MD5_64.obj`）、`Z.Status.Exception_Helper.pas`、`Z.LZ4_Pas.pas`、`Z.Snappy_Pas.pas`、`Z.Instance.Tool.pas`、`Z.Delphi.JsonDataObjects.pas`（Delphi 分支 `Z.Json.pas` 的依赖，MIT，见 1.9）及配套 `.inc`、`Z.Define.inc`。
- **版权**: Copyright (C) 2024-2026 老张 (PassByYou888)。
- **许可**: GPL-3.0（作者编写部分）。其中 MD5、Cipher 等实现另含第三方来源提示，见 1.9。

### 1.3 光栅容器与内存图像编解码（`dep/raster/Z.MemoryRaster*.pas` / `.inc`）

- **版权**: 作者编写部分 Copyright (C) 2024-2026 老张 (PassByYou888)；其余见 1.4～1.7。
- **许可**: GPL-3.0（作者编写部分）。
- **资源**: `dep/raster/MemoryRaster_DefaultFont.RES` 与 `MemoryRaster_DefaultFont.rc` 是内置默认位图字体缓存资源（源文件 `Z.MemoryRaster.Font.inc` 在启用 `SMALL_RASTER_FONT_Build_In` 时通过 `{$RESOURCE}` 引用）。原始字体名称与许可未记录，属残余风险，见第 2 节。上游的 `MemoryRaster_LargeFont.RES`、`MemoryRasterFont.zFont`、`MemoryRasterLargeFont.zFont` 未纳入本仓库（仅当关闭内嵌字体开关时才需要，本仓库默认不关闭）。

### 1.4 AGG / AggPasMod（`dep/raster/Z.Agg.*.pas` 与相关 `.inc`）

- **文件**: `Z.Agg.*.pas` 与 `Z.Agg.PixelFormat*.inc` 等。
- **上游版权**: Anti-Grain Geometry Copyright (C) 2002-2005 Maxim Shemanarev；Pascal port Copyright (c) 2005-2006 Milan Marusinec；AggPasMod fork Copyright (c) 2012-2017 Christian-W. Budde。
- **许可**: Anti-Grain Geometry 2.4 Public License，全文见 [`LICENSES/AGG-2.4.txt`](LICENSES/AGG-2.4.txt)。原版权头保留。

### 1.5 pascal_jls 与 CharLS 参考（`dep/raster/Z.JLS.*`，JPEG-LS 兼容路径）

- **文件**: `dep/raster/Z.JLS.*.pas`、`Z.MemoryRaster.pas` 中的 JPEG-LS 兼容路径。
- **pascal_jls**: Copyright (c) 2018 zekiguven（<https://github.com/zekiguven/pascal_jls>），MIT，见 [`LICENSES/MIT.txt`](LICENSES/MIT.txt)。
- **CharLS 参考**: JPEG-LS 算术编码/缓存逻辑参照 CharLS（<https://github.com/team-charls/charls>，BSD-3-Clause，Copyright (c) 2007, Jan de Vaan and Victor Derks），见 [`LICENSES/BSD-3-Clause-CharLS.txt`](LICENSES/BSD-3-Clause-CharLS.txt)。

### 1.6 IJG JPEG（`dep/raster/Z.MemoryRaster.JPEG.*.pas`）

- **上游版权**: Copyright (C) 1991-1998, Thomas G. Lane；Pascal 翻译/整理含 Nils Haeck（SIMDesign）记录。
- **许可**: IJG License，见 [`LICENSES/IJG.txt`](LICENSES/IJG.txt)。

### 1.7 libwebp 参考实现派生（`dep/raster/Z.MemoryRaster.WEBP.pas` 与 `Z.MemoryRaster.WEBP.*.inc`）

- **上游版权**: Copyright (c) 2010, Google Inc. All rights reserved.
- **许可**: BSD-3-Clause，见 [`LICENSES/BSD-3-Clause-libwebp.txt`](LICENSES/BSD-3-Clause-libwebp.txt)。不得使用 Google 名称背书。

### 1.8 渲染引擎（`dep/render/Z.DrawEngine.pas`、`Z.DrawEngine.LCL.OpenGL.pas`）

- **Z.DrawEngine.pas**: 作者编写的 2D 渲染引擎核心，Copyright (C) 2024-2026 老张 (PassByYou888)，GPL-3.0。
- **Z.DrawEngine.LCL.OpenGL.pas**: 作者编写的 Lazarus / LCL OpenGL 画布后端；编译与运行依赖 Lazarus 自带的 `LCL` 与 `LazOpenGLContext` 包（Lazarus 组件库，LGPL-2.1 with static-linking exception 等，见 Lazarus 发行版许可）。本仓库只在 `demo/` 的 `.lpi` 中以包依赖方式引用它们，不复制其源码。

### 1.9 其他基础单元与来源提示

- **MD5（`Z.MD5.pas`、`Z.MD5_32.obj`、`Z.MD5_64.obj`）**: 32 位汇编基于 Peter Sawatzki 的 FastMD5，64 位汇编基于 Maxim Masiutin 的 MD5 实现（MPL-2.0 或 LGPL-3.0-or-later 双许可，本仓库按 LGPL-3.0-or-later 使用，见 [`LICENSES/LGPL-3.0.txt`](LICENSES/LGPL-3.0.txt)）；非 Windows 平台走 `Z.UnicodeMixedLib` 的纯 Pascal 回退。FPC 分支不使用这两个 `.obj`。
- **JsonDataObjects（`Z.Delphi.JsonDataObjects.pas`）**: 来自 JsonDataObjects（Copyright (c) 2015-2016 Andreas Hausladen，<https://github.com/ahausladen/JsonDataObjects>），MIT，见 [`LICENSES/MIT.txt`](LICENSES/MIT.txt)。仅 Delphi 编译 `Z.Json.pas` 时使用；FPC 下该文件是空壳单元，实际使用 RTL 的 `fpjson`。
- **其它加密基础单元**: `dep/base` 中的 Cipher 等实现，其第三方来源提示（mbed TLS Blowfish（Apache-2.0，见 [`LICENSES/Apache-2.0.txt`](LICENSES/Apache-2.0.txt)）、Serpent / MARS / Twofish 参考实现提示等）与 Z 系其他仓库一致；这些单元只被基础闭包带入，CV 算子不直接调用。

### 1.10 演示素材（`demo/assets/cvtool_*.png`，11 张去重素材）

- **cvtool_lena.png**: 图像处理领域经典测试图（Lena / Lenna），仅用于算法演示与教学对照；该图为公开测试素材，仓库不声明对其拥有版权，也不对其再许可。
- **其余 10 张**（`shapes.png`、`doc.png`、`noisy.png`、`template.png`、`template_eye.png`、`barcode.png`、`qr.png`、`inpaint.png`、`inpaint_mask.png`、`surf_a.png`）: 来自母体 `<core-lib>\Demos\CVTool_Demo` / `<core-lib>\Demo_FPC\CVTool_Demo` 的演示测试素材（演示合成或公开扫描样张），仅用于演示页运行与自测；商业分发前请确认素材本身的来源许可或替换为自有素材。

## 2. 仍需注意的来源/合规边界

1. **内置默认位图字体资源**：`dep/raster/MemoryRaster_DefaultFont.RES` 为位图字体缓存资源，仓库内未记录原始字体名称与许可；商业发布前应补充原字体许可证明，或改用许可明确的开源字体重新生成替换。
2. **Serpent / MARS / Twofish 等密码算法实现提示**：母体 `Z.Cipher.imp_*` 部分注释提到参考实现（如 Serpent 官方参考实现），源文件内未单独声明许可；商业发布前应确认或改写。这些单元只被基础闭包带入，CV 算子不直接依赖加密功能。
3. **SIFT / SURF 特征点算法**：SIFT 与 SURF 在历史上涉及专利（各专利已过期或临近到期，依司法辖区而不同）；本仓库许可只涉及著作权，不提供 FTO 分析或专利授权，商业使用前请自行评估。
4. **演示测试图片**：`cvtool_lena.png` 等素材的版权归原权利人所有，仅作为算法演示输入，不属于本仓库 GPL-3.0 许可覆盖的原创内容。
5. **无担保**：本仓库按“现状”提供，不附带任何明示或暗示担保。

## 3. 维护规则

- 新增任何第三方代码、表或资源时，必须同步更新本文件和 `LICENSES/`，并在源文件保留原作者版权与许可提示。
- 禁止把来源不明或许可不兼容的代码粘贴进本仓库。
- 本文档最后更新：2026-12-21。
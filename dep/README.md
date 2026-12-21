# dep — CV 核心之外的最小依赖闭包

`dep/` 是从 Z 系母体 `<core-lib>\Render` 与 `<core-lib>` 基础库中按编译闭包导出的依赖层，只包含 CV 核心与 78 台演示真正编译用到的单元，共 304 个文件（195 个 `.pas`、105 个 `.inc`、2 个 `.obj`、1 个 `.rc`、1 个 `.RES`）。

- `dep/base/` — Z 基础层，86 个文件（36 个 `.pas`、48 个 `.inc`、2 个 `.obj`）：`Z.Core`、`Z.PascalStrings`、`Z.MemoryStream`、`Z.Geometry2D`、`Z.Geometry3D`、`Z.DFE`、`Z.Expression`、`Z.OpCode`、`Z.Status`、`Z.Status.Exception_Helper`、`Z.Cadencer`、`Z.Json`、`Z.Delphi.JsonDataObjects`（仅 Delphi 分支使用，MIT 许可）、`Z.Compress`、`Z.LZ4_Pas`、`Z.Snappy_Pas`、`Z.Cipher`、`Z.AES`、`Z.MD5`（含 `Z.MD5_32.obj` / `Z.MD5_64.obj` 汇编对象，仅 Windows）、`Z.Int128`、`Z.Instance.Tool`、`Z.ZDB2`、`Z.UnicodeMixedLib` 等，以及统一编译开关 `Z.Define.inc`。
- `dep/raster/` — 光栅引擎，216 个文件（157 个 `.pas`、57 个 `.inc`、1 个 `.rc`、1 个 `.RES`）：`Z.MemoryRaster` 光栅容器与内存图像编解码（`Z.MemoryRaster.JPEG.*`、`Z.MemoryRaster.PNG.*`、`Z.MemoryRaster.WEBP.*`）、`Z.MemoryRaster.Font.*` 字体栅格化、`Z.Agg.*` 抗锯齿光栅化器、`Z.JLS.*` JPEG-LS 路径，以及内置默认字体 `MemoryRaster_DefaultFont.RES`。
- `dep/render/` — 渲染引擎，2 个文件：`Z.DrawEngine.pas`（2D 绘制核心）与 `Z.DrawEngine.LCL.OpenGL.pas`（Lazarus / LCL OpenGL 画布后端，演示界面使用）。

使用约定：

- 单元名保持母体原名（本轮未改命名空间）。`src/`、`dep/base`、`dep/raster`、`dep/render` 四个目录都要加入编译器的单元搜索路径。
- 每个源文件通过 `{$I ...Z.Define.inc}` 引入统一编译开关，`Z.Define.inc` 位于 `dep/base/`，各文件的相对路径由 CodeBuilder 自动对齐（`src` 用 `..\dep\base\Z.Define.inc`，`dep/raster` 与 `dep/render` 用 `..\base\Z.Define.inc`）。
- 不包含 FFmpeg、H.264 / H.265、MiniAudio、Opus、GBK 等其它 Z 系模块；渲染引擎也只保留演示实际用到的核心与 LCL OpenGL 后端。
- 第三方来源、许可与残余风险见仓库根目录 [`THIRD_PARTY_NOTICES.md`](../THIRD_PARTY_NOTICES.md) 与 [`LICENSES/`](../LICENSES/README.md)。
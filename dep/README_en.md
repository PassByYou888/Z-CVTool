# dep — the minimal dependency closure behind the CV core

`dep/` is the dependency layer exported by CodeBuilder from the Z upstream tree (`<core-lib>\Render` plus the root `<core-lib>` base library). It contains only the units that the CV core and the 78 demos actually compile against: 304 files in total (195 `.pas`, 105 `.inc`, 2 `.obj`, 1 `.rc`, 1 `.RES`).

- `dep/base/` — the Z base layer, 86 files (36 `.pas`, 48 `.inc`, 2 `.obj`): `Z.Core`, `Z.PascalStrings`, `Z.MemoryStream`, `Z.Geometry2D`, `Z.Geometry3D`, `Z.DFE`, `Z.Expression`, `Z.OpCode`, `Z.Status`, `Z.Status.Exception_Helper`, `Z.Cadencer`, `Z.Json`, `Z.Delphi.JsonDataObjects` (Delphi branch of `Z.Json` only, MIT licence), `Z.Compress`, `Z.LZ4_Pas`, `Z.Snappy_Pas`, `Z.Cipher`, `Z.AES`, `Z.MD5` (with the `Z.MD5_32.obj` / `Z.MD5_64.obj` assembly objects, Windows only), `Z.Int128`, `Z.Instance.Tool`, `Z.ZDB2`, `Z.UnicodeMixedLib` and the shared compiler switch file `Z.Define.inc`.
- `dep/raster/` — the raster engine, 216 files (157 `.pas`, 57 `.inc`, 1 `.rc`, 1 `.RES`): the `Z.MemoryRaster` raster container with in-memory JPEG / PNG / WEBP codecs (`Z.MemoryRaster.JPEG.*`, `Z.MemoryRaster.PNG.*`, `Z.MemoryRaster.WEBP.*`), font rasterisation (`Z.MemoryRaster.Font.*`), the anti-aliased rasteriser `Z.Agg.*`, the `Z.JLS.*` JPEG-LS path, and the built-in default font `MemoryRaster_DefaultFont.RES`.
- `dep/render/` — the render engine, 2 files: `Z.DrawEngine.pas` (2D drawing core) and `Z.DrawEngine.LCL.OpenGL.pas` (Lazarus / LCL OpenGL canvas backend used by the demos).

Usage notes:

- Unit names are kept unchanged from the upstream tree (no namespace rewrite in this round). Add all four directories — `src`, `dep/base`, `dep/raster`, `dep/render` — to the compiler unit search path.
- Every source file pulls in the shared switches through `{$I ...Z.Define.inc}`. `Z.Define.inc` lives in `dep/base/`; CodeBuilder aligned the relative include paths (`..\dep\base\Z.Define.inc` from `src`, `..\base\Z.Define.inc` from `dep/raster` and `dep/render`).
- FFmpeg, H.264 / H.265, MiniAudio, Opus, GBK and other Z family modules are not included; the render engine is trimmed to the core and the LCL OpenGL backend that the demos use.
- Third-party origins, licences and residual risks are listed in [`THIRD_PARTY_NOTICES.md`](../THIRD_PARTY_NOTICES.md) and [`LICENSES/`](../LICENSES/README.md).
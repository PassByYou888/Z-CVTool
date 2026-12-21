# docs — Z-CVTool 文档导航

这个目录是 Z-CVTool 的使用与算法资料入口。仓库首页见 [`../README.md`](../README.md)，演示清单与自动化说明见 [`../demo/README.md`](../demo/README.md)，依赖层说明见 [`../dep/README.md`](../dep/README.md)。

- [`units.md`](units.md) — `src/` 60 个 `Z.MemoryRaster.CVTOOL.*` 单元的地图：按功能族列出每个单元的行数与职责。
- [`README_en.md`](README_en.md) — English version of this page.

## 核心概念：`TRasterPlane8` 与 `TMRaster`

`src/` 的全部算法都工作在单通道 8 位平面 `TRasterPlane8` 上，而图片文件读写、显示和渲染在 `TMRaster`（`dep/raster/Z.MemoryRaster.pas`）里完成。两者之间用 `BuildFromRaster` / `ToRaster` / `ToMorphomatics` 桥接，桥接都会做一次全图拷贝。一段流水线里建议只在边界转换一次，中间全程使用 `TRasterPlane8`。

必须记住的约定（来自 `Z.MemoryRaster.CVTOOL.Base.pas` 的原文说明）：

- `TRasterPlane8` 恰好占用 `Width * Height` 字节，行主序、无 padding；`Bits` 是借用视图，`SetSize` / `Assign` 之后立即失效。
- 默认灰度转换是 R、G、B 的算术平均 `(R + G + B) / 3`，与 `Z.MemoryRaster` 的形态学入口口径一致；需要 BT.601（`0.299 / 0.587 / 0.114`）时显式调用 `gmLuma`。与 OpenCV 对比时注意这个差异。
- 积分图一律使用 `Int64`（8192×8192 的 8 位平面，积分和可达约 1.7e10，32 位装不下）。
- 60 个单元全部是自由函数，没有统一的“处理管线对象”，调用顺序由调用方保证。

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
      ThresholdPlaneTo(Plane, Mask, T, 255);   // 二值掩码写进 Mask
      OutRaster := Mask.ToRaster;              // 回到 TMRaster 显示或保存
      try
        OutRaster.SaveToPNGFile('mask.png');
      finally
        OutRaster.Free;
      end;
    finally
      Mask.Free;
      Plane.Free;
    end;
  finally
    Src.Free;
  end;
end.
```

命令行编译示例：

- FPC：`fpc -Mdelphi -Fusrc -Fudep\base -Fudep\raster -Fudep\render -Fisrc -Fidep\base -Fidep\raster -Fidep\render -FU<单元输出目录> -FE<exe 输出目录> YourProgram.lpr`
- Delphi（x64 示意）：把上述四个目录加入 `-U` 搜索路径，并保留 Delphi 自带的 RTL 命名空间路径即可；仓库只在 Windows x64 上做过 Delphi 核心单元冒烟编译（见首页验证范围）。

## 推荐阅读顺序

1. `src/Z.MemoryRaster.CVTOOL.Base.pas` 头部的容器约定与 `TRasterPlane8` 声明。
2. `Threshold.pas` → `Canny.pas` → `Hough.pas`：经典边缘与直线/圆检测链。
3. `Contours.pas` → `ConnectedComponents.pas` → `Moments.pas`：形状度量链。
4. `Warp.pas` / `Homography.pas`：文档矫正与透视还原。
5. `QRCode.pas` / `Barcode.pas`：自带检测到解码全流程的现成码识别。

## 相关文档

- 演示：`demo/README.md` 列出 78 台 LCL 演示的标题、标签与自动运行方式；全部界面截图平铺在首页 README 末尾。
- 构建与复现：`source-data/README.md` 记录 CodeBuilder 导出配置与 PRP 恒等任务单。
- 许可与风险：`THIRD_PARTY_NOTICES.md`、`LICENSES/README.md` 与首页的《授权与法律风险自评清单》。
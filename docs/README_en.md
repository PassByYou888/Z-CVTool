# docs — Z-CVTool documentation index

This folder is the entry point for usage and algorithm notes. The repository front page is [`../README.md`](../README.md), the demo index and automation notes are in [`../demo/README.md`](../demo/README.md), and the dependency layer is described in [`../dep/README.md`](../dep/README.md).

- [`units.md`](units.md) — map of the 60 `Z.MemoryRaster.CVTOOL.*` units in `src/`: each unit's line count and responsibility grouped by family (written in Chinese).
- [`README.md`](README.md) — Chinese version of this page.

## Key concept: `TRasterPlane8` and `TMRaster`

Every algorithm in `src/` works on a single-channel 8-bit plane, `TRasterPlane8`, while file I/O, display and rendering use `TMRaster` (`dep/raster/Z.MemoryRaster.pas`). The two are bridged by `BuildFromRaster` / `ToRaster` / `ToMorphomatics`, and every bridge call copies the whole image. Convert once at the boundary of a pipeline and keep the work in `TRasterPlane8` in between.

Conventions to remember (quoted from the header of `Z.MemoryRaster.CVTOOL.Base.pas`):

- `TRasterPlane8` owns exactly `Width * Height` bytes, row-major with no padding; `Bits` is a borrowed view that becomes invalid after `SetSize` / `Assign`.
- The default grey conversion is the arithmetic mean `(R + G + B) / 3`, matching the existing `Z.MemoryRaster` morphology entry points; call `gmLuma` explicitly for BT.601 (`0.299 / 0.587 / 0.114`). Expect visible differences against OpenCV unless you do so.
- Integral images are always `Int64` (an 8-bit 8192x8192 plane reaches about 1.7e10, far beyond 32 bits).
- All 60 units export free functions; there is no pipeline object, so the caller owns the call order.

## Minimal integration

Add `src`, `dep/base`, `dep/raster` and `dep/render` to the compiler unit search path (Delphi Library Path, or FPC `-Fu` / `-Fi`) and reference the units you need in `uses`. The example below loads a PNG, builds an Otsu binary mask and saves the mask back to PNG:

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
      Plane.BuildFromRaster(Src);              // default mean grey
      T := OtsuThresholdPlane(Plane);          // Otsu automatic threshold
      ThresholdPlaneTo(Plane, Mask, T, 255);   // binary mask into Mask
      OutRaster := Mask.ToRaster;              // back to a TMRaster for display or saving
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

Command-line example:

- FPC: `fpc -Mdelphi -Fusrc -Fudep\base -Fudep\raster -Fudep\render -Fisrc -Fidep\base -Fidep\raster -Fidep\render -FU<unit output dir> -FE<exe output dir> YourProgram.lpr`
- Delphi (x64 sketch): add the same four directories to `-U` plus the standard RTL namespace paths; this repository only ran a Delphi core-unit smoke compile on Windows x64 (see the verification scope on the front page).

## Suggested reading order

1. Container conventions and `TRasterPlane8` in the header of `src/Z.MemoryRaster.CVTOOL.Base.pas`.
2. `Threshold.pas` -> `Canny.pas` -> `Hough.pas`: the classic edge / line / circle chain.
3. `Contours.pas` -> `ConnectedComponents.pas` -> `Moments.pas`: the shape measurement chain.
4. `Warp.pas` / `Homography.pas`: document rectification and perspective restoration.
5. `QRCode.pas` / `Barcode.pas`: self-contained detection-to-decode readers.

## Related documents

- Demos: `demo/README.md` lists all 78 LCL demos with titles, tags and automation flags; every screenshot is embedded at the end of the front-page README.
- Build and reproduction: `source-data/README.md` documents the CodeBuilder export config and the identity PRP task.
- Licence and risk: `THIRD_PARTY_NOTICES.md`, `LICENSES/README.md`, and the "Licensing and legal risk checklist" in the front-page README.
# source-data — 可审计的构建数据源

这个目录保存本轮把 Z 系母体里的 CVTOOL 体系剥离成 `Z-CVTool` 仓库时实际使用的机器可读配置、PRP 任务单、模型与验证记录，方便任何人复核“仓库里的 364 个源码文件和工程文件是怎么来的”。

- `codebuilder/Z-CVTool.code_cfg` — CodeBuilder 导出配置。5 条规则分别从 `<core-lib>\Render` 导出 60 个 CV 单元到 `src/`、导出光栅引擎 216 个文件到 `dep/raster/`、导出 `Z.DrawEngine.pas` 到 `dep/render/`、从 `<core-lib>\Render\LCL_Opengl` 导出 `Z.DrawEngine.LCL.OpenGL.pas` 到 `dep/render/`、从 `<core-lib>` 导出 86 个基础库文件到 `dep/base/`；共选中 364 个文件，为 219 个文件规范了 `{$I ...Z.Define.inc}` 相对路径，0 个指令错误。`Output_Path` 已改为相对路径 `out`。
- `pascal-unit-rewriter/job.json` — PascalUnitRewriter（PRP）任务单（schema `pascal-unit-rewrite/v1`）。本轮没有要求更换命名空间，`units` / `symbols` / `custom` 全为空，是一次恒等运行。`source_dir` 仍写作原始绝对路径 `<repos>\Z-CVTool`，在别的机器上重跑前请改成你的检出目录。
- `pascal-unit-rewriter/Z-CVTool.OX2` 与 `Z-CVTool_Model.OX2` — 由 `PascalRewriteModelCli build` 生成的空规则工作区模型与三流执行模型（stats 0/0/0/0）。
- `pascal-unit-rewriter/validate_report.json`、`build_report.json` — 上述模型校验（`VALIDATION_OK`）与构建（`BUILD_OK`）的报告。
- `verification/` — 本轮各项实测记录：CodeBuilder 导出摘要、FPC 3.2.2 与 Delphi 13 冒烟编译结果、PRP 恒等比对结果、78 台演示构建与自测汇总。

重跑方法（需要安装 CodeBuilder 与 PascalUnitRewriter，路径以你本机为准）：

```powershell
SourceCodeBuilderTool.exe source-data\codebuilder\Z-CVTool.code_cfg out_dir --log export.log
Push-Location source-data\pascal-unit-rewriter
PascalRewriteModelCli.exe validate --spec job.json --report validate_report.json
PascalRewriteModelCli.exe build --spec job.json --report build_report.json
Pop-Location
Copy-Item -Recurse <repos>\Z-CVTool prp_target
PRP.exe -M:source-data\pascal-unit-rewriter\Z-CVTool_Model.OX2 -D:prp_target
```

`Z-CVTool.code_cfg` 与 `job.json` 中的 `<core-lib>\Render`、`<core-lib>`、`<repos>\Z-CVTool` 都是母体机器的原始绝对路径，仅作为构建记录保留；当前仓库源码树已经是 PRP 处理后的结果，所以对当前树重跑 PRP 只会得到同样的恒等结果（PRP 写回 2 个被规范化的文件后与仓库逐字节一致）。
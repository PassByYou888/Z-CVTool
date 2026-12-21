# source-data — auditable build inputs

This directory keeps the machine-readable configuration, the PRP job, models and verification records used to extract the CVTOOL layer from the upstream tree into the `Z-CVTool` repository, so anyone can audit where the 364 source files and project files come from.

- `codebuilder/Z-CVTool.code_cfg` — the CodeBuilder export configuration. Five rules export 60 CV units from `<core-lib>\Render` to `src/`, 216 raster-engine files from `<core-lib>\Render` to `dep/raster/`, `Z.DrawEngine.pas` to `dep/render/`, `Z.DrawEngine.LCL.OpenGL.pas` from `<core-lib>\Render\LCL_Opengl` to `dep/render/`, and 86 base-library files from `<core-lib>` to `dep/base/`. In total 364 files were selected and 219 `{$I ...Z.Define.inc}` directives were normalised with 0 bad directives. `Output_Path` is a relative `out`.
- `pascal-unit-rewriter/job.json` — the PascalUnitRewriter (PRP) job (schema `pascal-unit-rewrite/v1`). No namespace change was requested, so `units` / `symbols` / `custom` are empty and the run is an identity. `source_dir` still holds the original absolute path `<repos>\Z-CVTool`; change it to your checkout before rerunning elsewhere.
- `pascal-unit-rewriter/Z-CVTool.OX2` and `Z-CVTool_Model.OX2` — the empty-rule workspace model and three-stream execution model produced by `PascalRewriteModelCli build` (stats 0/0/0/0).
- `pascal-unit-rewriter/validate_report.json`, `build_report.json` — the model validation (`VALIDATION_OK`) and build (`BUILD_OK`) reports.
- `verification/` — measured results for this release: CodeBuilder export summary, FPC 3.2.2 and Delphi 13 smoke builds, PRP identity comparison, and the 78-demo build and self-test summary.

Rerun outline (CodeBuilder and PascalUnitRewriter must be installed; adjust paths for your machine):

```powershell
SourceCodeBuilderTool.exe source-data\codebuilder\Z-CVTool.code_cfg out_dir --log export.log
Push-Location source-data\pascal-unit-rewriter
PascalRewriteModelCli.exe validate --spec job.json --report validate_report.json
PascalRewriteModelCli.exe build --spec job.json --report build_report.json
Pop-Location
Copy-Item -Recurse <repos>\Z-CVTool prp_target
PRP.exe -M:source-data\pascal-unit-rewriter\Z-CVTool_Model.OX2 -D:prp_target
```

The `<core-lib>\Render`, `<core-lib>` and `<repos>\Z-CVTool` paths in `Z-CVTool.code_cfg` and `job.json` are the original absolute paths on the build machine and are kept only as a build record. The current tree is already post-PRP, so rerunning PRP on it is an identity (after writing back the 2 normalised files the output is byte-identical to the repository).
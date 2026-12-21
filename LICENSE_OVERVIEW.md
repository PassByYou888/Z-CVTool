# Z-CVTool 许可协议统一说明

> 适用项目：`Z-CVTool`（GitHub：`PassByYou888/Z-CVTool`）
> 规范版本：Z 系 GitHub 开源项目《许可协议统一规范》v1.0（2026-12-21）
> 整理基线：`main` 分支提交 `12765d9`（整理前 HEAD）；本文件只汇总许可事实，不替代根 `LICENSE` 与第三方许可原文，也不构成法律意见。

## 1. 结论速览

- 项目定位：Object Pascal 计算机视觉与图像处理算子库 + 78 台测试台
- 根许可：**GPL-3.0（README 与根 LICENSE 未写 or later，按 GPL-3.0-only 记录）**
- SPDX 标识：`GPL-3.0-only`
- 版权归属：Copyright (C) 2024-2026 老张（PassByYou888）；OpenCV 及其他第三方版权归各权利人
- 根许可全文：`LICENSE`（GNU GPL v3.0 全文）
- 第三方材料登记：`THIRD_PARTY_NOTICES.md` 逐项清单 + `LICENSES/` 许可全文
- 许可结构：GPL-3.0-only 主许可 + 第三方组件各自许可（已登记并附全文）
- 商业分发关注度：**中**。主许可为 GPL-3.0-only，且 60 个 CV 单元中 57 个带 OpenCV 派生线索；内置字体许可未留档、部分算法存在专利背景。

## 2. 原创部分与许可范围

`src/` 的 CV 核心算子（60 个 `Z.MemoryRaster.CVTOOL.*.pas`）及 `demo/` 由作者编写或移植整理，作者编写部分按 GPL-3.0 发布；`dep/` 是编译依赖闭包，不全是作者原创。

## 3. 第三方组件与派生来源

- OpenCV 派生线索：60 个 CV 单元中 57 个文件头引用 OpenCV `modules/...` 或 `Ported from`；OpenCV 4.x 为 Apache-2.0（早期 3.x 为 BSD-3-Clause），须保留版权、NOTICE、修改声明与许可全文；仓库不包含完整 OpenCV 工程，也不链接 OpenCV 库。
- 图形与图像：AGG 2.4 / AggPasMod（AGG 2.4 Public License）、pascal_jls（MIT）、CharLS 参考（BSD-3-Clause）、IJG JPEG（IJG License）、libwebp 派生（BSD-3-Clause，Google）。
- 基础组件：JsonDataObjects（MIT）、mbed TLS Blowfish（Apache-2.0，ARM Limited）、MD5 汇编（Peter Sawatzki / Maxim Masiutin，MPL-2.0 或 LGPL-3.0-or-later）、Serpent 参考实现（上游未附明确许可，残余风险）、Google Snappy（BSD-3-Clause）。
- `dep/base/Z.AES.pas`、`Z.Int128.pas` 等历史密码单元需按 notices 登记继续复核；更多逐项见 `THIRD_PARTY_NOTICES.md`，全文见 `LICENSES/`（AGG-2.4、Apache-2.0、BSD-3-Clause-CharLS、BSD-3-Clause-libwebp、IJG、LGPL-3.0、MIT）。

## 4. 非代码资产、预编译产物与外部依赖

- 内置默认位图字体 `dep/raster/MemoryRaster_DefaultFont.RES` 与 `.rc`：原始字体名称与许可未记录，属残余风险。
- 78 张演示截图由各实验台 `--selftest` 实际运行生成，测试图为自包含样例。

## 5. 专利、标准与名称

- SIFT / SURF、GrabCut、二维码/条码等算法可能存在历史专利或商标背景；GPLv3 只授予著作权，不提供专利授权或 FTO。
- OpenCV 名称与商标仅用于说明派生来源，不得暗示背书。

## 6. 分发义务与使用前自评

- 分发源码或二进制前：保留 `LICENSE`、版权声明与源文件头归属；随分发附带仓库现有 `THIRD_PARTY_NOTICES.md` 与 `LICENSES/` 中的第三方声明与全文。如项目为 GPL 许可，须按 GPLv3 提供对应源码并沿用同一许可。
- 修改第三方文件时：保留原版权头与许可声明，并注明修改内容与日期。
- 商业分发、闭源集成、应用商店或硬件内置前：逐项核对第 3、4、5 节的第三方条款与专利状态；GPL 项目不得把衍生作品改为闭源专有许可。
- 不接受任一残余风险时：先替换相关组件或取得授权，否则不要使用或分发。

## 7. 残余风险与待办

- 内置位图字体来源与许可未留档。
- OpenCV 派生单元的 NOTICE、修改声明与许可全文义务需在分发时逐项落实；演示自测不代表与 OpenCV 逐位等价。
- 历史 AES/Int128 等来源需按 notices 继续复核；仅在 Windows x64 验证。

## 8. 维护规则

- 根 `LICENSE` 是根许可的唯一权威文本；本文件只做汇总，冲突时以根许可与第三方原文为准。
- 新增或升级第三方代码、资源、预编译产物时，同步更新 `THIRD_PARTY_NOTICES.md`、`LICENSES/`、源文件头与本文件。
- 第三方许可不得被根许可覆盖或重写；不得删除上游版权头与许可文本。
- 修改本文件须更新整理日期与基线提交。

## 9. 声明

本文件不构成法律意见，不提供专利 FTO 分析，也不构成权利无瑕疵担保。采用前请按自身使用场景核对全部许可原文；有商业或合规疑问时咨询专业律师。

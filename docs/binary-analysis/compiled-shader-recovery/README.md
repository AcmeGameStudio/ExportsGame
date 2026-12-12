# 原包 Shader 编译程序恢复

输入只读：`.unity_resource_work/Hexa_Sort/com.gamebrain.hexasort/assets/bin/Data`。

运行：`PYTHONPATH=<UnityPy依赖目录> python3 scripts/recover_hexa_compiled_shaders.py`。UnityPy 1.25.4 验证通过，未修改原包。

- `shader-index.json`：原包 110 种 Shader 位置索引。
- `evidence.json`：本工程依赖 21 种 Shader，1822 个 GLES3 变体的原始文件/pathID、平台、关键字、程序长度和 SHA256。
- 默认保留 108 个代表性 forward / 无关键字 pass 文本（含本轮引用的 FlatKit-354）；`retained` 标明文件是否落盘。加 `--all-variants` 可重建全部文本。
- `HexaRecoveredSurface.hlsl` 使用恢复出的材质数学，光照/反射/阴影接当前 URP；编译程序可恢复不代表原 ShaderGraph 工程或所有变体已移植。当前实现与边界见架构专题《特殊玩法原生动作与Shader恢复》。

恢复脚本和原包取证由 ExportsGame 子模块维护；默认依据本子模块保存的 `source-material-selection.json` 选择世界材质，不依赖父工程存在；可用 `--manifest <path>` 显式替换选择集，不读取或修改运行时资源。

## 变体与原包光照复核

`raw-lighting-settings.json` 直接来自原包 globalgamemanagers / level1，确认原版 6000.3.5f2 使用 Linear；导出 ProjectSettings 的 Gamma 值不可靠。`raw-shader-properties.json` 包含真实 Color 类型/HDR flags 与 forward 的 RGB/Alpha Blend、Cull、ZWrite、AlphaToMask 固定状态。`lighting-source.json` 记录假设和单变量图像验证；`default-skybox.json` 是原 Default-Skybox 参数。`material-variant-map.json` 记录集成材质的局部关键词和候选编译程序。

恢复范围现为 22 种 Shader / 1825 个 GLES3 程序散列，额外包含 Procedural 天空盒三个 sun 分支。默认同时保留原材质启用的关键词组合及其阴影分支；完整程序可用 --all-variants 重建。固定 pass 状态和 HDR 标记不能从材质 YAML 或 DummyShader 推断。

原 level1 没有生成/自定义反射、光照探针或 lightmaps。与原图三种颜色交叉检查，编辑器自动产生的天空盒反射会引入额外偏色；禁用该新增反射后红、绿、蓝主色分别与原图一致。保持原 `reflectionIntensity=1`，父工程以原资源可用性投影，不能补入没有源证据的环境贴图。

本轮扩展后默认落盘 229 个代表/材质关键词/阴影程序，完整保留 1825 个程序散列；原始字段提取由 `scripts/inspect_hexa_lighting.py` 重现。

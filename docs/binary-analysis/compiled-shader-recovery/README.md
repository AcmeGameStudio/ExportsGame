# 原包 Shader 编译程序恢复

输入只读：`.unity_resource_work/Hexa_Sort/com.gamebrain.hexasort/assets/bin/Data`。

运行：`PYTHONPATH=<UnityPy依赖目录> python3 scripts/recover_hexa_compiled_shaders.py`。UnityPy 1.25.4 验证通过，未修改原包。

- `shader-index.json`：原包 110 种 Shader 位置索引。
- `evidence.json`：本工程依赖 21 种 Shader，1822 个 GLES3 变体的原始文件/pathID、平台、关键字、程序长度和 SHA256。
- 默认保留 108 个代表性 forward / 无关键字 pass 文本（含本轮引用的 FlatKit-354）；`retained` 标明文件是否落盘。加 `--all-variants` 可重建全部文本。
- `HexaRecoveredSurface.hlsl` 使用恢复出的材质数学，光照/反射/阴影接当前 URP；编译程序可恢复不代表原 ShaderGraph 工程或所有变体已移植。当前实现与边界见架构专题《特殊玩法原生动作与Shader恢复》。

恢复脚本和原包取证由 ExportsGame 子模块维护；当前默认以父工程 `docs/hexa-presentation-source/manifest.json` 选择集成依赖，不读取或修改父工程运行时资源。

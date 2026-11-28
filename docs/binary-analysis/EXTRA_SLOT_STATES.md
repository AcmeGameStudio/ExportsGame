# Hexa 6.2.20 额外格：RV、Coin、Plus

范围：本地 ARM64 原包静态分析；与 [棋盘表现](CELL_BOARD_VISUALS.md) 使用相同 binary、metadata 版本。地址为该版本 RVA。未在原版设备捕获配置或点击结果；下述条件假定引用对象和配置有效，运营配置可能改变运行结果。

## 层次与显示

关卡 `CellState.RV=1` 是格子状态；`RvHex._extraSlotType` 是此格子提示类型：0=RV，1=Coin，2=Plus。`RvHex.CheckForCellState`（`0x21c1708`）取得配置类型，变化时更新文案，然后分别设置 `RV`、`Coin`、`Plus` 的 GameObject 显隐。字段偏移 `0x28/0x30/0x38` 与对应 metadata 名称一致。相同类型提前返回，因此不是每次调用都强制重置显隐。

## 已恢复的包内配置及本地存档

原包 `sharedassets0.assets.split152` 的 `v_ExtraSlotJson` 内含完整 JSON；29 份本地 `playerprefs.xml` 中的 `ExtraSlotJson` 解码后与它一致。它们可能来自同一设备、实验或经过修改的存档，不能视为 29 个独立用户，也不能证明其他用户或当前线上配置一致。原配置与另外 7 份包内候选配置及来源校验见 [配置证据](EXTRA_SLOT_CONFIG_EVIDENCE.json)。

| 项 | 默认资源与本地备份的值 | 含义和边界 |
|---|---|---|
| 金币价格表 | `[20]` | 该配置下索引超出后仍取最后一项，因此有效索引对应 20 金币。 |
| 额外格配置 | `IsEnabled=true`，`IsFeatureEnabled=true`，`SplitRVAndCoin=true` | 允许进入混合分配，还受索引与调用参数控制。 |
| Plus 与优先级 | `EnablePlusIcon=false`、`PrioritizeRV=false` | 该配置下 Plus 条件不成立；不能推广到其他配置。 |
| 保存和条件 | `PersistExtraSlotsState=false`、`IsHybirdSetupConditional=false` | 普通路径不启用上述状态持久化开关；混合路径仍有按格坐标的存档，二者不是同一机制。 |
| 金币 | 启用；低余额直达商店=true、低余额弹窗=false、允许低余额显示 RV=true | 表现仍取决于进入普通或混合路径及点击时状态。 |
| RV | 启用；限额=false；配置限额=3、冷却=60 分钟 | 限额关闭时不能把 3 次当成当前有效限制。 |
| 其余 | `ApplyPermanentOnceConverted=false`、`LevelDeltaForConversion=1`、`IsRvButtonOnLeft=false` | 保留原配置值；具体 UI 和转换时机需结合其他调用路径。 |

`CustomHybirdSetup` 中，额外格总数为 1/2/3/4 时分别配置 RV:Coin 为 **0:1、1:1、1:2、2:2**。原方法用格子总数匹配配置项，生成对应数量的 0（RV）和 1（Coin），以当前关卡作为随机数种子洗牌，再按格子列表索引取值；已有坐标存档优先。生成器只缓存最近一次种子和列表，分配结果还依赖格子的索引顺序与随机数实现，不能按左右位置直接推断，也不能仅凭比例推算某个坐标。未找到匹配数量时会走回退列表路径，不能把上述四项推广到更多格子。

同一个原包里还有七段候选配置：其中可见 `[15]` 和 `[10,15,20,25]`，也有开启 Plus 的配置。它们证明配置可变，但仅凭资源附近顺序不能确认任何候选当前已生效；不得将候选价格与本地备份价格混为一谈。

## 普通选择路径

`ExtraSlotConfig.CellState`（`0x2195ec4`）的返回值可以按以下顺序表达。这里 `coin` 是 `IsCoinEnabled` 的计算结果，`rv` 是 `IsRVAvailable` 的计算结果，均非单纯读取原始开关。

1. `CanShowPlusIcon` 为真：返回 2（Plus）。
2. 否则，若 `coin` 为假 **或** `PrioritizeRV` 为真：`rv` 真返回 0，假返回 1。
3. 否则，若 `rv` 为真且余额不足：`OpenPopUpOnLowBalance` 真返回 1，假返回 0。
4. 其他情况返回 1。

这是 `CellState()` 的真值顺序，不是所有格子的完整入口：`GetCellState` 还可能进入混合分配、使用持久化的历史状态，或直接返回 0，见下文。返回 Coin 也不保证余额充足。

`CanShowPlusIcon`（`0x2195f8c`）要求以下条件**全部**成立：`IsTestEnabled`、`EnablePlusIcon`、用户存档 `IsCoinOnly == false`、`CoinData.IsEnabled`、`RVData.IsEnabled`。`IsTestEnabled`（`0x2196764`）同时检查配置基类偏移 `0x18` 的开关和 `ExtraSlotInfo.IsFeatureEnabled`；前者的语义名称尚未独立确认。这里使用原始 `CoinData/RVData.IsEnabled`，不是下述经过余额和广告额度判断的 getter。因此 Plus 的显示条件本身不要求余额充足，也不直接检查广告剩余额度。

`IsCoinEnabled`（`0x2196014`）：测试功能关闭或金币配置未开启时为假；若余额不足且 `CanShowRVOnLowBalance` 为真则为假；否则为真。余额不足（`0x21961a8`）是 `CoinCost > 当前金币余额`。

`IsRVAvailable`（`0x21960dc`）：测试功能关闭时返回真；`IsCoinOnly` 为真时返回假。其余情况下，低余额且 `CanShowRVOnLowBalance` 开启并且用户数据允许 RV 时返回真；否则需 `RVData.IsEnabled` 且用户数据允许 RV。用户数据的额度判断在未启用限额时允许 RV，启用限额时读取存档的 `RVAvailable`（`0x21968d4`）。这表示配置/额度层面的可用性，不等同广告 SDK 已加载。

## 混合分配与持久化

`GetCellState`（`0x2195b84`）在有效索引、`SplitRVAndCoin` 及调用方开关满足时，可进入混合路径。启用 `IsHybirdSetupConditional` 时还会检查关卡是否在 `SplitCellList`；不满足时该分支直接返回 0。进入 `SplitCellesForHybirdSetup` 后，优先读取该格已保存的类型，否则用总格数、索引、`CustomHybirdSetup` 和当前关卡生成分配并保存。配置项 metadata 含 `RvSlotCount`、`CoinSlotCount`；生成器 `Utilities.CustomHybirdCellListGenerator.GetSplit` 为 `0x1fca224`。

混合路径最后经过 `ApplyLowBalanceConversion`（`0x2196244`）：原类型为 Coin、`ConvertCoinToRVOnLowBalance` 开启、余额不足且 RV 可用时返回 RV，否则维持原类型。非混合路径若关卡未变且 `PersistExtraSlotsState` 开启则读取 `PreviousCellState`，否则重新计算并保存。上述保存和调用时机是静态控制流，不能推断线上具体分配比例、随机结果或配置值。

## 金币价格与点击

`ExtraSlotConfig.CoinCost`（`0x21967b0`）使用用户数据 `SlotsUnlocked` 作为 `CoinCostList` 的索引；超过列表长度取最后一项（`GetNextCoinUnlockPrice`，`0x2196818`）。这依赖非空有效价格表；已恢复的包内默认和本地备份价格为 `[20]`，其他候选配置价格不同。`SlotsUnlocked` 是存档字段名称，不能仅凭名称断言它只统计金币解锁。

`RvHex.Unlock`（`0x21c1864`）点击时重新检查 `CanShowPlusIcon`：为真打开 `UI.ExtraSlotView.Create`；否则缓存类型为 1 走 `UnlockUsingCoins`，其余走 `UnlockUsingRV`。因此显示状态与点击时重新读取的条件可能不同。

- 金币路径（`0x21c1918`）：余额足够调用 `BuySlotWithCoin`；不足时，若 `CanOpenShopOnLowBalance` 为真打开商店，否则打开额外格视图。购买函数（`0x21c1c70`）读取价格、将格子设 Open、触发棋盘重检、调用金币系统和 `SpendCoin`，并刷新其他额外格价格显示。具体货币系统内部扣款失败语义尚未逐调用验证，不能由调用顺序推断事务原子性。
- RV 路径（`0x21c19b8`）：进入广告相关流程并可启动加载协程；奖励成功入口 `BuySlotWithRV`（`0x21c214c`）将格子设 Open 并触发重检。广告失败、取消和无网络的全部反馈仍需设备验证。
- Plus 视图：`UI.ExtraSlotView` metadata 包含 `CoinCostText`、`CoinBtn`、`RVBtn`、关闭按钮及商品展示组件；`OnCoinButtonPressed` 检查余额并调用监听器，`RewardCollectRV` 将奖励交给监听器。`RvHex` 实现的监听入口包括 `PurchaseWithCoin`、`PurchaseWithRV` 和 `OpenShopFromView`。可确认视图存在两类购买入口，但按钮实际显隐、商店商品与动画受其他配置影响，未逐帧验证。

## 当前工程边界

当前工程 [HexaCellLockVisual](../../../UnityProject/Assets/GameScripts/HotFix/GameLogic/Sort/Rules/Hexa/Presentation/HexaCellLockVisual.cs) 只投影关卡 RV 状态，关闭 Coin，不处理 Plus；其 `ResetForPool` 也未重置 Plus。对 `GameScripts/HotFix/GameLogic` 搜索 `ExtraSlot`、`OpenExtraSlot`、`UnlockUsingCoins` 未发现对应功能实现；工程存在通用广告服务，不等于原版额外格配置、金币购买或 Plus 弹窗已接入。此结论限于所搜索的代码范围。

复核字段可运行：`rtk proxy python3 -c 'import sys,json; sys.path.insert(0,"scripts"); from inspect_hexa_runtime_layout import Inspector; x=Inspector(); print(json.dumps([x.layout(n) for n in ["Gameplay.RvHex","Gameplay.ExtraSlotInfo","Gameplay.ExtraSlotCoinInfo","Gameplay.ExtraSlotRVInfo","ExtraSlotUserSaveInfo","UI.ExtraSlotView"]], indent=2))'`。普通状态和混合分支指令已归档于 [SpecialEvidence.asm](SpecialEvidence.asm)；其余地址可用项目的 `Inspector` 和 Capstone 从本地匹配二进制提取。如需确认当前线上覆盖和某坐标的实际表现，仍需在原版设备采集实际配置、存档和广告状态，并覆盖余额充足/不足、RV 额度、Plus 开关、混合分配与重进关卡。

# UFE 配置表维护

配置数据以 [Datas](Datas) 下的 XLSX 为准。Unity 的 UFE 编辑窗口和 Excel/WPS 都可以维护原表，客户端只使用 Luban 导出的 JSON。原有 276 份配置的 ID 保持不变，均为 32 位小写十六进制字符串。编辑名称时保留 ID。

## 在 Unity 里维护

1. 在编辑模式打开 **Window → UFE**，选择 **Global Editor**、**Character Editor**、**Move Set Editor**、**Move Editor**、**A.I. Editor**、**Simple AI Editor** 或 **Hit Box Editor**。下拉框按名称和 ID 前八位区分同名配置。第一次打开会调用 Luban 读取当前 XLSX，需要等待导表和回读完成。
2. 用原来的面板修改数值、判定框、动画、音效和关联配置。新建记录可用编辑窗口的创建按钮或 **Assets → Create → UFE**。新条目拥有独立 ID，需在相应的招式集、角色或全局配置中选用后才参与对局。场景内的 UFE、对战入口和录制工具按下拉框选用已导出的配置。
3. 点 **Save XLSX** 或 **Tools → Luban → Save XLSX and export**。本次会一起处理已改动的表，先在临时目录导出并回读校验，再替换有变化的 XLSX 和 JSON。**Auto** 在改动停止约 1.2 秒后触发同一流程。等到 Console 出现 `[XLSX]` 成功消息再切换播放模式或重编译脚本。首次加载和保存期间编辑器需同步等待。
4. **Undo / Redo** 用于窗口中已记录的字段修改。**Reload** 或 **Tools → Luban → Reload XLSX** 将放弃各窗口未保存的更改并重读原表。外部改表后保存会触发文件哈希冲突保护，请先记录窗口里需要保留的值，关闭占用文件的程序，重新加载后再合并。
5. 动画采样仍从 `Assets/UFE/Engine/MapRecorder.unity` 进入。在副本中试录并核对动作后再更新正式数据。录制工具会写入动画映射、招式集和关联招式的动画信息。

编辑器按照表结构重写发生数据变化的工作簿。原表用于单工作表数据，请把自定义公式、批注、附加工作表和排版分析放在独立工作簿中，以免重新写表时丢失。已在 Excel 中打开的原表请先保存并关闭，再切回 Unity 编辑。

## 在 Excel 或 WPS 里维护

例如打开 [角色表](Datas/Models/CharacterInfo/CharacterInfo.xlsx)，用 `title` 定位 `Robot Kyle Arena`，修改 `v_lifePoints`，保存并关闭。回合时间在 [RoundRule.xlsx](Datas/RoundRule.xlsx) 的 `timer_seconds` 列中。修改现有数值一般只需编辑第 4 行及之后的数据，保留前 3 行、字段名和关联键。

在工程根目录运行第一条命令发布数据。第二条命令只做一致性检查，产生差异或导出错误时返回非零退出码。

```powershell
.\Config\Export.bat
.\Config\Export.bat -Check
```

看到 `Luban OK` 后回到 Unity，等资源导入完成。关闭自动刷新时用 **Assets → Refresh**。执行 **Tools → Luban → Validate JSON**，确认 Console 中的记录和媒体关联数。外部改表后，已打开的 UFE 编辑器还需重载 XLSX。退出并重新进入 Play Mode 读取新数据，已有独立程序需重新构建。

## 数据位置

[Models](Datas/Models) 内每个目录的同名工作簿是主表。表内通过 `owner` 关联子表，使用 `slot` 识别对象内的具体位置。初次迁移有 126 张模型表、37,294 行模型数据，另有 5 行回合规则。

| 目录 | 主记录 | 常用字段和子表 |
| --- | ---: | --- |
| [GlobalInfo](Datas/Models/GlobalInfo) | 5 | 帧率、游戏速度、输入、场地、对战、连段、格挡、故事、相机、部署和界面选项 |
| [CharacterInfo](Datas/Models/CharacterInfo) | 9 | 生命、能量、移动/跳跃、受击系数、招式集和 AI 引用，见 PhysicsData、GaugeInfo、MoveSetEntry、AIInstructionsSet |
| [MoveSetInfo](Datas/Models/MoveSetInfo) | 10 | 站姿、基础动作、攻击招式列表、动作动画和物理覆盖 |
| [MoveInfo](Datas/Models/MoveInfo) | 205 | 招式与技能、输入、起手/有效/恢复帧、连招、投射物、命中、伤害与资源变化，见 MoveInputs、FrameLink、Hit、Projectile、MeterAdjustment |
| [AIInfo](Datas/Models/AIInfo) | 17 | 模糊 AI 的规则、条件、反应、权重和难度参数 |
| [SimpleAIBehaviour](Datas/Models/SimpleAIBehaviour) | 2 | 简单 AI 输入序列及持续时间 |
| [CustomHitBoxesInfo](Datas/Models/CustomHitBoxesInfo) | 19 | 自定义判定框，含 1,794 行帧定义 |
| [AnimationMapData](Datas/Models/AnimationMapData) | 9 | 523 个动画映射，含 19,719 帧采样 |

- [RoundRule.xlsx](Datas/RoundRule.xlsx) 独立维护总局数、计时开关、秒数和计时速度百分比。每条全局配置对应一行，`config_guid` 等于全局表 `owner`。总局数、秒数和速度使用正整数。全局表的 RoundOptions 子表保留其他对局参数。
- 例如要改一次命中的扣血，在 [MeterAdjustment.xlsx](Datas/Models/MoveInfo/MeterAdjustment.xlsx) 筛选招式的 `owner`，确认 `slot` 是所需命中分支、`v_targetCharacter` 为 `Opponent`、`v_targetMeter` 为 `Life`，再核对 `v_deltaValueType` 和 `v_deltaAdjustment`。注意格挡、招架、护甲和投射物有自己的分支。
- 子表如 `hits[0].meterAdjustmentsOnHit[2]` 用从 0 开始的下标。主表中对应的对象列表字段存数量，嵌套对象用 `1` 标明存在。增删或重排有嵌套数据的列表，建议在可视化窗口操作。子表的 `title` 仅方便检索。
- 配置间引用用 ID。招式集还支持主表 `slot` 中的路径键，供原先按路径选取招式集的角色使用。普通主表的 `slot` 为 `$`。媒体关联用资源 GUID 和本地文件 ID，由 Unity 选择器维护。新增媒体从工程资源中选择，不能把场景临时对象写入表。
- 数字列按列类型填写。定点数用文本小数维持精度，向量分量用英文逗号分隔。动画帧内的骨骼采样保留原始定点整数。简单列表用 `|` 分隔，`~none` 表示空列表，`~null` 表示空引用或列表中的空槽，`~empty` 表示空字符串。特殊文本使用 `~s` 加百分号编码。枚举按现有枚举成员名填写。

## 导出和运行时

- [luban.conf](luban.conf)、[__tables__.xlsx](Datas/__tables__.xlsx) 和 [__models__.xlsx](Datas/__models__.xlsx) 管理表定义。`client` 生成回合规则 C# 和 JSON，`models` 生成其余 JSON。发布前检查主键、回合规则和输出文件。完整的子表路径、类型和引用检查由 Unity 的 Validate JSON 负责。
- 产物在 [Resources/Luban](../Assets/GameConfig/Resources/Luban) 和 [Generated](../Assets/GameConfig/Generated)。提交变动时一起保留原表、生成文件和 Unity 的 .meta。请勿手工改生成结果。若出现意外旧产物，先核实旧表是否已改名或删除。
- [GameTables](../Assets/GameConfig/GameTables.cs) 在场景加载前读 JSON。[ModelStore](../Assets/GameConfig/ModelStore.cs) 先建立全部主记录，再还原嵌套字段和跨表引用。战斗实例按需复制可变数据。数据缺失或关联错误会直接报错，没有旧资源回退。媒体索引 [UfeMedia.prefab](../Assets/GameConfig/Resources/UfeMedia.prefab) 仅关联动画、预制体、音效、纹理等 Unity 对象。
- 扩展数据结构时同步维护 [ModelSchema](../Assets/GameConfig/ModelSchema.cs)、对应 XLSX 表头、注册表及 [link.xml](../Assets/GameConfig/link.xml) 中的反射类型。原始 XLSX 放在 Assets 之外，客户端不依赖 Excel、PowerShell 或 .NET 导表环境。
- 导表使用 Windows x64、Windows PowerShell、curl.exe 和能解压 7z 的 tar.exe。[导出脚本](Export.ps1) 固定 [Luban 5.2.0](https://github.com/focus-creative-games/luban/releases/tag/v5.2.0)，找不到 .NET 10 时获取便携运行时 10.0.16。首次下载校验哈希，工具缓存在 `%LOCALAPPDATA%\UFE-Luban`。Unity JSON 运行库源码和许可在 [ThirdParty/Luban](../Assets/GameConfig/ThirdParty/Luban)。

[迁移验证记录](Verification.md) 说明了数值核对、对战测试和测试边界。

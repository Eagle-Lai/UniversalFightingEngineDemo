# 02 阿闪 · Rework19

打开 index.html。左栏输入招式编号或中文名，选中后可慢放、逐帧播放。每张 Unity Play 图为按帧烘焙的网格，标题下方可见帧号。视频共 7,036 帧，源 60 fps，回看 30 fps，画面采用 Maya 双臂及裤腿回读顶点，其余部件由骨骼矩阵和权重计算。下排为四个关节分别最深屈的时刻，不能当成同一姿势。

## 制作文件

Maya 2025 使用 02_AShan.ma、Rig.ma、Motion.ma，配套同目录四张角色贴图。清单.csv 的 start 是 Motion.ma 的起点，局部第 1 帧为 start。保留 87 骨导出层级，J_elbowCushion_L/R 和 J_kneeCushion_L/R 由对应关节 X 轴旋转驱动 Y、Z 位移，每 15 度一档。Rig.ma 可编辑驱动关键帧，Motion.ma 和 Motion.fbx 已按原动作烘焙辅助骨位移，未重编攻击和受击节奏。Skin.fbx 是对应静态蒙皮。权重最多四个影响，旧的双骨合并脚本不可直接重跑。制作脚本名中部分 18 标识表示沿用第 18 版拓扑和数据格式。当前文件以本目录为准，Before 为第 18 版输入，UnityBefore 为主工程动作预览修改前的备份。

## 工程

主项目 Assets/New_Model/HarborV3/02_AShan/Moves02/AShanMotion.unity 中按 Play 查看。预览组件启用时临时将 QualitySettings.skinWeights 提高至 FourBones，禁用后恢复先前值。此设置在预览期间影响全场景。未改项目质量配置、角色外层的旧版 AShanReview.unity 压测资源或正式 UFE 选人、战斗表。另行接入时需保留四骨计算。

## 核验

- Review197.csv 的边长比统计整条裤腿或手臂，不仅限于关节，1 为各版本静态边长。197 段的手臂、裤腿最大比均下降。局部压缩最小比有 3 段手臂和 40 段裤腿降低，重点看 S20、S21、61 和 B04、32。B04、32 的右膝最大屈曲在第 3 帧，折痕仍在。
- DriverQA.csv 为 4 个辅助骨共 44 个驱动角度采样。Readback197.csv 为 Maya 回读。FBX197.csv 为动作 FBX 重导入。PlayFour.csv 为 Unity 状态检查，Unity197.csv 是静态网格对应后的四肢最大差，最高 0.152 毫米。Play/ 为正确烘焙的 197 张截图。
- Final19.csv、Between.csv 为 197 个指定组合的整帧和 10,901 个帧间样本，未检出翻面和指定相交，帧间最低约低于地面 0.18 毫米。MayaClipsSelf.csv、MayaStressSelf.csv 为四肢主体整帧和 121 帧独立姿势数值自交检查。Try19、Fix19 是未通过的迭代，Play19.csv 是两骨诊断记录。
- 逐段目视采用全身分段抽帧、最大屈曲特写与 Unity 代表帧。未人工逐帧审核所有过渡，未涵盖任意跨招混合、实战、真机和所有三角面组合。

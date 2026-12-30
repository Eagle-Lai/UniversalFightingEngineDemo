# 02_AShan　V20 交付说明

打开 index.html，按编号或中文名搜索动作。视频按 30 fps 展示 60 fps 源动画，时长约 3 分 55 秒。左侧视频用 Maya 逐帧回读的手臂和裤腿以及骨骼矩阵重建的其余部件绘制，右侧是 Unity Play 烘焙网格单帧。下排四张各取该侧最大屈曲帧，可能来自不同时间。Comparison20.png 每组左为 V19，右为 V20。

## Maya 2025

02_AShan.ma 是模型，Rig.ma 是绑定，Motion.ma 是 197 段动作。Skin.fbx 和 Motion.fbx 用于交换。Before 和 UnityBefore 保存修改前资料。final20.py 中的 sculpt18 和 weights18 文件名沿用原有拓扑编号，本目录内容属于 V20。

保留 87 关节骨架与左右肘膝的四条辅助骨驱动，细化肘尖、内外侧骨点、上臂背面到前臂的过渡及裤装下膝前、膝下形态。按所有动作的压缩、拉伸和翻面约束重分配蒙皮。86 星落第 21 帧另调左裤腿 814、842 号点。沿用动作关键帧和判定时间。编辑器对战显示修正了出拳快一帧和待机循环问题。

## 检查依据

- 197 段逐项看全身关键姿势与四处关节深屈图。40 段另看旧版最短边所在帧的同角度对照。图像检查按关键姿势进行，全部 7,036 帧采用数值检查。
- Focus40.html 对照 V19 曾比 V18 更压缩的 40 段。V20 在这 40 段的双腿全段最短边比例都高于 V18。B04 钻肘 F3 和 32 缩足 F4 的旧极值在右髋前，其他多位于裤口上方。Focus40.csv 区分同一网格边的改善和全段极值。
- arm_QA.csv 和 trousers_QA.csv 统计双侧每段极值。V20 相比 V19 在 197 段的最短比均上升、最长比均下降。单边数据见 Review197.csv。边长比表示变形后边长除以绑定边长，不能直接换算为人体真实感。
- Final20.csv、Between.csv、MayaClipsSelf.csv 和 MayaStressSelf.csv 覆盖翻面、指定接触与选定网格自交。10,901 个帧间样本未检出翻面或指定接触。检查不覆盖全部服装配件组合或实战连招混合。
- Readback197.csv、FBX197.csv、DriverQA.csv 分别记录 Maya 重开、FBX 回读和驱动采样。Unity197.csv 与 PlayFour.csv 记录主工程 197 段播放，四肢采样最大距离误差 0.152 毫米。
- 极限屈膝仍有内侧褶皱。86 星落 F21 裤腿最短比 0.384，B18 反闪 F8 最长比 1.750。肘窝较平滑，裤装遮住部分膝部骨点。S20、S21 手臂最短比 0.841，高于 V19 的 0.796，低于 V18 的 0.858。

## Unity 主工程

打开 Assets/New_Model/HarborV3/02_AShan/Moves02/AShanMotion.unity 查看全部动作。原 AShanReview.unity 是另一套预览。对战记录见 Battle.html 和 Training20、Versus20、VersusB 各自的 events.csv。

从 MobileHome 进入 P1 为阿闪的 2D 对战后，可以在播放模式选择 Tools / Harbor / Show AShan in live Ellen match。AShanFightReview.cs 仅在编辑器工作。沿用 Ellen 原有判定和招式，Stand_N1 显示 A01 迟拳，Stand_N2 显示 A02 快点，Fireball_DF2 显示 36 快光。训练局用脚本摆位、出招，CPU 局以脚本控制 P1 出招，缆山由 CPU 控制。第二次 CPU 测试后半段在空闲时直接调用 CastMove。未测试玩家搓招、全部 197 段实战转接或手机构建。退出播放后保留原工程的选人和战斗配置。


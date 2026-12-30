# 阿闪 02 · Anatomy11 中性形体与动作复测

## 先看基础形体

打开 [中性模型](Anatomy11/Neutral.html)，拖动旋转、滚轮缩放，可切换左右、版本及线框。页面数据来自中性网格，无需加载动作。Maya 2025 打开 Anatomy11/Neutral.ma，重新读入验证 skinCluster 和动画曲线均为 0。对应静态导出为 Anatomy11/Neutral.fbx。中性形体的核对顺序为正、侧、背、斜侧，再看局部。

- [肩至指端](Anatomy11/UpperBody.jpg) · [手部](Anatomy11/handCompare.jpg) · [左手](Anatomy11/LeftHand.jpg) · [裤腿膝部](Anatomy11/legCompare.jpg) · [Unity 中性网格](Anatomy11/UnityRest.jpg)
- 本轮在原拓扑上调整左右共 16 个部件。上肢每侧按 36 圈、每圈 24 点分别处理前后与内外轮廓。肩峰下方、三角肌止点、上臂前后肌群、肘后骨点、内外髁、前臂肌腹与腕端分别处理。手套、拇指、其余四指调整体积、长度和指端。膝部修整的是裤料外形，保留束口和侧缝。未制作衣物下的独立膝关节解剖模型。
- 形态依据包括用户给的真人手肘近照、[肘部照片](https://www.aafp.org/afp/2021/0201/p147)、[屈膝侧面](https://www.alexandriaphysio.com.au/hoffas-fat-pad-impingement)和[屈膝近照](https://running.biji.co/index.php?act=info&id=93439&q=news)。风格仍配合原角色比例。
- 模型源脚本位于工程 ArtSource/HarborV3/Animation/02_AShan 的 anatomy11.py、rest11.py、bake11.py，依赖本地角色、绑定和动作数据。原始中性顶点存于 Anatomy11/Original.npy。禁止把旧的 Joint10 或其他试制包与本版混用。

## 动作与 Unity

Maya 包解压后将 02_AShan 设为 Maya 工作目录，包内 MA 贴图引用使用相对文件名。打开 02_AShan.ma 查看模型，Rig.ma 查看绑定，Motion.ma 查看 J_root 下的烘焙曲线。按 6 显示材质。厘米，60 fps。清单.csv 的 start 加片段帧号再减 1 即时间轴帧号。197 条独立动作共 7,036 逻辑帧，双架势各有 96 个招式位置和 70 个基础位置，共 332 个引用。原动作时序保留。

在现有主工程打开 Assets/New_Model/HarborV3/02_AShan/Moves02/AShanMotion.unity。进入 Play，输入 AS00、BS00、36 或 88，点“查编号 / 招名”。支持暂停、换朝向与单帧。36 查看 F8 发射、F10 回冲，88 查看 F10 转肘、F40 提膝、F68 至 F75 反掌和回架。外层 AShanReview.unity 对应 121 帧压力片段。主工程已更新，无需再次覆盖。Unity 包只含阿闪资产与说明，迁移时保持目录和 .meta，先核对同名文件和 GUID。正式二维 Ellen、选人、存档和战斗表保持原状。

## 检查与限制

[双向定格](UnityReview.html) · [12 段半速对照](UnityReview.mp4) · [屈肘及膝部](Anatomy11/Flex.jpg) · [架势](Anatomy11/Guards.jpg)。视频用 Unity Play 采样的蒙皮重绘，左侧 Joint10，右侧 Anatomy11，共 565 帧。主目录其他未列出的历史试制报告和旧视频不代表本次结果。

- 两份合并网格各有 40,571 个 Unity 顶点、66,382 个三角面、70 个蒙皮用骨骼，骨架共 83 个关节，每点至多 2 个影响。对照 Maya 的中性网格最大距离约 0.000017 厘米。
- JointQA.csv 记录左右朝向全部逻辑帧的抽样检查。逐帧骨点最大差约 0.0813 毫米。每招取首个事件帧，无事件取 F1，表面双向最近点最大差约 0.233 毫米。JointPlay/seams.csv 记录 14 个循环与双向切换。UnityStress.csv 另测 121 帧，表面最大差约 0.278 毫米。
- UnityFull.csv 为单朝向逐帧 BakeMesh。按参考法线和指定的 197 对部件检测，未检出翻面、越界或指定部件相交。检查不涵盖全部自碰撞、共面重叠、双人相交或每个帧间时刻。屈肘特写内侧仍可见细线。肘中段边长约为静态的 0.763 至 1.302 倍，膝中段 0.573 至 1.465 倍。整个手臂有 0.483 至 1.538 倍的局部变形。裤胯和附加压力动作的前臂仍有极值，不能视为已完全消除拉伸。
- GroundReview.csv 列出 Unity 10,709 个帧间点。67 段共 153 个点低于地面超过 1 毫米，最深为 AS06 第 1.5 帧的 13.464 毫米。Subframes.csv 为离线局部曲线插值，和 Unity 插值不同。低位足部标记相邻帧最大移动约 1.07 厘米，需结合支撑时段判断。
- 以上为 Windows Unity Editor 隔离场景的动作检查。未在正式 UFE 比赛中验证命中、防御、落空及投受判定，未做手机性能验收。

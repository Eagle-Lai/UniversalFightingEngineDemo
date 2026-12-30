# 缆山　盘索 · 绷索

204 cm　·　85 根变形骨　·　61 个蒙皮网格　·　36,661 顶点

## 查看

Unity 2022.3.62f2c1 打开 Assets/New_Model/HarborV3/HarborV3_Review.unity 后按 Play。单人使用角色同名预制体。无后缀 FBX 是静态蒙皮，_Motion.fbx 带循环测试。预览使用双面着色和底色图，ORM 保留为线性辅助贴图。没有接入 UFE 招式、角色选择或构建列表。

在 Maya 2025 中打开 Rig.ma 制作动作，用 Motion.ma 播放 1–121 帧，30 fps。厘米、Y 向上、朝 +Z、自身左 +X。BaseColor 与场景同目录，按 6 显示贴图。移动文件时保留整个目录。若已有 Maya 工程覆盖了纹理搜索路径，使用文件路径编辑器指向本目录。

## 操作

CTL_root 控制整体，CTL_COG 控制重心。根、骨盆与四肢控制层按中性姿态对齐世界轴。左右以 _L、_R 区分。CTL_IK_Arm 和 CTL_IK_Leg 的 IK 属性从 0 切到 1，分别对应 FK 和 IK。CTL_PV 控制肘膝朝向。切换前先对齐姿势，未提供任意帧无跳变匹配器。足控 Heel 和 Roll 调节脚跟与前掌。CTL_toe 可单独弯趾。每根手指 3 段。CTL_grip 作为掌部挂点。眼、颌是简单关节控制。ANIMATION 保留在 Maya，交换骨架从 J_root 开始。

用 CTL_anchor 移动地锚，CTL_fairlead 调节绳路。曲线弧长带动绞盘，CTL_winch 可额外旋转。宽吻、左右象牙和胡须分别用 snout、tusk、whisker 调整。腕缆随前臂扭转。81 帧张臂，91 帧抱接，101 帧锚底触地，111 帧回挂。

1 和 121 为复位，11 和 21 对应两架势，31 抬臂，41 屈肘腕扭，51 深蹲，61 踢腿，71 躯干扭转，81 至 111 做装备与收势测试。动作是绑定压力测试，不是招式成片。

## 修正和测量

调整踢腿极向量，左护膝最大单帧位移由 40.57 降至 8.53 cm。修正锚角度复位和 30 fps 取样。加入肘髋辅助骨后，左臂最小边长比由 0.0322 升到 0.4715。新增 130 顶点的可伸缩绳段，101 帧锚底高度为 0 cm。绳长驱动卷筒，不做绳索动力学。

Maya 场景和 FBX 分别在新的验证进程里从搬移目录读入。逐顶点检查权重和每帧世界坐标。烘焙 FBX 峰值位置误差 0.0000612 cm。Unity Play 模式逐帧核对模型整体包围盒，最大分量差 0.000328 cm。右支撑靴全程最大位移 0.000449 cm。[查看 Play 复验记录](../06_LanShan/PlayQA/index.html#n0)。未做真机或 UFE 实战验收。

contacts.json 对列出的部件每隔 5 帧检查三角面穿越对数，第一列为中性帧。重叠装配包括肩袖、裤腿与裤座。计数不代表穿入深度，也不覆盖所有面之间的自碰撞。deformation.json 的 edges 按部件列出边长比的最小值、0.5 和 99.5 百分位、最大值，忽略短于 0.08 cm 的边。绳段、伞布及卷面伸展时比值会较大。seams 和 surfaceSamples 记录抽点最近距离的初值、最小、最大、最小值所在帧，远离的包围盒以 11 标示。Before.jpg 是其中一轮修正前的姿势图，fixes.json 汇集各问题对应轮次的数值，peakStepCm 对应左护膝。

## 复用

Maya 脚本编辑器的 Python 页使用下列代码加载工具。仅在同名、同拓扑、同顶点顺序的工作副本上恢复权重。恢复操作会覆盖现有蒙皮。reset 跳过已经有输入连接的通道。

~~~python
import runpy, os, maya.cmds as cmds
folder = os.path.dirname(cmds.file(q=True, sn=True))
tools = runpy.run_path(os.path.join(folder, 'tools_harbor.py'))
tools['reset']()
# tools['restore_weights'](folder)
~~~

从项目根目录运行 mayapy 2025，指定独立的 MAYA_APP_DIR。依赖 numpy 1.26、Pillow 和 moderngl。以新目录作为输出路径，先运行 harbor.py 6 <输出目录>，再用独立进程依次运行 verify.py、audit.py、preview.py、contacts.py 和 gate.py，参数均为 6 <输出目录>。gate.py 只传这两个参数即可复查。每个角色使用自身目录保存的脚本版本。脚本读取 Characters 目录的原始 .ma，FBX 由 fbxmaya 导出。A、B、Detail 和 Motion.webp 使用 Maya 求值后的顶点与 UV 独立绘制。

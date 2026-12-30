# 晴日山巅演武场源文件

## 入口

[SunCourt.ma](SunCourt.ma) 是 Maya 2025 的可编辑场景。打开后在大纲视图选择 SunCourt，按 F 聚焦，按 6 查看纹理。Maya 使用厘米、Y 轴向上。文件节点指向工程内的 [Textures](../../Assets/SunCourt/Textures)。工程移动到其他盘符后，用 Maya 的 File Path Editor 将五个节点重新指向该目录。

- Court 组下的 Taiji 是地面，Balustrade 是白石围栏和向下延伸的台基。
- Scenery 组下的 CloudSea 是闭合的远景。Blossom 和 Pines 是两段相接的近景弧面。材质使用文件节点的 outColor，近景另接 outTransparency。
- [SunCourt.fbx](../../Assets/SunCourt/SunCourt.fbx) 来自 Maya MCP 选择导出。Unity 使用 [SunCourt.prefab](../../Assets/SunCourt/SunCourt.prefab) 引用其中五个 Mesh，材质独立存放。查看游戏里最终效果请用预制体，单独拖入 FBX 不会自动绑定游戏材质、投影脚本或落花。
- [场地入口](../../Assets/UFE/Demos/Shared_Assets/Stages/TrainingRoom3D/TrainingRoom.prefab) 的根仍叫 TrainingRoom。保留原始 GUID、根 ID、两盏灯和现有配置。SunCourt 子节点的本地位置为 (0,1,0)，缩放为 (0.0125,0.1,0.0125)，抵消入口的高度和缩放。三维世界坐标中的石台平面为 Y=0。

## 修改模型

日常调整可以直接编辑 Maya 文件。若要从参数重新生成几何，请用 Python 3 运行下列命令，参数选择一个新的空目录。脚本只用标准库。它离线生成带 UV 的 OBJ，不会连接 Maya 或改动游戏。

```powershell
python .\ArtSource\SunCourt\MakeCourt.py .\CourtExchange
```

在 Maya MCP 中依次检查当前会话和未保存状态，在空场景导入上述五份 OBJ。为每个对象建立 M_ 加对象名的 Lambert 材质，绑定同名 PNG。按上述分组整理层级，检查包围盒、UV 及面数，保存 Maya ASCII。导出时只选 SunCourt，二进制 FBX，Y 轴向上，三角化，保留平滑组，不导出动画、灯、相机、约束、实例或内嵌媒体。交换脚本已补偿 Unity 的 X 轴转换，避免重复翻转。模型的根节点和分组枢轴可能被 FBX 展开为成对抵消的位移。游戏预制体内这五块网格都使用同一坐标原点。

保持 FBX 子网格名称与原有文件的 .meta。若重新拓扑导致子资源 ID 变化，在 SunCourt.prefab 检查五个 MeshFilter 的引用。保留 Taiji 上的 SunCourtContact 和 Petals 子对象。场景 FBX 不需要可读、动画、灯光或碰撞导入选项。

## 重烘背景与地面

[SunCourtBake](SunCourtBake) 保存程序化原稿和离线着色器。用于静态出图的高细节几何不会进入游戏。CourtHalls 控制建筑与鼓，CourtGarden 控制桃花和松石，CourtRidge 控制山体、瀑布与塔，CourtSurround 布置正面，BakeCourt 补齐背面并分层取样。四张主贴图可在 Windows 上用 Unity 2022.3.62f2c1、内置渲染管线、线性颜色空间与 D3D11 重烘。

1. 准备一个没有其他编辑器占用的隔离工程。将本目录下整个 SunCourtBake 文件夹复制到该副本的 Assets/Editor/ 下，确保路径是 Assets/Editor/SunCourtBake。仅在副本里放置烘焙源码。
2. 在 PowerShell 指定该副本路径运行以下命令。输出目录为副本根目录下的 SunCourtLayers。若目录已经存在，工具将停止以保护上一次结果。脚本需要 GPU 渲染，完成后会自己退出。
3. 核对日志中的 BAKE_OK 和完整的四张 PNG。围栏另用 MakePalette.ps1 生成 256×32 的材质色带。对照下面的源图和几何关系检查，再替换正式工程同名贴图并保留各自的 .meta。

```powershell
$copy = 'D:\CourtBakeWorkspace'
$unity = 'C:\Program Files\Unity\Hub\Editor\2022.3.62f2c1\Editor\Unity.exe'
$process = Start-Process -FilePath $unity -ArgumentList @(
    '-batchmode', '-projectPath', $copy, '-buildTarget', 'Win64',
    '-force-d3d11', '-executeMethod', 'SunCourtBaker.BakeCourt',
    '-logFile', "$copy\Bake.log"
) -WindowStyle Hidden -Wait -PassThru
if ($process.ExitCode -ne 0) { throw '请检查 Bake.log' }
.\ArtSource\SunCourt\MakePalette.ps1 -OutputFile "$copy\SunCourtLayers\Balustrade.png"
```

| 图名 | 几何与 UV | 用途 |
| --- | --- | --- |
| Taiji | 直径 82.48，取样范围为 84×84 | 太极、莲瓣、金线、石板、落英与边缘叶影 |
| Balustrade | 40 跨，中心半径约 40.63，台基下伸至 -16 | 八格玉石与金属色带 |
| CloudSea | 半径 119，从 -168.75° 环绕 360°，U 方向重复 | 云海、青峰、鸟、塔、瀑布与上下封口 |
| Blossom | 半径 54，从 -56.25° 到 123.75° | 开场和右侧高精度透明近景 |
| Pines | 半径 54，从 123.75° 到 303.75° | 背面与左侧透明近景 |

更改近景弧面时同步检查投影范围。远景取样的垂直斜率为 -0.295 到 0.52，近景为 -0.18 到 0.526，眼高 4。瀑布和飞鸟已经烘入远景。运行时只使用一组 126 枚随顶点着色器摆动的花瓣，每枚两片三角形。地面用原光源接收投影，并通过每名角色的位置补上柔和接触阴影。

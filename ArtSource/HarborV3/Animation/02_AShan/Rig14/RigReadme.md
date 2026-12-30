# 阿闪 · 第 14 版绑定

[动作和检查说明](../../Animation/02_AShan/Rig14/JointNotes.md)　[逐招回放](../../Animation/02_AShan/Rig14/UnityReview.html)

打开 Rig.ma 编辑绑定。Skin.fbx 是第 14 版静态蒙皮。此目录 Motion.ma 与 Baked.fbx 是 121 帧压力测试，对应 AShanReview 场景。完整的 197 段动画位于 [Animation/02_AShan/Motion.ma](../../Animation/02_AShan/Motion.ma)，供 Moves02 使用。旧版 deformation、folds、collision 和旧截图保持历史记录，当前结果看 [AllChecks.json](../../Animation/02_AShan/Rig14/AllChecks.json)。

本轮绑定从 Characters/02_AShan/02_AShan.ma 重建。生成程序位于 Animation/02_AShan/Rig14，旧 src/build.py 仅提供控制器等公共定义。当前骨骼与蒙皮应以 skeleton.json、weights.json 和 Rig.ma 为准。

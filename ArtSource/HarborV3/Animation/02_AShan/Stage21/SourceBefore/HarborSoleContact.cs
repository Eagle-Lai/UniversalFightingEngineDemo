using System;
using UnityEngine;

// Sole and fist correctives affect only the visible mesh. UFE owns all body transforms.
[DisallowMultipleComponent, RequireComponent(typeof(SkinnedMeshRenderer))]
[DefaultExecutionOrder(9000)]
public sealed class HarborSoleContact : MonoBehaviour
{
    [Serializable]
    public struct Sole
    {
        public int bone;
        public float travel;
        public Vector3[] points;
    }

    [SerializeField] Sole[] soles;
    SkinnedMeshRenderer skin;
    UFE3D.ControlsScript fighter;
    Transform[] joints;
    Matrix4x4[] bind;
    string punch;
    int release;

    void Awake()
    {
        skin = GetComponent<SkinnedMeshRenderer>();
        var mesh = skin.sharedMesh;
        if (!mesh || soles == null || soles.Length != 2 || mesh.blendShapeCount < 4 ||
            mesh.GetBlendShapeName(0) != "SoleLUp")
        {
            enabled = false;
            return;
        }
        joints = skin.bones;
        bind = mesh.bindposes;
        if (mesh.blendShapeCount >= 6)
        {
            switch (mesh.GetBlendShapeName(4))
            {
                case "RightPunch": punch = "PunchStandingHeavy"; release = 21; break;
                case "LeftRekka": punch = "S_Stand_DF1DF1DF1"; release = 29; break;
            }
        }
    }

    void LateUpdate()
    {
        if (!fighter) fighter = GetComponentInParent<UFE3D.ControlsScript>();
        bool grounded = fighter && fighter.Physics != null && fighter.Physics.IsGrounded();
        for (int k = 0; k < 2; k++)
        {
            float weight = grounded ? Contact(soles[k], fighter.worldTransform.position.ToVector().y) : 0f;
            skin.SetBlendShapeWeight(2 * k, Mathf.Max(0, weight));
            skin.SetBlendShapeWeight(2 * k + 1, Mathf.Max(0, -weight));
        }
        if (punch == null) return;
        var move = fighter ? fighter.currentMove : null;
        float grip = 0;
        if (move?.name != null && move.name.StartsWith(punch, StringComparison.Ordinal))
        {
            float frame = move.currentFrame;
            grip = Mathf.SmoothStep(0, 100, Mathf.InverseLerp(8, 15, frame)) *
                Mathf.SmoothStep(1, 0, Mathf.InverseLerp(release, release + 7, frame));
        }
        // Match the side that MoveSetScript passes to the Mecanim player.
        bool mirrored = grip > 0 && fighter.mirror > 0 && UFE.config.characterRotationOptions.autoMirror;
        skin.SetBlendShapeWeight(4, mirrored ? 0 : grip);
        skin.SetBlendShapeWeight(5, mirrored ? grip : 0);
    }

    float Contact(Sole sole, float floor)
    {
        int b = sole.bone;
        if ((uint)b >= joints.Length || !joints[b] || sole.points == null) return 0;
        Matrix4x4 m = joints[b].localToWorldMatrix * bind[b];
        float step = m.m11 * sole.travel;
        if (step <= 0.001f) return 0;
        float low = float.PositiveInfinity;
        foreach (var p in sole.points)
            low = Mathf.Min(low, m.m10 * p.x + m.m11 * p.y + m.m12 * p.z + m.m13);
        // Fade out on lifted feet. At full weight the sole moves at most 2.6% of character height.
        float displacement = (floor - low) / step;
        float influence = Mathf.SmoothStep(1, 0, Mathf.InverseLerp(0.46f, 0.98f, -displacement));
        return Mathf.Clamp(displacement, -1, 1) * (influence * 100);
    }
}

using UFE3D;
using UnityEngine;

// The floor keeps contact shading when a fighter leaves the directional shadow range.
[DisallowMultipleComponent, RequireComponent(typeof(MeshRenderer))]
public sealed class SunCourtContact : MonoBehaviour
{
    static readonly int First = Shader.PropertyToID("_ContactA");
    static readonly int Second = Shader.PropertyToID("_ContactB");
    MaterialPropertyBlock block;
    MeshRenderer floor;
    Transform first, second;

    void Awake()
    {
        floor = GetComponent<MeshRenderer>();
        block = new MaterialPropertyBlock();
    }

    void OnEnable() => UFE.OnGameBegin += TrackFighters;
    void OnDisable()
    {
        UFE.OnGameBegin -= TrackFighters;
        first = second = null;
        if (floor) floor.SetPropertyBlock(null);
    }

    void TrackFighters(ControlsScript a, ControlsScript b, StageOptions stage)
    {
        first = a ? a.transform : null;
        second = b ? b.transform : null;
    }

    static Vector4 Contact(Transform body)
    {
        if (!body || !body.gameObject.activeInHierarchy) return Vector4.zero;
        Vector3 p = body.position;
        return new Vector4(p.x, p.z, Mathf.Clamp01(1f - p.y * .28f), 0f);
    }

    void LateUpdate()
    {
        block.SetVector(First, Contact(first));
        block.SetVector(Second, Contact(second));
        floor.SetPropertyBlock(block);
    }
}

using UnityEngine;

namespace GameConfig
{
    // Only imported media and prefab components are linked here, never gameplay records.
    public sealed class MediaIndex : MonoBehaviour
    {
        public string[] keys;
        public Object[] objects;
    }
}

using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents an alternate costume for a character in the game.
    /// </summary>
    [System.Serializable]
    public class AltCostume
    {
        /// <summary>
        /// The name of the alternate costume.
        /// </summary>
        public string name;

        /// <summary>
        /// The type of storage for the character prefab.
        /// </summary>
        public PrefabStorageType characterPrefabStorage = PrefabStorageType.PrefabReference;

        /// <summary>
        /// The GameObject representing the character's prefab.
        /// </summary>
        public GameObject prefab;

        /// <summary>
        /// The resource path for the prefab.
        /// </summary>
        public string prefabResourcePath;

        /// <summary>
        /// Indicates whether the color mask is enabled for the costume.
        /// </summary>
        public bool enableColorMask;

        /// <summary>
        /// The color mask applied to the costume.
        /// </summary>
        public Color colorMask;
    }
}
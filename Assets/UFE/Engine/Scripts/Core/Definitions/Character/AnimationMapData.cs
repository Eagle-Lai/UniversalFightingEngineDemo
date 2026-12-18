using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents a collection of animation map data for characters.
    /// </summary>
    public class AnimationMapData : GameConfig.ConfigRecord
    {
        /// <summary>
        /// An array of animation maps associated with this character.
        /// </summary>
        public AnimationMaps[] animationMaps = new AnimationMaps[0];
    }

    /// <summary>
    /// Represents a single animation map with an identifier and its associated animations.
    /// </summary>
    [System.Serializable]
    public class AnimationMaps
    {
        /// <summary>
        /// The unique identifier for this animation map.
        /// </summary>
        public string id;

        /// <summary>
        /// An array of animation maps that belong to this identifier.
        /// </summary>
        public AnimationMap[] animationMaps = new AnimationMap[0];
    }
}
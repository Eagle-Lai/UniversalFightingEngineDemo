using FPLibrary;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents serialized animation data for a character.
    /// </summary>
    [System.Serializable]
    public class SerializedAnimationData
    {
        /// <summary>
        /// Unique identifier for the animation.
        /// </summary>
        public string id;

        /// <summary>
        /// The animation clip associated with this data.
        /// </summary>
        public AnimationClip clip;

        /// <summary>
        /// Custom hit box definitions for the animation.
        /// </summary>
        public CustomHitBoxesInfo customHitBoxDefinition;

        /// <summary>
        /// Length of the animation in fixed-point format.
        /// </summary>
        public Fix64 length;

        /// <summary>
        /// Indicates whether to bake the speed of the animation.
        /// </summary>
        public bool bakeSpeed = false;

        /// <summary>
        /// Type of hit box definition used for the animation.
        /// </summary>
        public HitBoxDefinitionType hitBoxDefinitionType;
    }
}
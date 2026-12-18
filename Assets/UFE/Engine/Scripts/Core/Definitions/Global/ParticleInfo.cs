using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents information about a particle effect in the game.
    /// </summary>
    [System.Serializable]
    public class ParticleInfo : ICloneable
    {
        /// <summary>
        /// Indicates whether the particle effect is toggled in the editor.
        /// </summary>
        public bool editorToggle;

        /// <summary>
        /// The prefab associated with the particle effect.
        /// </summary>
        public GameObject prefab;

        /// <summary>
        /// The duration of the particle effect in seconds.
        /// </summary>
        public float duration = 1;

        /// <summary>
        /// Indicates whether the particle should stick to the target.
        /// </summary>
        public bool stick = false;

        /// <summary>
        /// Indicates whether the particle should be destroyed when moving over a target.
        /// </summary>
        public bool destroyOnMoveOver = false;

        /// <summary>
        /// Indicates whether the particle should follow the rotation of the target.
        /// </summary>
        public bool followRotation = false;

        /// <summary>
        /// Indicates whether to lock the local position of the particle.
        /// </summary>
        public bool lockLocalPosition = false;

        /// <summary>
        /// Indicates whether to mirror the particle effect on the second player side.
        /// </summary>
        public bool mirrorOn2PSide = false;

        /// <summary>
        /// Indicates whether to override the rotation of the particle.
        /// </summary>
        public bool overrideRotation = true;

        /// <summary>
        /// The initial rotation of the particle effect.
        /// </summary>
        public Vector3 initialRotation;

        /// <summary>
        /// The offset position of the particle effect.
        /// </summary>
        public Vector3 positionOffSet;

        /// <summary>
        /// The body part associated with the particle effect.
        /// </summary>
        public BodyPart bodyPart;

        /// <summary>
        /// The index of the hit box definition for the particle effect.
        /// </summary>
        public int hitBoxDefinitionIndex;

        /// <summary>
        /// Creates a clone of the current ParticleInfo instance.
        /// </summary>
        /// <returns>A new instance of ParticleInfo that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
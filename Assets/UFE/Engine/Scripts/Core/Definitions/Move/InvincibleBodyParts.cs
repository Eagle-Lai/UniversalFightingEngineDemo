using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the invincible body parts of a character.
    /// </summary>
    [System.Serializable]
    public class InvincibleBodyParts : ICloneable
    {
        /// <summary>
        /// An array of body parts that are invincible.
        /// </summary>
        public BodyPart[] bodyParts = new BodyPart[0];

        /// <summary>
        /// Indicates whether the character is completely invincible.
        /// </summary>
        public bool completelyInvincible = true;

        /// <summary>
        /// Indicates whether to ignore body colliders.
        /// </summary>
        public bool ignoreBodyColliders = false;

        /// <summary>
        /// The frame at which invincibility begins.
        /// </summary>
        public int activeFramesBegin;

        /// <summary>
        /// The frame at which invincibility ends.
        /// </summary>
        public int activeFramesEnds;

        /// <summary>
        /// An array of hit boxes associated with the invincible body parts.
        /// </summary>
        [HideInInspector] public HitBox[] hitBoxes;

        /// <summary>
        /// Clones the current instance of the InvincibleBodyParts class.
        /// </summary>
        /// <returns>A new instance of InvincibleBodyParts that is a clone of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents the head look configuration for a character.
    /// </summary>
    [System.Serializable]
    public class HeadLook : ICloneable
    {
        /// <summary>
        /// Indicates whether head look is enabled.
        /// </summary>
        public bool enabled = false;

        /// <summary>
        /// Array of bending segments that define the head look behavior.
        /// </summary>
        public BendingSegment[] segments = new BendingSegment[0];

        /// <summary>
        /// Array of joints that are not affected by head look.
        /// </summary>
        public NonAffectedJoints[] nonAffectedJoints = new NonAffectedJoints[0];

        /// <summary>
        /// The target body part for head look, default is head.
        /// </summary>
        public BodyPart target = BodyPart.head;

        /// <summary>
        /// The effect strength of the head look.
        /// </summary>
        public float effect = 1;

        /// <summary>
        /// Indicates whether to override the animation with head look.
        /// </summary>
        public bool overrideAnimation = true;

        /// <summary>
        /// Indicates whether head look should be disabled on hit.
        /// </summary>
        public bool disableOnHit = true;

        /// <summary>
        /// Clones the current instance of HeadLook.
        /// </summary>
        /// <returns>A new instance of HeadLook that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
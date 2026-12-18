using System;

namespace UFE3D
{
    [System.Serializable]
    public class BodyPartVisibilityChange : ICloneable
    {
        /// <summary>
        /// Represents a change in visibility for a specific body part during a casting frame.
        /// </summary>
        public int castingFrame;
        /// <summary>
        /// The body part that is affected by the visibility change.
        /// </summary>
        public BodyPart bodyPart;
        /// <summary>
        /// Indicates whether the body part is visible or not.
        /// </summary>
        public bool visible;
        /// <summary>
        /// Indicates whether the visibility change applies to the left side.
        /// </summary>
        public bool left;
        /// <summary>
        /// Indicates whether the visibility change applies to the right side.
        /// </summary>
        public bool right;

        public bool casted { get; set; }

        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
using FPLibrary;
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents a keyframe for animation speed in a fighting game.
    /// </summary>
    [Serializable]
    public class AnimSpeedKeyFrame : ICloneable
    {
        /// <summary>
        /// The frame at which the animation starts casting.
        /// </summary>
        public int castingFrame = 0;

        /// <summary>
        /// The speed of the animation at this keyframe.
        /// </summary>
        public Fix64 _speed = 1;

        /// <summary>
        /// Creates a clone of the current AnimSpeedKeyFrame instance.
        /// </summary>
        /// <returns>A new instance of AnimSpeedKeyFrame that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
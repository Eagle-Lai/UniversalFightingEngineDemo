using FPLibrary;
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents a slow motion effect that can be applied in the game.
    /// </summary>
    [System.Serializable]
    public class SlowMoEffect : ICloneable
    {
        /// <summary>
        /// The frame at which the slow motion effect starts casting.
        /// </summary>
        public int castingFrame;

        /// <summary>
        /// The duration of the slow motion effect.
        /// </summary>
        public Fix64 _duration;

        /// <summary>
        /// The percentage of slow motion applied.
        /// </summary>
        public Fix64 _percentage;

        #region trackable definitions

        /// <summary>
        /// Indicates whether the slow motion effect has been cast.
        /// </summary>
        public bool casted { get; set; }

        #endregion

        /// <summary>
        /// Creates a clone of the current SlowMoEffect instance.
        /// </summary>
        /// <returns>A new instance of SlowMoEffect that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
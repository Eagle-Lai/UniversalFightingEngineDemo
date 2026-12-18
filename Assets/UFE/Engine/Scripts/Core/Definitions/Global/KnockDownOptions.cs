using System;

namespace UFE3D
{
    /// <summary>
    /// Represents the options for different types of knockdowns in the game.
    /// </summary>
    [Serializable]
    public class KnockDownOptions : ICloneable
    {
        /// <summary>
        /// Options for air knockdowns.
        /// </summary>
        public SubKnockdownOptions air;

        /// <summary>
        /// Options for high knockdowns.
        /// </summary>
        public SubKnockdownOptions high;

        /// <summary>
        /// Options for high-low knockdowns.
        /// </summary>
        public SubKnockdownOptions highLow;

        /// <summary>
        /// Options for sweep knockdowns.
        /// </summary>
        public SubKnockdownOptions sweep;

        /// <summary>
        /// Options for crumple knockdowns.
        /// </summary>
        public SubKnockdownOptions crumple;

        /// <summary>
        /// Options for wall bounce knockdowns.
        /// </summary>
        public SubKnockdownOptions wallbounce;

        /// <summary>
        /// Creates a clone of the current KnockDownOptions instance.
        /// </summary>
        /// <returns>A new instance of KnockDownOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
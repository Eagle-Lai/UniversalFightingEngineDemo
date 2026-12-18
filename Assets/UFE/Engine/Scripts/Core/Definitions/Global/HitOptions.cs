using System;

namespace UFE3D
{
    /// <summary>
    /// Represents the options for hit interactions in the game.
    /// </summary>
    [System.Serializable]
    public class HitOptions : ICloneable
    {
        /// <summary>
        /// Indicates whether to reset the animation upon a hit.
        /// </summary>
        public bool resetAnimationOnHit = true;

        /// <summary>
        /// Options for weak hits.
        /// </summary>
        public HitTypeOptions weakHit;

        /// <summary>
        /// Options for medium hits.
        /// </summary>
        public HitTypeOptions mediumHit;

        /// <summary>
        /// Options for heavy hits.
        /// </summary>
        public HitTypeOptions heavyHit;

        /// <summary>
        /// Options for crumple hits.
        /// </summary>
        public HitTypeOptions crumpleHit;

        /// <summary>
        /// Options for custom hit type 1.
        /// </summary>
        public HitTypeOptions customHit1;

        /// <summary>
        /// Options for custom hit type 2.
        /// </summary>
        public HitTypeOptions customHit2;

        /// <summary>
        /// Options for custom hit type 3.
        /// </summary>
        public HitTypeOptions customHit3;

        /// <summary>
        /// Options for custom hit type 4.
        /// </summary>
        public HitTypeOptions customHit4;

        /// <summary>
        /// Options for custom hit type 5.
        /// </summary>
        public HitTypeOptions customHit5;

        /// <summary>
        /// Options for custom hit type 6.
        /// </summary>
        public HitTypeOptions customHit6;

        /// <summary>
        /// Creates a clone of the current HitOptions instance.
        /// </summary>
        /// <returns>A new instance of HitOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents the options for armor in the game, including hit effects and absorption values.
    /// </summary>
    [System.Serializable]
    public class ArmorOptions : ICloneable
    {
        /// <summary>
        /// The frame at which the armor becomes active.
        /// </summary>
        public int activeFramesBegin;

        /// <summary>
        /// The frame at which the armor stops being active.
        /// </summary>
        public int activeFramesEnds;

        /// <summary>
        /// Indicates whether to override the default hit effects.
        /// </summary>
        public bool overrideHitEffects;

        /// <summary>
        /// Indicates whether the armor blocks hits.
        /// </summary>
        public bool blockHits;

        /// <summary>
        /// The type of hit effects applied when the armor is hit.
        /// </summary>
        public HitTypeOptions hitEffects;

        /// <summary>
        /// The amount of hit absorption provided by the armor.
        /// </summary>
        public int hitAbsorption;

        /// <summary>
        /// The amount of damage absorption provided by the armor.
        /// </summary>
        public int damageAbsorption;

        /// <summary>
        /// An array of body parts that are not affected by the armor.
        /// </summary>
        public BodyPart[] nonAffectedBodyParts = new BodyPart[0];

        #region trackable definitions
        /// <summary>
        /// The number of hits taken by the armor.
        /// </summary>
        public int hitsTaken { get; set; }
        #endregion

        /// <summary>
        /// Creates a clone of the current ArmorOptions instance.
        /// </summary>
        /// <returns>A new instance of ArmorOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
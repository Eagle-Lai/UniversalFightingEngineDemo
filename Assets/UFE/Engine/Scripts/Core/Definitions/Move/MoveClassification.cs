using System;

namespace UFE3D
{
    /// <summary>
    /// Represents the classification of a move for the AI (Fuzzy), including its attack type, hit type,
    /// startup and recovery speeds, hit confirm type, preferable distance, and gauge usage.
    /// </summary>
    [System.Serializable]
    public class MoveClassification : ICloneable
    {
        /// <summary>
        /// The type of attack associated with the move.
        /// </summary>
        public AttackType attackType;

        /// <summary>
        /// The type of hit associated with the move.
        /// </summary>
        public HitType hitType;

        /// <summary>
        /// The speed at which the move starts up.
        /// </summary>
        public FrameSpeed startupSpeed;

        /// <summary>
        /// The speed at which the move recovers after execution.
        /// </summary>
        public FrameSpeed recoverySpeed;

        /// <summary>
        /// The type of hit confirmation for the move.
        /// </summary>
        public HitConfirmType hitConfirmType;

        /// <summary>
        /// The preferable distance for executing the move.
        /// </summary>
        public CharacterDistance preferableDistance;

        /// <summary>
        /// The gauge usage associated with the move.
        /// </summary>
        public GaugeUsage gaugeUsage;

        /// <summary>
        /// Indicates if any attack type is acceptable for this move classification.
        /// </summary>
        public bool anyAttackType = true;

        /// <summary>
        /// Indicates if any hit type is acceptable for this move classification.
        /// </summary>
        public bool anyHitType = true;

        /// <summary>
        /// Indicates if any hit confirm type is acceptable for this move classification.
        /// </summary>
        public bool anyHitConfirmType = true;

        /// <summary>
        /// Creates a clone of the current MoveClassification instance.
        /// </summary>
        /// <returns>A new instance of MoveClassification that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
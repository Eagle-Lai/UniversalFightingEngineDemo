using FPLibrary;
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents the options for sub-knockdown mechanics in the game.
    /// </summary>
    [System.Serializable]
    public class SubKnockdownOptions : ICloneable
    {
        /// <summary>
        /// The time duration for which a character is knocked out.
        /// </summary>
        public Fix64 _knockedOutTime = 2;

        /// <summary>
        /// The time duration for which a character takes to stand up.
        /// </summary>
        public Fix64 _standUpTime = .6;

        /// <summary>
        /// The frame on which hit boxes should be hidden.
        /// </summary>
        public int hideHitBoxesOnFrame = 10;

        /// <summary>
        /// Indicates whether hit boxes should be hidden.
        /// </summary>
        public bool hideHitBoxes;

        /// <summary>
        /// The predefined push force applied during the knockdown.
        /// </summary>
        public FPVector _predefinedPushForce;

        /// <summary>
        /// Indicates whether a quick stand is allowed.
        /// </summary>
        public bool allowQuickStand;

        /// <summary>
        /// Indicates whether a delayed stand is allowed.
        /// </summary>
        public bool allowDelayedStand;

        /// <summary>
        /// The modifier applied for quick stand.
        /// </summary>
        public KnockDownModifier QuickStand;

        /// <summary>
        /// The modifier applied for delayed stand.
        /// </summary>
        public KnockDownModifier DelayedStand;

        /// <summary>
        /// A toggle for editor-specific features.
        /// </summary>
        public bool editorToggle;

        /// <summary>
        /// Creates a clone of the current SubKnockdownOptions instance.
        /// </summary>
        /// <returns>A new instance of SubKnockdownOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the options for blocking in the game, including various settings
    /// related to block types, parrying, and hit effects.
    /// </summary>
    [Serializable]
    public class BlockOptions : ICloneable
    {
        /// <summary>
        /// The type of block.
        /// </summary>
        public BlockType blockType;

        /// <summary>
        /// Indicates whether air blocking is allowed.
        /// </summary>
        public bool allowAirBlock;

        /// <summary>
        /// Indicates whether to ignore applied force during blocking.
        /// </summary>
        public bool ignoreAppliedForceBlock;

        /// <summary>
        /// Indicates whether move canceling is allowed during blocking.
        /// </summary>
        public bool allowMoveCancel;

        /// <summary>
        /// The hit type options for block hit effects.
        /// </summary>
        public HitTypeOptions blockHitEffects;

        /// <summary>
        /// The type of parry.
        /// </summary>
        public ParryType parryType;

        /// <summary>
        /// The timing for the parry.
        /// </summary>
        public Fix64 _parryTiming;

        /// <summary>
        /// The type of stun applied during a parry.
        /// </summary>
        public ParryStunType parryStunType;

        /// <summary>
        /// The number of frames the parry stun lasts.
        /// </summary>
        public int parryStunFrames = 10;

        /// <summary>
        /// The color used for the parry effect.
        /// </summary>
        public Color parryColor;

        /// <summary>
        /// Indicates whether air parrying is allowed.
        /// </summary>
        public bool allowAirParry;

        /// <summary>
        /// Indicates whether to highlight the character when parrying.
        /// </summary>
        public bool highlightWhenParry;

        /// <summary>
        /// Indicates whether to reset the button sequence after a parry.
        /// </summary>
        public bool resetButtonSequence;

        /// <summary>
        /// Indicates whether easy parrying is enabled.
        /// </summary>
        public bool easyParry;

        /// <summary>
        /// Indicates whether to ignore applied force during a parry.
        /// </summary>
        public bool ignoreAppliedForceParry;

        /// <summary>
        /// The hit type options for parry hit effects.
        /// </summary>
        public HitTypeOptions parryHitEffects;

        /// <summary>
        /// Creates a clone of the current BlockOptions instance.
        /// </summary>
        /// <returns>A new instance of BlockOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
using FPLibrary;
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents the options for combo mechanics in the game.
    /// </summary>
    [Serializable]
    public class ComboOptions : ICloneable
    {
        /// <summary>
        /// The display mode for the combo.
        /// </summary>
        public ComboDisplayMode comboDisplayMode;

        /// <summary>
        /// The hit stun deterioration settings.
        /// </summary>
        public Sizes hitStunDeterioration;

        /// <summary>
        /// The damage deterioration settings.
        /// </summary>
        public Sizes damageDeterioration;

        /// <summary>
        /// The air juggle deterioration settings.
        /// </summary>
        public Sizes airJuggleDeterioration;

        /// <summary>
        /// The minimum hit stun value.
        /// </summary>
        public int _minHitStun;

        /// <summary>
        /// The minimum push force applied.
        /// </summary>
        public Fix64 _minPushForce;

        /// <summary>
        /// The maximum number of consecutive crumple states.
        /// </summary>
        public int maxConsecutiveCrumple = 1;

        /// <summary>
        /// The type of air juggle deterioration.
        /// </summary>
        public AirJuggleDeteriorationType airJuggleDeteriorationType;

        /// <summary>
        /// Indicates if the character can never recover in the air.
        /// </summary>
        public bool neverAirRecover = false;

        /// <summary>
        /// The type of air recovery allowed.
        /// </summary>
        public AirRecoveryType airRecoveryType = AirRecoveryType.CantMove;

        /// <summary>
        /// Indicates if the falling force should reset on hit.
        /// </summary>
        public bool resetFallingForceOnHit = true;

        /// <summary>
        /// The maximum number of combos allowed.
        /// </summary>
        public int maxCombo = 99;

        /// <summary>
        /// The minimum knockback force applied.
        /// </summary>
        public Fix64 _knockBackMinForce;

        /// <summary>
        /// Indicates if the character can never be pushed into a corner.
        /// </summary>
        public bool neverCornerPush;

        /// <summary>
        /// Indicates if the juggle weight should be fixed.
        /// </summary>
        public bool fixJuggleWeight = true;

        /// <summary>
        /// The weight applied for juggling mechanics.
        /// </summary>
        public Fix64 _juggleWeight;

        /// <summary>
        /// Creates a clone of the current ComboOptions instance.
        /// </summary>
        /// <returns>A new instance of ComboOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
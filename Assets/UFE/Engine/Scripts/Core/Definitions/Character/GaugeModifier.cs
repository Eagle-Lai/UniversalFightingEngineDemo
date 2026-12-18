using FPLibrary;
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents a modifier for a gauge in the game, allowing customization of gauge gain and loss.
    /// </summary>
    [Serializable]
    public class GaugeModifier : ICloneable
    {
        /// <summary>
        /// The identifier for the gauge this modifier applies to.
        /// </summary>
        public GaugeId gaugeId = GaugeId.Gauge1;

        /// <summary>
        /// Multiplier for the gain of the gauge when a move is performed.
        /// </summary>
        public Fix64 _moveGaugeGainMultiplier = 1;

        /// <summary>
        /// Multiplier for the loss of the gauge when a move is not performed.
        /// </summary>
        public Fix64 _moveGaugeLossMultiplier = 1;

        /// <summary>
        /// Toggle for exceptions to the gauge modifiers.
        /// </summary>
        public bool mGaugeExceptionsToggle;

        /// <summary>
        /// Array of move information that are exceptions to the gauge modifiers.
        /// </summary>
        public MoveInfo[] moveGaugeExceptions = new MoveInfo[0];

        /// <summary>
        /// Creates a clone of the current GaugeModifier instance.
        /// </summary>
        /// <returns>A new instance of GaugeModifier that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
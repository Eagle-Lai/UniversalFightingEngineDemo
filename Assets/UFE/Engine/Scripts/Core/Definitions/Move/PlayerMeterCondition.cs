using FPLibrary;
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents the meter condition under which a player can perform moves.
    /// </summary>
    [System.Serializable]
    public class PlayerMeterCondition : ICloneable
    {
        /// <summary>
        /// The type of target player meter condition.
        /// </summary>
        public TargetPlayerMeterCondition targetValueType;

        /// <summary>
        /// The requirement condition that must be met.
        /// </summary>
        public RequirementCondition requirementCondition;

        /// <summary>
        /// The type of delta value to be used (e.g., Points).
        /// </summary>
        public DeltaValueType deltaValueType = DeltaValueType.Points;

        /// <summary>
        /// The target gauge identifier.
        /// </summary>
        public GaugeId targetGauge = GaugeId.Gauge1;

        /// <summary>
        /// The value required to meet the condition.
        /// </summary>
        public Fix64 valueRequired;

        /// <summary>
        /// Creates a clone of the current PlayerMeterCondition instance.
        /// </summary>
        /// <returns>A new instance of PlayerMeterCondition that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
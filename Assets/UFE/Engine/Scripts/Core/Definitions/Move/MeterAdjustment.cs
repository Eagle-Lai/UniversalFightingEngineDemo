using FPLibrary;
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents the adjustment of a meter for a target character in the game.
    /// </summary>
    [Serializable]
    public class MeterAdjustment : ICloneable
    {
        /// <summary>
        /// The target character for the meter adjustment.
        /// </summary>
        public TargetCharacter targetCharacter = TargetCharacter.Self;

        /// <summary>
        /// The type of meter being adjusted.
        /// </summary>
        public TargetMeter targetMeter = TargetMeter.Gauge;

        /// <summary>
        /// The specific gauge being targeted for adjustment.
        /// </summary>
        public GaugeId targetGauge = GaugeId.Gauge1;

        /// <summary>
        /// The type of life adjustment to be applied (e.g., damage or healing).
        /// </summary>
        public LifeAdjustmentType lifeAdjustmentType = LifeAdjustmentType.Damage;

        /// <summary>
        /// The current status of the meter.
        /// </summary>
        public MeterStatus meterStatus = new MeterStatus();

        /// <summary>
        /// Indicates whether to clear previous statuses before applying the adjustment.
        /// </summary>
        public bool clearPreviousStatuses;

        /// <summary>
        /// The type of value adjustment (e.g., points or percentage).
        /// </summary>
        public DeltaValueType deltaValueType = DeltaValueType.Points;

        /// <summary>
        /// The amount of adjustment to be applied to the meter.
        /// </summary>
        public Fix64 deltaAdjustment = 0;

        /// <summary>
        /// Indicates whether the damage will not result in the opponent's defeat.
        /// </summary>
        public bool doesntKill;

        /// <summary>
        /// Indicates whether scaling is applied to the damage.
        /// </summary>
        public bool damageScaling = true;

        /// <summary>
        /// The minimum damage that can be applied.
        /// </summary>
        public Fix64 minDamage = 1;

        /// <summary>
        /// Creates a clone of the current MeterAdjustment instance.
        /// </summary>
        /// <returns>A cloned instance of MeterAdjustment.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
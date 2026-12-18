using FPLibrary;
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents the status of a meter in the game, including its flow direction,
    /// action delay, total flow, and other related properties.
    /// </summary>
    [Serializable]
    public class MeterStatus : ICloneable
    {
        /// <summary>
        /// The direction of the meter flow.
        /// </summary>
        public MeterFlowDirection meterFlowDirection;

        /// <summary>
        /// The delay before the action can be executed, in seconds.
        /// </summary>
        public Fix64 actionDelay = 3;

        /// <summary>
        /// The total amount of flow the meter can handle.
        /// </summary>
        public Fix64 totalFlow = 10;

        /// <summary>
        /// The duration for which the flow is active, in seconds.
        /// </summary>
        public Fix64 flowDuration = 1;

        /// <summary>
        /// Indicates whether updates to the meter should be inhibited.
        /// </summary>
        public bool inhibitUpdate;

        /// <summary>
        /// Indicates whether the meter can stack additional flow.
        /// </summary>
        public bool stack;

        /// <summary>
        /// The move information to cast upon completion of the meter flow.
        /// </summary>
        public MoveInfo castMoveOnCompletion;

        /// <summary>
        /// Indicates whether to cast a stance upon completion of the meter flow.
        /// </summary>
        public bool castStanceOnCompletion;

        /// <summary>
        /// The new combat stance to apply upon completion of the meter flow.
        /// </summary>
        public CombatStances newStanceOnCompletion;

        /// <summary>
        /// The total seconds played for the current meter flow.
        /// </summary>
        public Fix64 secondsPlayed { get; set; }

        /// <summary>
        /// The timer tracking the flow duration.
        /// </summary>
        public Fix64 flowTimer { get; set; }

        /// <summary>
        /// Indicates whether the meter flow has been completed.
        /// </summary>
        public bool completed { get; set; }

        /// <summary>
        /// Creates a clone of the current MeterStatus instance.
        /// </summary>
        /// <returns>A new instance of MeterStatus that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
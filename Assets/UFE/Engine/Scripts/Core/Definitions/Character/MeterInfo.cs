using FPLibrary;
using System;

namespace UFE3D
{

    /// <summary>
    /// Represents the information related to a meter for a character in the game.
    /// </summary>
    [Serializable]
    public class MeterInfo : ICloneable
    {
        /// <summary>
        /// The initial value of the meter.
        /// </summary>
        public Fix64 initialValue = 0;

        /// <summary>
        /// The maximum value the meter can reach.
        /// </summary>
        public Fix64 maxValue = 100;

        /// <summary>
        /// The maximum percentage of the meter.
        /// </summary>
        public Fix64 maxPercentage = 100;

        /// <summary>
        /// The minimum percentage of the meter.
        /// </summary>
        public Fix64 minPercentage = 0;

        /// <summary>
        /// The current state of the meter.
        /// </summary>
        public MeterStates meterState = MeterStates.Normal;

        /// <summary>
        /// The delay before the action can be reset.
        /// </summary>
        public Fix64 actionDelay = 3;

        /// <summary>
        /// The speed at which the meter flows.
        /// </summary>
        public Fix64 flowSpeed = 10;

        /// <summary>
        /// The statuses associated with the meter.
        /// </summary>
        public MeterStatus[] meterStatuses = new MeterStatus[0];

        /// <summary>
        /// The total seconds played (used for delays and statuses).
        /// </summary>
        public Fix64 secondsPlayed { get; set; }

        /// <summary>
        /// The current value of the meter.
        /// </summary>
        public Fix64 currentValue { get; set; }

        /// <summary>
        /// Checks if the meter update is inhibited by any status.
        /// </summary>
        /// <returns>True if update is inhibited, otherwise false.</returns>
        public bool InhibitUpdate()
        {
            foreach (MeterStatus meterStatus in meterStatuses)
            {
                if (meterStatus.inhibitUpdate) return true;
            }
            return false;
        }

        /// <summary>
        /// Resets the action delay and the seconds played for all statuses.
        /// </summary>
        /// <returns>False, as the method does not indicate success.</returns>
        public bool ResetActionDelay()
        {
            secondsPlayed = 0;
            foreach (MeterStatus meterStatus in meterStatuses)
            {
                meterStatus.secondsPlayed = 0;
            }
            return false;
        }

        /// <summary>
        /// Creates a clone of the current MeterInfo instance.
        /// </summary>
        /// <returns>A cloned instance of MeterInfo.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
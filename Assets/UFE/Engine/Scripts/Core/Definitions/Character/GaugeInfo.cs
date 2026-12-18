using System;

namespace UFE3D
{
    /// <summary>
    /// Represents information about a gauge used in the game.
    /// </summary>
    [Serializable]
    public class GaugeInfo : MeterInfo
    {
        /// <summary>
        /// The unique identifier for the gauge.
        /// </summary>
        public GaugeId gaugeId = GaugeId.Gauge1;

        /// <summary>
        /// A description of the gauge.
        /// </summary>
        public string description;

        /// <summary>
        /// Indicates whether the gauge is visible.
        /// </summary>
        public bool visible = true;

        /// <summary>
        /// Indicates whether the gauge should reset every round.
        /// </summary>
        public bool resetEveryRound;

        /// <summary>
        /// Indicates whether the gauge should reset only if [G]auge gain/loss [O]ver [T]ime is active.
        /// </summary>
        public bool resetOnlyIfActiveGOT;
    }
}
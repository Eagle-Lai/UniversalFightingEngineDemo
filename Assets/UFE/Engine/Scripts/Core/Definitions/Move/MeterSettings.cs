using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the settings for a meter in the UFE3D engine.
    /// </summary>
    [Serializable]
    public class MeterSettings : ICloneable
    {
        /// <summary>
        /// The frame at which the casting occurs.
        /// </summary>
        public int castingFrame;

        /// <summary>
        /// The adjustment settings for the meter.
        /// </summary>
        public MeterAdjustment meterAdjustment = new MeterAdjustment();

        /// <summary>
        /// A toggle for editor visibility.
        /// </summary>
        [HideInInspector] public bool editorToggle = false;

        #region trackable definitions
        /// <summary>
        /// Indicates whether the meter has been casted.
        /// </summary>
        public bool casted { get; set; }
        #endregion

        /// <summary>
        /// Creates a clone of the current MeterSettings instance.
        /// </summary>
        /// <returns>A new instance of MeterSettings that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
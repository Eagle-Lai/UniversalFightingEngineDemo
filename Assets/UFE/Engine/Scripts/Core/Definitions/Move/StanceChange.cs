using System;

namespace UFE3D
{
    /// <summary>
    /// Represents a change in combat stance, including the frame at which the change occurs and the new stance.
    /// </summary>
    [Serializable]
    public class StanceChange : ICloneable
    {
        /// <summary>
        /// Gets or sets the frame at which the stance change is initiated.
        /// </summary>
        public int castingFrame;

        /// <summary>
        /// Gets or sets the new combat stance to be adopted.
        /// </summary>
        public CombatStances newStance;

        #region trackable definitions
        /// <summary>
        /// Indicates whether the stance change has been executed.
        /// </summary>
        public bool casted { get; set; }
        #endregion

        /// <summary>
        /// Creates a clone of the current StanceChange instance.
        /// </summary>
        /// <returns>A new instance of StanceChange that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents an in-game alert with casting information.
    /// </summary>
    [Serializable]
    public class InGameAlert : ICloneable
    {
        /// <summary>
        /// Gets or sets the frame at which the alert is cast.
        /// </summary>
        public int castingFrame;

        /// <summary>
        /// Gets or sets the alert message.
        /// </summary>
        public string alert;

        #region trackable definitions
        /// <summary>
        /// Gets or sets a value indicating whether the alert has been cast.
        /// </summary>
        public bool casted { get; set; }
        #endregion

        /// <summary>
        /// Creates a clone of the current InGameAlert instance.
        /// </summary>
        /// <returns>A new instance of InGameAlert that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
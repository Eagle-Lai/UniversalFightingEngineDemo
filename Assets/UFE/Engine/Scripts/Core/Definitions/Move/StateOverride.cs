using System;

namespace UFE3D
{
    /// <summary>
    /// Represents a state override for a character's move in the game.
    /// This class allows for the specification of a new state and the frame at which
    /// the state change occurs during a casting action.
    /// </summary>
    [Serializable]
    public class StateOverride : ICloneable
    {
        /// <summary>
        /// Gets or sets the frame at which the casting occurs.
        /// </summary>
        public int castingFrame;

        /// <summary>
        /// Gets or sets the new state to transition to.
        /// </summary>
        public PossibleStates newState;

        #region trackable definitions

        /// <summary>
        /// Indicates whether the state has been casted.
        /// </summary>
        public bool casted { get; set; }

        #endregion

        /// <summary>
        /// Creates a clone of the current StateOverride instance.
        /// </summary>
        /// <returns>A new instance of StateOverride that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
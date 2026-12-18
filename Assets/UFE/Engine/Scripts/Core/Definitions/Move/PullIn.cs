using FPLibrary;
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents a PullIn action with a specified speed and position.
    /// Implements ICloneable to allow cloning of the PullIn object.
    /// </summary>
    [System.Serializable]
    public class PullIn : ICloneable
    {
        /// <summary>
        /// The speed of the PullIn action.
        /// </summary>
        public int speed = 50;

        /// <summary>
        /// The position associated with the PullIn action.
        /// </summary>
        public FPVector position;

        /// <summary>
        /// The target distance for the PullIn action.
        /// </summary>
        public Fix64 _targetDistance { get; set; }

        /// <summary>
        /// Creates a clone of the current PullIn object.
        /// </summary>
        /// <returns>A new instance of PullIn that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
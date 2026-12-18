using FPLibrary;
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents an applied force in the game, including properties for 
    /// casting frames, resetting previous forces, and affecting characters 
    /// and assists.
    /// </summary>
    [System.Serializable]
    public class AppliedForce : ICloneable
    {
        /// <summary>
        /// The frame at which the force is cast.
        /// </summary>
        public int castingFrame;

        /// <summary>
        /// Indicates whether to reset the previous vertical force.
        /// </summary>
        public bool resetPreviousVertical;

        /// <summary>
        /// Indicates whether to reset the previous horizontal force.
        /// </summary>
        public bool resetPreviousHorizontal;

        /// <summary>
        /// Indicates whether the force affects assists.
        /// </summary>
        public bool affectAssists;

        /// <summary>
        /// Indicates whether the force affects the character. Default is true.
        /// </summary>
        public bool affectCharacter = true;

        /// <summary>
        /// The vector representing the force applied.
        /// </summary>
        public FPVector _force;

        #region trackable definitions

        /// <summary>
        /// Indicates whether the force has been cast.
        /// </summary>
        public bool casted { get; set; }

        #endregion

        /// <summary>
        /// Creates a clone of the current AppliedForce instance.
        /// </summary>
        /// <returns>A new instance of AppliedForce that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
using FPLibrary;
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents a teleportation move in the game.
    /// </summary>
    [Serializable]
    public class Teleport : ICloneable
    {
        /// <summary>
        /// The frame at which the teleport is cast.
        /// </summary>
        public int castingFrame;

        /// <summary>
        /// Reference to the teleport location.
        /// </summary>
        public TeleportLocationReference locationReference;

        /// <summary>
        /// Offset vector for the teleport position.
        /// </summary>
        public FPVector offSet;

        /// <summary>
        /// Indicates whether the character should be forced to the ground after teleporting.
        /// </summary>
        public bool forceGrounded;

        /// <summary>
        /// Indicates whether to ignore the X position during teleportation.
        /// </summary>
        public bool ignoreXPos;

        /// <summary>
        /// Indicates whether to ignore the Y position during teleportation.
        /// </summary>
        public bool ignoreYPos;

        /// <summary>
        /// Indicates whether to ignore the Z position during teleportation.
        /// </summary>
        public bool ignoreZPos;

        /// <summary>
        /// Indicates whether to invert the offset when teleporting to the right side.
        /// </summary>
        public bool invertOffSetRightSide = true;

        #region trackable definitions
        /// <summary>
        /// Indicates whether the teleport has been cast.
        /// </summary>
        public bool casted { get; set; }
        #endregion

        /// <summary>
        /// Creates a clone of the current Teleport instance.
        /// </summary>
        /// <returns>A new instance of Teleport that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
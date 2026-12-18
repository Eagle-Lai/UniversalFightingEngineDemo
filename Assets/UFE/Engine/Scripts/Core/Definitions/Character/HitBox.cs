using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents a hit box for a character in the game.
    /// Contains properties to define its position, visibility, and collision behavior.
    /// </summary>
    [Serializable]
    public class HitBox : ICloneable
    {
        /// <summary>
        /// The transform representing the position of the hit box.
        /// </summary>
        public Transform position;

        #region trackable definitions

        /// <summary>
        /// Indicates whether the hit box is currently in a hit state.
        /// </summary>
        public bool hitState;

        /// <summary>
        /// Determines if the hit box collisions will be detected.
        /// </summary>
        public bool hide;

        /// <summary>
        /// Indicates whether the GameObject will be active in the hierarchy by default.
        /// </summary>
        public bool defaultVisibility = true;

        /// <summary>
        /// The body part associated with the hit box.
        /// </summary>
        public BodyPart bodyPart;

        /// <summary>
        /// The mapped position of the hit box in the game world.
        /// </summary>
        public FPVector mappedPosition;

        /// <summary>
        /// The local position of the hit box relative to its parent.
        /// </summary>
        public FPVector localPosition;

        /// <summary>
        /// The shape of the hit box.
        /// </summary>
        public HitBoxShape shape;

        /// <summary>
        /// The type of collision for the hit box.
        /// </summary>
        public CollisionType collisionType;

        /// <summary>
        /// The type of the hit box.
        /// </summary>
        public HitBoxType type;

        /// <summary>
        /// The rectangle defining the area of the hit box.
        /// </summary>
        public FPRect _rect = new(0, 0, 2, 2);

        /// <summary>
        /// The radius of the hit box.
        /// </summary>
        public Fix64 _radius = .5;

        /// <summary>
        /// The offset of the hit box from its position.
        /// </summary>
        public FPVector _offSet;

        /// <summary>
        /// Indicates whether the hit box should be inverted on the right side.
        /// </summary>
        public bool invertOnRightSide = true;

        #endregion

        /// <summary>
        /// Creates a clone of the current hit box instance.
        /// </summary>
        /// <returns>A new instance of the hit box that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
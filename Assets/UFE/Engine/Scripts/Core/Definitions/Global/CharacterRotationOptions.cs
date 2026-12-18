using FPLibrary;
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents the options for character rotation in the game.
    /// </summary>
    [System.Serializable]
    public class CharacterRotationOptions : ICloneable
    {
        /// <summary>
        /// Indicates whether the character should always face the opponent.
        /// </summary>
        public bool alwaysFaceOpponent = true;

        /// <summary>
        /// Indicates whether the character should automatically mirror their animations when switching sides.
        /// </summary>
        public bool autoMirror = true;

        /// <summary>
        /// Indicates whether the character should rotate while jumping.
        /// </summary>
        public bool rotateWhileJumping = false;

        /// <summary>
        /// Indicates whether the character should rotate only when moving.
        /// </summary>
        public bool rotateOnMoveOnly = false;

        /// <summary>
        /// Indicates whether the character is allowed to switch sides while airborne.
        /// </summary>
        public bool allowAirBorneSideSwitch = false;

        /// <summary>
        /// Indicates whether the character's rotation should be fixed when stunned.
        /// </summary>
        public bool fixRotationWhenStunned = false;

        /// <summary>
        /// Indicates whether the character's rotation should be fixed when blocking.
        /// </summary>
        public bool fixRotationWhenBlocking = true;

        /// <summary>
        /// Indicates whether the character's rotation should be fixed when hit.
        /// </summary>
        public bool fixRotationOnHit = true;

        /// <summary>
        /// Indicates whether the character is allowed to steal corners.
        /// </summary>
        public bool allowCornerStealing = true;

        /// <summary>
        /// Indicates whether the character's rotation should be smooth.
        /// </summary>
        public bool smoothRotation = true;

        /// <summary>
        /// The speed of the character's rotation.
        /// </summary>
        public Fix64 _rotationSpeed;

        /// <summary>
        /// The blending factor for mirroring the character's rotation.
        /// </summary>
        public Fix64 _mirrorBlending;

        /// <summary>
        /// Creates a clone of the current CharacterRotationOptions instance.
        /// </summary>
        /// <returns>A new instance of CharacterRotationOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
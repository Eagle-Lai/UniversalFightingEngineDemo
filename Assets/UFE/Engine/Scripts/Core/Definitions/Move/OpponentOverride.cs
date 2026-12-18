using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents an override for opponent behavior in the game.
    /// </summary>
    [System.Serializable]
    public class OpponentOverride : ICloneable
    {
        /// <summary>
        /// Indicates whether the opponent should move to a specific position.
        /// </summary>
        public bool moveToPosition;

        /// <summary>
        /// The target position for the opponent to move to.
        /// </summary>
        public FPVector _position;

        /// <summary>
        /// Forces the opponent to be grounded.
        /// </summary>
        public bool forceGrounded = true;

        /// <summary>
        /// The frame at which the casting occurs.
        /// </summary>
        public int castingFrame;

        /// <summary>
        /// Indicates whether the opponent is stunned.
        /// </summary>
        public bool stun;

        /// <summary>
        /// The duration of the stun effect.
        /// </summary>
        public Fix64 _stunTime;

        /// <summary>
        /// Indicates whether to override hit animations.
        /// </summary>
        public bool overrideHitAnimations;

        /// <summary>
        /// Indicates whether to reset applied forces.
        /// </summary>
        public bool resetAppliedForces;

        // End Options

        /// <summary>
        /// Options for how the opponent stands up after being knocked down.
        /// </summary>
        public StandUpOptions standUpOptions;

        // Options

        /// <summary>
        /// Indicates whether the override is specific to a character.
        /// </summary>
        public bool characterSpecific;

        // Move

        /// <summary>
        /// The move overriding opponent's current action.
        /// </summary>
        public MoveInfo move;

        /// <summary>
        /// An array of character-specific moves.
        /// </summary>
        public CharacterSpecificMoves[] characterSpecificMoves = new CharacterSpecificMoves[0]; // Character Specific Moves

        [HideInInspector]
        /// <summary>
        /// Indicates whether animation preview is enabled.
        /// </summary>
        public bool animationPreview = false;

        [HideInInspector]
        /// <summary>
        /// Indicates whether moves toggle is enabled.
        /// </summary>
        public bool movesToggle = false;

        #region trackable definitions

        /// <summary>
        /// Indicates whether the move has been casted.
        /// </summary>
        public bool casted { get; set; }

        #endregion

        /// <summary>
        /// Clones the current instance of the OpponentOverride.
        /// </summary>
        /// <returns>A cloned instance of the OpponentOverride.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents a character assist in the game, containing information about the assist's spawn position,
    /// casting frame, associated character, and moves for entering and exiting the assist.
    /// </summary>
    [System.Serializable]
    public class CharacterAssist : ICloneable
    {
        /// <summary>
        /// The position where the assist will spawn in the game world.
        /// </summary>
        public FPVector _spawnPosition;

        /// <summary>
        /// The frame at which the assist begins casting.
        /// </summary>
        public int castingFrame;

        /// <summary>
        /// The character information associated with this assist.
        /// </summary>
        public UFE3D.CharacterInfo characterInfo;

        /// <summary>
        /// The move that is executed when the assist enters.
        /// </summary>
        public MoveInfo enterMove;

        /// <summary>
        /// The move that is executed when the assist exits.
        /// </summary>
        public MoveInfo exitMove;

        /// <summary>
        /// Indicates whether the assist's animation is being previewed.
        /// </summary>
        [HideInInspector] public bool animationPreview = false;

        #region trackable definitions

        /// <summary>
        /// Indicates whether the assist has been casted.
        /// </summary>
        public bool casted { get; set; }

        #endregion

        /// <summary>
        /// Creates a clone of the current CharacterAssist instance.
        /// </summary>
        /// <returns>A new instance of CharacterAssist that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
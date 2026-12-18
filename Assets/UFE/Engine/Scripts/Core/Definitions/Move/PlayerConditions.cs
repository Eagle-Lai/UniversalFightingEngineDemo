using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the conditions under which a player can perform moves.
    /// </summary>
    [Serializable]
    public class PlayerConditions : ICloneable
    {
        /// <summary>
        /// An array of basic move limitations for the player.
        /// </summary>
        public BasicMoveReference[] basicMoveLimitation = new BasicMoveReference[0];

        /// <summary>
        /// An array of possible move states for the player.
        /// </summary>
        public PlayerStateCondition[] possibleMoveStates = new PlayerStateCondition[0];

        /// <summary>
        /// An array of meter requirements for the player to perform moves.
        /// </summary>
        public PlayerMeterCondition[] meterRequirements = new PlayerMeterCondition[0];

        /// <summary>
        /// Toggle for editor visibility of player conditions.
        /// </summary>
        [HideInInspector] public bool editorToggle = false;

        /// <summary>
        /// Toggle for editor visibility of basic moves.
        /// </summary>
        [HideInInspector] public bool basicMovesToggle = false;

        /// <summary>
        /// Toggle for editor visibility of possible move states.
        /// </summary>
        [HideInInspector] public bool statesToggle = false;

        /// <summary>
        /// Toggle for editor visibility of meter requirements.
        /// </summary>
        [HideInInspector] public bool meterToggle = false;

        /// <summary>
        /// Creates a clone of the current PlayerConditions instance.
        /// </summary>
        /// <returns>A new instance of PlayerConditions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
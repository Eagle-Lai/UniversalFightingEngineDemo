using System;

namespace UFE3D
{
    /// <summary>
    /// Represents the conditions for a player's state in the game.
    /// </summary>
    [System.Serializable]
    public class PlayerStateCondition : ICloneable
    {
        /// <summary>
        /// The possible states the character can be in.
        /// </summary>
        public PossibleStates possibleState;

        /// <summary>
        /// The jump arc associated with the player's state.
        /// </summary>
        public JumpArc jumpArc;

        /// <summary>
        /// The beginning of the jump arc range.
        /// </summary>
        public int jumpArcBegins = 0;

        /// <summary>
        /// The end of the jump arc range.
        /// </summary>
        public int jumpArcEnds = 100;

        /// <summary>
        /// The distance to the opponent.
        /// </summary>
        public CharacterDistance opponentDistance;

        /// <summary>
        /// The beginning of the proximity range.
        /// </summary>
        public int proximityRangeBegins = 0;

        /// <summary>
        /// The end of the proximity range.
        /// </summary>
        public int proximityRangeEnds = 100;

        /// <summary>
        /// Indicates if the player is moving forward.
        /// </summary>
        public bool movingForward = true;

        /// <summary>
        /// Indicates if the player is moving backward.
        /// </summary>
        public bool movingBack = true;

        /// <summary>
        /// Indicates if the player is in a standby state.
        /// </summary>
        public bool standBy = true;

        /// <summary>
        /// Indicates if the player is blocking.
        /// </summary>
        public bool blocking;

        /// <summary>
        /// Indicates if the player is stunned while blocking.
        /// </summary>
        public bool blockStunned;

        /// <summary>
        /// Indicates if the player is stunned.
        /// </summary>
        public bool stunned;

        /// <summary>
        /// Indicates if the player is dizzy.
        /// </summary>
        public bool dizzy;

        /// <summary>
        /// Indicates if the stun value should be reset.
        /// </summary>
        public bool resetStunValue;

        /// <summary>
        /// Clones the current instance of the PlayerStateCondition.
        /// </summary>
        /// <returns>A clone of the current PlayerStateCondition instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
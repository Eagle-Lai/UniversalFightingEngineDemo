using System;

namespace UFE3D
{
    /// <summary>
    /// Represents character-specific moves in the game.
    /// </summary>
    [Serializable]
    public class CharacterSpecificMoves : ICloneable
    {
        /// <summary>
        /// The move information associated with the character.
        /// </summary>
        public MoveInfo move;

        /// <summary>
        /// The name of the character.
        /// </summary>
        public string characterName;

        /// <summary>
        /// Creates a clone of the current CharacterSpecificMoves instance.
        /// </summary>
        /// <returns>A new instance of CharacterSpecificMoves that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
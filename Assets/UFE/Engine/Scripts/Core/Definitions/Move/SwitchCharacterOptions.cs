using System;

namespace UFE3D
{
    /// <summary>
    /// Enum representing the different types of character switches.
    /// </summary>
    public enum CharacterSwitchType
    {
        NextCharacter = 12,
        NearestCharacter = 13,
        Character1 = 0,
        Character2 = 1,
        Character3 = 2,
        Character4 = 3,
        Character5 = 4,
        Character6 = 5,
        Character7 = 6,
        Character8 = 7,
        Character9 = 8,
        Character10 = 9,
        Character11 = 10,
        Character12 = 11
    }

    /// <summary>
    /// Class representing options for switching characters.
    /// </summary>
    [System.Serializable]
    public class SwitchCharacterOptions : ICloneable
    {
        /// <summary>
        /// The frame at which the character switch is cast.
        /// </summary>
        public int castingFrame;

        /// <summary>
        /// The type of character switch to perform.
        /// </summary>
        public CharacterSwitchType characterSwitchType;

        /// <summary>
        /// Clones the current instance of SwitchCharacterOptions.
        /// </summary>
        /// <returns>A new instance of SwitchCharacterOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
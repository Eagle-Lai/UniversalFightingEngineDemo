using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents debug information for a character in the game.
    /// </summary>
    [System.Serializable]
    public class CharacterDebugInfo
    {
        /// <summary>
        /// Toggles the visibility of the debug information.
        /// </summary>
        public bool toggle;

        /// <summary>
        /// The GameObject used for debugging purposes.
        /// </summary>
        public GameObject debuggerGameObject = null;

        /// <summary>
        /// The alignment of the debug text.
        /// </summary>
        public TextAnchor textAlignment;

        /// <summary>
        /// The position of the debug text on the screen.
        /// </summary>
        public Vector2 textPosition;

        /// <summary>
        /// Indicates if the current move should be displayed.
        /// </summary>
        public bool currentMove = true;

        /// <summary>
        /// Indicates if the character's position should be displayed.
        /// </summary>
        public bool position = true;

        /// <summary>
        /// Indicates if the character's life points should be displayed.
        /// </summary>
        public bool lifePoints = true;

        /// <summary>
        /// Indicates if the character's gauge points should be displayed.
        /// </summary>
        public bool gaugePoints = true;

        /// <summary>
        /// Indicates the current state of the character.
        /// </summary>
        public bool currentState;

        /// <summary>
        /// Indicates the current sub-state of the character.
        /// </summary>
        public bool currentSubState;

        /// <summary>
        /// Indicates if the stun time should be displayed.
        /// </summary>
        public bool stunTime = true;

        /// <summary>
        /// Indicates if the number of combo hits should be displayed.
        /// </summary>
        public bool comboHits = true;

        /// <summary>
        /// Indicates if the combo damage should be displayed.
        /// </summary>
        public bool comboDamage = true;

        /// <summary>
        /// Indicates if the inputs should be displayed.
        /// </summary>
        public bool inputs = true;

        /// <summary>
        /// Indicates if the button sequence should be displayed.
        /// </summary>
        public bool buttonSequence;

        /// <summary>
        /// Indicates if the AI weight list should be displayed.
        /// </summary>
        public bool aiWeightList;

        /// <summary>
        /// Default constructor for CharacterDebugInfo.
        /// </summary>
        public CharacterDebugInfo() { }

        /// <summary>
        /// Copy constructor for CharacterDebugInfo.
        /// </summary>
        /// <param name="other">The CharacterDebugInfo instance to copy from.</param>
        public CharacterDebugInfo(CharacterDebugInfo other)
        {
            this.toggle = other.toggle;
            this.currentMove = other.currentMove;
            this.position = other.position;
            this.lifePoints = other.lifePoints;
            this.gaugePoints = other.gaugePoints;
            this.currentState = other.currentState;
            this.currentSubState = other.currentSubState;
            this.stunTime = other.stunTime;
            this.comboHits = other.comboHits;
            this.comboDamage = other.comboDamage;
            this.inputs = other.inputs;
            this.buttonSequence = other.buttonSequence;
            this.aiWeightList = other.aiWeightList;
        }
    }
}
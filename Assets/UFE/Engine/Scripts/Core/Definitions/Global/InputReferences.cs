using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the input references for various input types in the UFE3D engine.
    /// This class contains parameters for joystick, cInput, and input viewer icons.
    /// </summary>
    [System.Serializable]
    public class InputReferences : ICloneable
    {
        /// <summary>
        /// The type of input (e.g., keyboard, joystick).
        /// </summary>
        public InputType inputType;

        /// <summary>
        /// The name of the input button.
        /// </summary>
        public string inputButtonName;

        /// <summary>
        /// The button related to the engine.
        /// </summary>
        public ButtonPress engineRelatedButton;

        /// <summary>
        /// The name of the joystick axis.
        /// </summary>
        public string joystickAxisName;

        /// <summary>
        /// The alternative name of the joystick axis.
        /// </summary>
        public string joystickAxisNameAlt;

        /// <summary>
        /// The positive key name for cInput.
        /// </summary>
        public string cInputPositiveKeyName;

        /// <summary>
        /// The default positive key for cInput.
        /// </summary>
        public string cInputPositiveDefaultKey;

        /// <summary>
        /// The alternative positive key for cInput.
        /// </summary>
        public string cInputPositiveAlternativeKey;

        /// <summary>
        /// The negative key name for cInput.
        /// </summary>
        public string cInputNegativeKeyName;

        /// <summary>
        /// The default negative key for cInput.
        /// </summary>
        public string cInputNegativeDefaultKey;

        /// <summary>
        /// The alternative negative key for cInput.
        /// </summary>
        public string cInputNegativeAlternativeKey;

        /// <summary>
        /// The first icon for the input viewer.
        /// </summary>
        public Texture2D inputViewerIcon1;

        /// <summary>
        /// The second icon for the input viewer.
        /// </summary>
        public Texture2D inputViewerIcon2;

        /// <summary>
        /// The third icon for the input viewer.
        /// </summary>
        public Texture2D inputViewerIcon3;

        /// <summary>
        /// The fourth icon for the input viewer.
        /// </summary>
        public Texture2D inputViewerIcon4;

        /// <summary>
        /// The fifth icon for the input viewer.
        /// </summary>
        public Texture2D inputViewerIcon5;

        /// <summary>
        /// The sixth icon for the input viewer.
        /// </summary>
        public Texture2D inputViewerIcon6;

        /// <summary>
        /// The currently active icon for the input viewer.
        /// </summary>
        public Texture2D activeIcon { get; set; }

        /// <summary>
        /// Creates a clone of the current InputReferences instance.
        /// </summary>
        /// <returns>A cloned instance of InputReferences.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the input settings for a move in the game.
    /// </summary>
    [Serializable]
    public class MoveInputs : ICloneable
    {
        /// <summary>
        /// Indicates if the move is a charge move.
        /// </summary>
        public bool chargeMove;

        /// <summary>
        /// The timing required for the charge move.
        /// </summary>
        public Fix64 _chargeTiming = .7;

        /// <summary>
        /// Allows leniency in input timing.
        /// </summary>
        public bool allowInputLeniency;

        /// <summary>
        /// Allows negative edge input.
        /// </summary>
        public bool allowNegativeEdge = false;

        /// <summary>
        /// Forces precision on axis input.
        /// </summary>
        public bool forceAxisPrecision = false;

        /// <summary>
        /// The buffer size for leniency in input.
        /// </summary>
        public int leniencyBuffer = 3;

        /// <summary>
        /// Executes the move on button release.
        /// </summary>
        public bool onReleaseExecution;

        /// <summary>
        /// Requires a button press to execute the move.
        /// </summary>
        public bool requireButtonPress = true;

        /// <summary>
        /// Executes the move on button press.
        /// </summary>
        public bool onPressExecution = true;

        /// <summary>
        /// The sequence of button presses required for the move.
        /// </summary>
        public ButtonPress[] buttonSequence = new ButtonPress[0];

        /// <summary>
        /// The sequence of button presses that execute the move.
        /// </summary>
        public ButtonPress[] buttonExecution = new ButtonPress[0];

        /// <summary>
        /// Toggle for editor visibility.
        /// </summary>
        [HideInInspector] public bool editorToggle = false;

        /// <summary>
        /// Toggle for button sequence visibility in the editor.
        /// </summary>
        [HideInInspector] public bool buttonSequenceToggle = false;

        /// <summary>
        /// Toggle for button execution visibility in the editor.
        /// </summary>
        [HideInInspector] public bool buttonExecutionToggle = false;

        /// <summary>
        /// Clones the current instance of MoveInputs.
        /// </summary>
        /// <returns>A cloned instance of MoveInputs.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
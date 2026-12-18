using FPLibrary;
using System;

namespace UFE3D
{
    [Serializable]
    public class ActionSequence : ICloneable
    {
        /// <summary>
        /// The type of action being performed (e.g., button press, move).
        /// </summary>
        public ActionType actionType;

        /// <summary>
        /// The player associated with this action sequence, defaulting to Player1.
        /// </summary>
        public PlayerController player = PlayerController.Player1;
        /// <summary>
        /// Information about a special move, if applicable.
        /// </summary>
        public MoveInfo specialMove;
        /// <summary>
        /// Reference to a basic move, if applicable.
        /// </summary>
        public BasicMoveReference basicMove;
        /// <summary>
        /// The button press associated with this action sequence.
        /// </summary>
        public ButtonPress button;
        /// <summary>
        /// Indicates whether the action must hit the opponent to be considered successful.
        /// </summary>
        public bool mustHit;
        /// <summary>
        /// Indicates whether this action is part of a combo.
        /// </summary>
        public bool isCombo;
        /// <summary>
        /// The gauge ID associated with this action sequence, used for resource management.
        /// </summary>
        public GaugeId gaugeId;
        /// <summary>
        /// Conditions that must be met for this action to be executed.
        /// </summary>
        public RequirementCondition requirementCondition;
        /// <summary>
        /// The value associated with the requirement condition, used for validation.
        /// </summary>
        public Fix64 requirementValue;

        /// <summary>
        /// Indicates whether the execution window for this action is limited.
        /// </summary>
        public bool limitExecutionWindow;
        /// <summary>
        /// The beginning of the action execution window, in seconds.
        /// </summary>
        public Fix64 actionWindowBegins = 0;
        /// <summary>
        /// The end of the action execution window, in seconds.
        /// </summary>
        public Fix64 actionWindowEnds = 5;

        public bool completed { get; set; }

        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}

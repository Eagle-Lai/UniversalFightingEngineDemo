using FPLibrary;
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents a modifier for knockdown mechanics in the game.
    /// </summary>
    [Serializable]
    public class KnockDownModifier : ICloneable
    {
        /// <summary>
        /// An array of button presses that trigger the knockdown modifier.
        /// </summary>
        public ButtonPress[] triggerButtons = new ButtonPress[0];

        /// <summary>
        /// The modifier for the duration of the knockdown time.
        /// </summary>
        public Fix64 knockDownTimeModifier;

        /// <summary>
        /// Indicates whether the character stays down when the button is held.
        /// </summary>
        public bool stayDownOnButtonHeld;

        /// <summary>
        /// A toggle for editor-specific functionality.
        /// </summary>
        public bool editorToggle;

        /// <summary>
        /// Creates a clone of the current KnockDownModifier instance.
        /// </summary>
        /// <returns>A new instance of KnockDownModifier that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
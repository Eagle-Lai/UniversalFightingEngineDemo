using System;

namespace UFE3D
{
    /// <summary>
    /// Represents custom control settings for a character in the game.
    /// </summary>
    [System.Serializable]
    public class CustomControls : ICloneable
    {
        /// <summary>
        /// Indicates whether to override the Control Freak settings.
        /// </summary>
        public bool overrideControlFreak = false;

        /// <summary>
        /// Prefab for the Control Freak 2 input controller.
        /// </summary>
        public InputTouchControllerBridge controlFreak2Prefab = null;

        /// <summary>
        /// Indicates whether Z-axis movement is enabled.
        /// </summary>
        public bool zAxisMovement = false;

        /// <summary>
        /// Indicates whether jumping is disabled.
        /// </summary>
        public bool disableJump = false;

        /// <summary>
        /// Indicates whether crouching is disabled.
        /// </summary>
        public bool disableCrouch = false;

        /// <summary>
        /// The button used for jumping.
        /// </summary>
        public ButtonPress jumpButton = ButtonPress.Up;

        /// <summary>
        /// The button used for crouching.
        /// </summary>
        public ButtonPress crouchButton = ButtonPress.Down;

        /// <summary>
        /// Creates a clone of the current CustomControls instance.
        /// </summary>
        /// <returns>A new instance of CustomControls that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the input options for the game, including settings for input management,
    /// sensitivity, dead zones, and control preferences.
    /// </summary>
    [System.Serializable]
    public class InputOptions
    {
        /// <summary>
        /// The type of input manager being used.
        /// </summary>
        public InputManagerType inputManagerType;

        /// <summary>
        /// Indicates whether duplicate inputs are allowed.
        /// </summary>
        public bool cInputAllowDuplicates = false;

        /// <summary>
        /// The gravity applied to input detection.
        /// </summary>
        public float cInputGravity = 3;

        /// <summary>
        /// The sensitivity of the input detection.
        /// </summary>
        public float cInputSensitivity = 3;

        /// <summary>
        /// The dead zone for input detection.
        /// </summary>
        public float cInputDeadZone = 0.001f;

        /// <summary>
        /// The GUI skin used for input controls.
        /// </summary>
        public GUISkin cInputSkin = null;

        /// <summary>
        /// The prefab for Control Freak input management.
        /// </summary>
        public GameObject controlFreakPrefab = null;

        /// <summary>
        /// The prefab for Control Freak 2 input management.
        /// </summary>
        public InputTouchControllerBridge controlFreak2Prefab = null;

        /// <summary>
        /// The native touch controls for the game.
        /// </summary>
        public GameObject nativeTouchControls = null;

        /// <summary>
        /// The dead zone for Control Freak input detection.
        /// </summary>
        public float controlFreakDeadZone = 0.5f;

        /// <summary>
        /// Indicates whether to force digital input.
        /// </summary>
        public bool forceDigitalInput = true;

        /// <summary>
        /// The button used for confirming actions.
        /// </summary>
        public ButtonPress confirmButton;

        /// <summary>
        /// The button used for canceling actions.
        /// </summary>
        public ButtonPress cancelButton;
    }
}
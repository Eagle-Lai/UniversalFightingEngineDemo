using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the debug options for the game, allowing configuration of various debugging features.
    /// </summary>
    [Serializable]
    public class DebugOptions : ICloneable
    {
        /// <summary>
        /// Indicates whether debug mode is enabled.
        /// </summary>
        public bool debugMode;

        /// <summary>
        /// Indicates whether to emulate network conditions.
        /// </summary>
        public bool emulateNetwork;

        /// <summary>
        /// Indicates whether the training mode debugger is active.
        /// </summary>
        public bool trainingModeDebugger;

        /// <summary>
        /// Indicates whether preloaded objects are used.
        /// </summary>
        public bool preloadedObjects;

        /// <summary>
        /// Toggle for displaying inputs.
        /// </summary>
        public bool inputsToggle;

        /// <summary>
        /// Toggle for network display.
        /// </summary>
        public bool networkToggle;

        /// <summary>
        /// Toggle for recording functionality.
        /// </summary>
        public bool recordToggle;

        /// <summary>
        /// Toggle for hitbox colors display.
        /// </summary>
        public bool hitboxColorsToggle;

        /// <summary>
        /// Indicates whether to display collision mass gizmos.
        /// </summary>
        public bool displayCollisionMassGizmos = false;

        /// <summary>
        /// GameObject for the network debugger.
        /// </summary>
        public GameObject networkDebugger = null;

        /// <summary>
        /// Alignment of the network debug text.
        /// </summary>
        public TextAnchor netDebugTextAlignment;

        /// <summary>
        /// Position of the network debug text.
        /// </summary>
        public Vector2 netDebugTextPosition;

        /// <summary>
        /// Indicates whether to log connection information.
        /// </summary>
        public bool connectionLog = true;

        /// <summary>
        /// Indicates whether to display ping information.
        /// </summary>
        public bool ping = true;

        /// <summary>
        /// Indicates whether to display frame delay information.
        /// </summary>
        public bool frameDelay = true;

        /// <summary>
        /// Indicates whether to display the current local frame.
        /// </summary>
        public bool currentLocalFrame = true;

        /// <summary>
        /// Indicates whether to display the current network frame.
        /// </summary>
        public bool currentNetworkFrame = true;

        /// <summary>
        /// Indicates whether to log rollback information.
        /// </summary>
        public bool rollbackLog = false;

        /// <summary>
        /// Indicates whether to display replay in training mode.
        /// </summary>
        public bool displayReplayInTraining = false;

        /// <summary>
        /// Indicates whether to test the state tracker.
        /// </summary>
        public bool stateTrackerTest = false;

        /// <summary>
        /// Indicates whether to record match tools.
        /// </summary>
        public bool recordMatchTools = false;

        /// <summary>
        /// Indicates whether to playback physics.
        /// </summary>
        public bool playbackPhysics = false;

        /// <summary>
        /// Indicates whether to display inputs for network mode.
        /// </summary>
        public bool displayInputsNetwork = false;

        /// <summary>
        /// Indicates whether to display inputs for versus mode.
        /// </summary>
        public bool displayInputsVersus = false;

        /// <summary>
        /// Indicates whether to display inputs for training mode.
        /// </summary>
        public bool displayInputsTraining = false;

        /// <summary>
        /// Indicates whether to display inputs for story mode.
        /// </summary>
        public bool displayInputsStoryMode = false;

        /// <summary>
        /// Indicates whether to display inputs for challenge mode.
        /// </summary>
        public bool displayInputsChallengeMode = false;

        /// <summary>
        /// Debug information for player 1.
        /// </summary>
        public CharacterDebugInfo p1DebugInfo;

        /// <summary>
        /// Debug information for player 2.
        /// </summary>
        public CharacterDebugInfo p2DebugInfo;

        /// <summary>
        /// Clones the current instance of DebugOptions.
        /// </summary>
        /// <returns>A cloned instance of DebugOptions.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
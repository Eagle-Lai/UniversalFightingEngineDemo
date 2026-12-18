using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the network options for the game, including general settings,
    /// online service configurations, Photon options, particle control settings,
    /// LAN game discovery parameters, and netcode configurations.
    /// </summary>
    [Serializable]
    public class NetworkOptions : ICloneable
    {
        /// <summary>
        /// Indicates whether to force control of animations.
        /// </summary>
        public bool forceAnimationControl;

        /// <summary>
        /// Indicates whether to disable root motion.
        /// </summary>
        public bool disableRootMotion;

        /// <summary>
        /// Indicates whether to disable blending of animations.
        /// </summary>
        public bool disableBlending;

        /// <summary>
        /// Indicates whether to disable rotation blending.
        /// </summary>
        public bool disableRotationBlend;

        /// <summary>
        /// Indicates whether to apply frame delay in offline mode.
        /// </summary>
        public bool applyFrameDelayOffline;

        /// <summary>
        /// The size of the recording buffer.
        /// </summary>
        public int recordingBuffer;

        /// <summary>
        /// The threshold for float desynchronization.
        /// </summary>
        public float floatDesynchronizationThreshold = 0.5f;

        /// <summary>
        /// Indicates whether to log synchronization messages.
        /// </summary>
        public bool logSyncMsg;

        /// <summary>
        /// Indicates whether to record post-rollback data.
        /// </summary>
        public bool postRollbackRecording;

        /// <summary>
        /// Indicates whether player 1 is controlled by AI.
        /// </summary>
        public bool player1AI;

        /// <summary>
        /// Indicates whether player 2 is controlled by AI.
        /// </summary>
        public bool player2AI;

        /// <summary>
        /// Indicates whether to generate a variable log.
        /// </summary>
        public bool generateVariableLog;

        /// <summary>
        /// The file path for text logs.
        /// </summary>
        public string textFilePath;

        /// <summary>
        /// The network service used for online play.
        /// </summary>
        public NetworkService networkService;

        /// <summary>
        /// The GameObject responsible for managing network operations.
        /// </summary>
        public GameObject networkManager;

        /// <summary>
        /// The authentication key for online services.
        /// </summary>
        public string authKey;

        /// <summary>
        /// The array of lobby options available for online play.
        /// </summary>
        public LobbyOptions[] lobbies = new LobbyOptions[] { new LobbyOptions() };

        /// <summary>
        /// The hosting service used for Photon networking.
        /// </summary>
        public PhotonHostingService photonHostingService = PhotonHostingService.PhotonServer;

        /// <summary>
        /// The title ID for PlayFab integration.
        /// </summary>
        public string playFabTitleId;

        /// <summary>
        /// The application ID for Photon.
        /// </summary>
        public string photonApplicationId;

        /// <summary>
        /// Indicates whether to control particle effects.
        /// </summary>
        public bool controlParticles = true;

        /// <summary>
        /// Indicates whether to use a random seed for particle effects.
        /// </summary>
        public bool particleRandomSeed = true;

        /// <summary>
        /// Indicates whether to simulate particle speed.
        /// </summary>
        public bool particleSimulatedSpeed = true;

        /// <summary>
        /// The network address for LAN game discovery.
        /// </summary>
        public string networkAddress = "localhost";

        /// <summary>
        /// The port number for LAN game discovery.
        /// </summary>
        public ushort networkPort = 7777;

        /// <summary>
        /// Indicates whether to allow rollbacks in the network.
        /// </summary>
        public bool allowRollBacks = false;

        /// <summary>
        /// The balancing strategy for network rollbacks.
        /// </summary>
        public NetworkRollbackBalancing rollbackBalancing = NetworkRollbackBalancing.Conservative;

        /// <summary>
        /// The type of frame delay used in the network.
        /// </summary>
        public NetworkFrameDelay frameDelayType = NetworkFrameDelay.Auto;

        /// <summary>
        /// The minimum frame delay allowed.
        /// </summary>
        public int minFrameDelay = 4;

        /// <summary>
        /// The maximum frame delay allowed.
        /// </summary>
        public int maxFrameDelay = 30;

        /// <summary>
        /// The default frame delay used.
        /// </summary>
        public int defaultFrameDelay = 6;

        /// <summary>
        /// The maximum size of the buffer for network messages.
        /// </summary>
        public int maxBufferSize = 30;

        /// <summary>
        /// The maximum number of fast forwards allowed.
        /// </summary>
        public int maxFastForwards = 10;

        /// <summary>
        /// The buffer size for spawning objects in the network.
        /// </summary>
        public int spawnBuffer = 30;

        /// <summary>
        /// Indicates whether UFE trackers are enabled.
        /// </summary>
        public bool ufeTrackers = false;

        /// <summary>
        /// The size of network messages.
        /// </summary>
        public NetworkMessageSize networkMessageSize = NetworkMessageSize.Size32Bits;

        /// <summary>
        /// Indicates whether to only send input changes.
        /// </summary>
        public bool onlySendInputChanges = true;

        /// <summary>
        /// The frequency of input message sending.
        /// </summary>
        public NetworkInputMessageFrequency inputMessageFrequency = NetworkInputMessageFrequency.EveryFrame;

        /// <summary>
        /// The frequency of synchronization message sending.
        /// </summary>
        public NetworkInputMessageFrequency synchronizationMessageFrequency = NetworkInputMessageFrequency.EveryFrame;

        /// <summary>
        /// The action taken during synchronization.
        /// </summary>
        public NetworkSynchronizationAction synchronizationAction = NetworkSynchronizationAction.Disabled;

        /// <summary>
        /// Clones the current instance of NetworkOptions.
        /// </summary>
        /// <returns>A cloned instance of NetworkOptions.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
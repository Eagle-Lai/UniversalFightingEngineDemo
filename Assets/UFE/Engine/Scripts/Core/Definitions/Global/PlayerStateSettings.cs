using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the settings for a player's state in the game.
    /// </summary>
    [Serializable]
    public class PlayerStateSettings : ICloneable
    {
        /// <summary>
        /// The character associated with this player state.
        /// </summary>
        public UFE3D.CharacterInfo character;

        /// <summary>
        /// Indicates whether to override the spawn position.
        /// </summary>
        public bool overrideSpawnPosition;

        /// <summary>
        /// The spawn position of the player.
        /// </summary>
        public FPVector spawnPosition;

        /// <summary>
        /// Information about the player's life meter.
        /// </summary>
        public MeterInfo lifeInfo = new();

        /// <summary>
        /// Toggle for gauge settings in the editor.
        /// </summary>
        [HideInInspector] public bool gaugeSettingsToggle;

        /// <summary>
        /// Array of gauge information for the player.
        /// </summary>
        public GaugeInfo[] gaugeInfos = new GaugeInfo[0];

        /// <summary>
        /// The input source for the player controller.
        /// </summary>
        public CharacterInputSource playerController;

        /// <summary>
        /// Simple AI behavior settings for the player.
        /// </summary>
        public SimpleAIBehaviour simpleAI;

#if !UFE_LITE
        /// <summary>
        /// Fuzzy AI settings for the player.
        /// </summary>
        public AIInfo fuzzyAI;
#endif

        /// <summary>
        /// Toggle for editor settings.
        /// </summary>
        [HideInInspector] public bool editorToggle;

        /// <summary>
        /// Creates a clone of the current PlayerStateSettings instance.
        /// </summary>
        /// <returns>A cloned instance of PlayerStateSettings.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
using System;

namespace UFE3D
{

    /// <summary>
    /// Represents the options for the training mode, including time control and player settings.
    /// </summary>
    [System.Serializable]
    public class TrainingModeOptions : ICloneable
    {
        /// <summary>
        /// Indicates whether time is frozen during training.
        /// </summary>
        public bool freezeTime;

        /// <summary>
        /// Settings for player 1 in training mode.
        /// </summary>
        public PlayerStateSettings p1Settings = new PlayerStateSettings();

        /// <summary>
        /// Settings for player 2 in training mode.
        /// </summary>
        public PlayerStateSettings p2Settings = new PlayerStateSettings();

        /// <summary>
        /// Creates a clone of the current TrainingModeOptions instance.
        /// </summary>
        /// <returns>A new instance of TrainingModeOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
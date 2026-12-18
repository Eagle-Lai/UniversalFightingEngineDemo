using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the options for AI behavior in the game.
    /// </summary>
    [Serializable]
    public class AIOptions : ICloneable
    {
        /// <summary>
        /// The AI engine to be used.
        /// </summary>
        public AIEngine engine;

        /// <summary>
        /// Indicates if the AI should attack when the enemy is down.
        /// </summary>
        public bool attackWhenEnemyIsDown = false;

        /// <summary>
        /// Indicates if the AI should move when the enemy is down.
        /// </summary>
        public bool moveWhenEnemyIsDown = false;

        /// <summary>
        /// The frequency of input for the AI.
        /// </summary>
        public float inputFrequency = .3f;

        /// <summary>
        /// A toggle for AI behavior.
        /// </summary>
        public bool behaviourToggle;

        /// <summary>
        /// The distance behaviors for the AI.
        /// </summary>
        public AIDistanceBehaviour[] distanceBehaviour = new AIDistanceBehaviour[0];

        /// <summary>
        /// Indicates if multi-core support is enabled for the fuzzy AI engine.
        /// </summary>
        public bool multiCoreSupport = true;

        /// <summary>
        /// Indicates if the AI should maintain persistent behavior.
        /// </summary>
        public bool persistentBehavior = false;

        /// <summary>
        /// A toggle for AI difficulty settings.
        /// </summary>
        public bool difficultyToggle;

        /// <summary>
        /// The difficulty settings for the AI.
        /// </summary>
        public AIDifficultySettings[] difficultySettings = new AIDifficultySettings[0];

        /// <summary>
        /// The currently selected difficulty level for the AI.
        /// </summary>
        [HideInInspector] public AIDifficultyLevel selectedDifficultyLevel = AIDifficultyLevel.Normal;

        /// <summary>
        /// The currently selected difficulty settings for the AI.
        /// </summary>
        [HideInInspector] public AIDifficultySettings selectedDifficulty;

        /// <summary>
        /// Clones the current AIOptions instance.
        /// </summary>
        /// <returns>A cloned instance of AIOptions.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
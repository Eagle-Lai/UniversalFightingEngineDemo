using System;

namespace UFE3D
{
    [System.Serializable]
    public class AIDifficultySettings : ICloneable
    {
        /// <summary>
        /// Represents the settings for AI difficulty levels, including various parameters
        /// that can be adjusted to modify AI behavior in the game.
        /// </summary>
        public AIDifficultyLevel difficultyLevel;
        /// <summary>
        /// Indicates whether to override the default time between AI decisions.
        /// </summary>
        public bool overrideTimeBetweenDecisions;
        /// <summary>
        /// The time interval between AI decisions, in seconds.
        /// </summary>
        public float timeBetweenDecisions = 0;
        /// <summary>
        /// Indicates whether to override the default time between AI actions.
        /// </summary>
        public bool overrideTimeBetweenActions;
        /// <summary>
        /// The time interval between AI actions, in seconds.
        /// </summary>
        public float timeBetweenActions = 0.05f;
        /// <summary>
        /// Indicates whether to override the default aggressiveness level of the AI.
        /// </summary>
        public bool overrideAggressiveness;
        /// <summary>
        /// The aggressiveness level of the AI, ranging from 0.0 (passive) to 1.0 (aggressive).
        /// </summary>
        public float aggressiveness = 0.5f;
        /// <summary>
        /// Indicates whether to override the default rule compliance of the AI.
        /// </summary>
        public bool overrideRuleCompliance;
        /// <summary>
        /// The compliance level of the AI with the game rules, ranging from 0.0 (non-compliant) to 1.0 (fully compliant).
        /// </summary>
        public float ruleCompliance = .9f;
        /// <summary>
        /// Indicates whether to override the default combo efficiency of the AI.
        /// </summary>
        public bool overrideComboEfficiency;
        /// <summary>
        /// The efficiency of the AI in executing combos, where 1.0 represents perfect efficiency.
        /// </summary>
        public float comboEfficiency = 1f;
        /// <summary>
        /// The initial behavior of the AI when it starts, defining its strategy.
        /// </summary>
        public AIBehavior startupBehavior;

        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
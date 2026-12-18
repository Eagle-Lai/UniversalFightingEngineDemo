using System;

namespace UFE3D
{
    /// <summary>
    /// Represents the behavior of an AI character based on distance from the opponent.
    /// </summary>
    [System.Serializable]
    public class AIDistanceBehaviour : ICloneable
    {
        /// <summary>
        /// The distance characteristics of the character.
        /// </summary>
        public CharacterDistance characterDistance;

        /// <summary>
        /// The beginning of the proximity range for AI behavior.
        /// </summary>
        public int proximityRangeBegins = 0;

        /// <summary>
        /// The end of the proximity range for AI behavior.
        /// </summary>
        public int proximityRangeEnds = 100;

        /// <summary>
        /// The probability of the AI moving forward.
        /// </summary>
        public float movingForwardProbability = .5f;

        /// <summary>
        /// The probability of the AI moving backward.
        /// </summary>
        public float movingBackProbability = .5f;

        /// <summary>
        /// The probability of the AI jumping.
        /// </summary>
        public float jumpingProbability = .5f;

        /// <summary>
        /// The probability of the AI crouching.
        /// </summary>
        public float crouchProbability = .5f;

        /// <summary>
        /// The probability of the AI attacking.
        /// </summary>
        public float attackProbability = .5f;

        /// <summary>
        /// Creates a clone of the current AIDistanceBehaviour instance.
        /// </summary>
        /// <returns>A new instance of AIDistanceBehaviour that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
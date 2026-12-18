using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents a set of instructions for AI behavior in the game.
    /// </summary>
    [System.Serializable]
    public class AIInstructionsSet : ICloneable
    {
        /// <summary>
        /// The UFE3D.AIInfo containing AI information.
        /// </summary>
        public UFE3D.AIInfo aiInfo;

        /// <summary>
        /// The behavior of the AI.
        /// </summary>
        public AIBehavior behavior;

        /// <summary>
        /// Creates a clone of the current AIInstructionsSet instance.
        /// </summary>
        /// <returns>A new instance of AIInstructionsSet that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
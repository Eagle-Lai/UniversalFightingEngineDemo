using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the options for counter hit mechanics in the game.
    /// </summary>
    [Serializable]
    public class CounterHitOptions : ICloneable
    {
        /// <summary>
        /// Indicates if startup frames are considered for counter hits.
        /// </summary>
        public bool startUpFrames = true;

        /// <summary>
        /// Indicates if active frames are considered for counter hits.
        /// </summary>
        public bool activeFrames = false;

        /// <summary>
        /// Indicates if recovery frames are considered for counter hits.
        /// </summary>
        public bool recoveryFrames = false;

        /// <summary>
        /// Multiplier for the damage dealt during a counter hit.
        /// </summary>
        public Fix64 _damageMultiplier = 1;

        /// <summary>
        /// Multiplier for the hit stun duration during a counter hit.
        /// </summary>
        public Fix64 _hitStunMultiplier = 1;

        /// <summary>
        /// Sound effect played during a counter hit.
        /// </summary>
        public AudioClip sound;

        /// <summary>
        /// Creates a clone of the current CounterHitOptions instance.
        /// </summary>
        /// <returns>A new instance of CounterHitOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
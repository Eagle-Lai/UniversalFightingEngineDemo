using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents a sound effect with associated properties for casting frames and audio clips.
    /// Implements the ICloneable interface to allow cloning of sound effect instances.
    /// </summary>
    [Serializable]
    public class SoundEffect : ICloneable
    {
        /// <summary>
        /// The frame at which the sound effect is cast.
        /// </summary>
        public int castingFrame;

        /// <summary>
        /// An array of audio clips associated with the sound effect.
        /// </summary>
        public AudioClip[] sounds = new AudioClip[0];

        /// <summary>
        /// A toggle to enable or disable sound effects.
        /// </summary>
        [HideInInspector] public bool soundEffectsToggle;

        #region trackable definitions

        /// <summary>
        /// Indicates whether the sound effect has been cast.
        /// </summary>
        public bool casted { get; set; }

        #endregion

        /// <summary>
        /// Creates a clone of the current sound effect instance.
        /// </summary>
        /// <returns>A new instance of SoundEffect that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
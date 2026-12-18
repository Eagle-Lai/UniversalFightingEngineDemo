using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents a combo announcer that holds audio and hit count information.
    /// </summary>
    [System.Serializable]
    public class ComboAnnouncer : ICloneable
    {
        /// <summary>
        /// The audio clip to be played for the combo.
        /// </summary>
        public AudioClip audio;

        /// <summary>
        /// The number of hits in the combo.
        /// </summary>
        public int hits;

        /// <summary>
        /// Creates a clone of the current ComboAnnouncer instance.
        /// </summary>
        /// <returns>A new instance of ComboAnnouncer that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
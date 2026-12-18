using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the layer order of the character if they are 2D.
    /// Contains information about the casting frame and the value associated with the sorting layer.
    /// </summary>
    [Serializable]
    public class MoveSortOrder : ICloneable
    {
        /// <summary>
        /// The frame at which the move starts casting.
        /// </summary>
        public int castingFrame;

        /// <summary>
        /// The value representing the sort layer the character will be moved to.
        /// </summary>
        public int value;

        /// <summary>
        /// A toggle for editor visibility in the Unity Inspector.
        /// </summary>
        [HideInInspector] public bool editorToggle = false;

        /// <summary>
        /// Creates a clone of the current MoveSortOrder instance.
        /// </summary>
        /// <returns>A new instance of MoveSortOrder that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
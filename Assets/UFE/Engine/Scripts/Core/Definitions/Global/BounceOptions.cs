using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the options for bounce behavior in the game.
    /// </summary>
    [System.Serializable]
    public class BounceOptions : ICloneable
    {
        /// <summary>
        /// The force applied during a bounce.
        /// </summary>
        public Sizes bounceForce;

        /// <summary>
        /// The prefab used for the bounce effect.
        /// </summary>
        public GameObject bouncePrefab;

        /// <summary>
        /// The time after which the bounce effect will be destroyed.
        /// </summary>
        public float bounceKillTime = 2;

        /// <summary>
        /// The minimum force required for a bounce.
        /// </summary>
        public Fix64 _minimumBounceForce;

        /// <summary>
        /// The maximum number of bounces allowed.
        /// </summary>
        public int _maximumBounces = 3;

        /// <summary>
        /// Indicates whether the bounce should be sticky.
        /// </summary>
        public bool sticky = false;

        /// <summary>
        /// Indicates whether hit boxes should bounce.
        /// </summary>
        public bool bounceHitBoxes = true;

        /// <summary>
        /// Indicates whether the camera should shake on bounce.
        /// </summary>
        public bool shakeCamOnBounce = true;

        /// <summary>
        /// The density of the shake effect.
        /// </summary>
        public Fix64 _shakeDensity;

        /// <summary>
        /// The sound played during a bounce.
        /// </summary>
        public AudioClip bounceSound;

        /// <summary>
        /// A toggle for editor-specific features.
        /// </summary>
        [HideInInspector] public bool editorToggle = false;

        /// <summary>
        /// Creates a clone of the current BounceOptions instance.
        /// </summary>
        /// <returns>A new instance of BounceOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
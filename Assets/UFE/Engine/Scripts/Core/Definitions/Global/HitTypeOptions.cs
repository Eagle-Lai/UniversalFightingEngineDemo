using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents options for hit types in the game, including visual and audio effects.
    /// </summary>
    [System.Serializable]
    public class HitTypeOptions : ICloneable
    {
        /// <summary>
        /// The particle effect to be displayed on hit.
        /// </summary>
        public GameObject hitParticle;

        /// <summary>
        /// The duration before the hit effect is destroyed.
        /// </summary>
        public float killTime;

        /// <summary>
        /// The sound effect to be played on hit.
        /// </summary>
        public AudioClip hitSound;

        /// <summary>
        /// The point at which the hit effect spawns.
        /// </summary>
        public HitEffectSpawnPoint spawnPoint = HitEffectSpawnPoint.StrokeHitBox;

        /// <summary>
        /// The time during which the hit effect freezes the game.
        /// </summary>
        public Fix64 _freezingTime;

        /// <summary>
        /// The speed of the animation for the hit effect.
        /// </summary>
        public Fix64 _animationSpeed = .1;

        /// <summary>
        /// Indicates whether the hit should automatically stop the character's movement.
        /// </summary>
        public bool autoHitStop = true;

        /// <summary>
        /// Indicates whether the hit effect should stick to the target.
        /// </summary>
        public bool sticky = false;

        /// <summary>
        /// The duration of the hit stop effect.
        /// </summary>
        public Fix64 _hitStop = .1;

        /// <summary>
        /// Indicates whether the hit effect should mirror on the second player side.
        /// </summary>
        public bool mirrorOn2PSide = false;

        /// <summary>
        /// Indicates whether the character should shake upon being hit.
        /// </summary>
        public bool shakeCharacterOnHit = true;

        /// <summary>
        /// Indicates whether the camera should shake upon a hit.
        /// </summary>
        public bool shakeCameraOnHit = true;

        /// <summary>
        /// The density of the character shake effect.
        /// </summary>
        public Fix64 _shakeDensity = .8;

        /// <summary>
        /// The density of the camera shake effect.
        /// </summary>
        public Fix64 _shakeCameraDensity = .8;

        /// <summary>
        /// A toggle for editor-specific features.
        /// </summary>
        public bool editorToggle;

        /// <summary>
        /// Creates a clone of the current HitTypeOptions instance.
        /// </summary>
        /// <returns>A new instance of HitTypeOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
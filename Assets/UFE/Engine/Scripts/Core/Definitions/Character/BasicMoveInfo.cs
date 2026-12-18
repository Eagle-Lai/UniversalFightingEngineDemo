using FPLibrary;
using System;
using UnityEngine;
using UnityEngine.Serialization;

namespace UFE3D
{
    /// <summary>
    /// Represents the basic movement information for a character in the game.
    /// This class contains various properties related to animations, movement settings,
    /// sound effects, and particle effects for character actions.
    /// </summary>
    [Serializable]
    public class BasicMoveInfo : ICloneable
    {
        /// <summary>
        /// Array of serialized animation data for the character's movements.
        /// </summary>
        [FormerlySerializedAs("animMap")] public SerializedAnimationData[] animData = new SerializedAnimationData[9];

        /// <summary>
        /// Speed of the animation.
        /// </summary>
        public Fix64 _animationSpeed = 1;

        /// <summary>
        /// The wrap mode for the animation.
        /// </summary>
        public WrapMode wrapMode;

        /// <summary>
        /// Move information associated with the character's movement.
        /// </summary>
        public UFE3D.MoveInfo moveInfo;

        /// <summary>
        /// Indicates whether to use a move file for this character.
        /// </summary>
        public bool useMoveFile = false;

        /// <summary>
        /// Automatically adjusts the speed of the movement.
        /// </summary>
        public bool autoSpeed = true;

        /// <summary>
        /// Interval for resting clips in the animation.
        /// </summary>
        public Fix64 _restingClipInterval = 6;

        /// <summary>
        /// Indicates whether to override blending in for the animation.
        /// </summary>
        public bool overrideBlendingIn = false;

        /// <summary>
        /// Indicates whether to override blending out for the animation.
        /// </summary>
        public bool overrideBlendingOut = false;

        /// <summary>
        /// Blending in time for the animation.
        /// </summary>
        public Fix64 _blendingIn = 0;

        /// <summary>
        /// Blending out time for the animation.
        /// </summary>
        public Fix64 _blendingOut = 0;

        /// <summary>
        /// Indicates whether the character is invincible during this move.
        /// </summary>
        public bool invincible;

        /// <summary>
        /// Indicates whether to disable head look for the character.
        /// </summary>
        public bool disableHeadLook;

        /// <summary>
        /// Indicates whether to apply root motion to the character.
        /// </summary>
        public bool applyRootMotion;

        /// <summary>
        /// Locks the character's motion along the X-axis.
        /// </summary>
        public bool lockXMotion = false;

        /// <summary>
        /// Locks the character's motion along the Y-axis.
        /// </summary>
        public bool lockYMotion = false;

        /// <summary>
        /// Locks the character's motion along the Z-axis.
        /// </summary>
        public bool lockZMotion = false;

        /// <summary>
        /// Indicates whether to loop the downward clip of the animation.
        /// </summary>
        public bool loopDownClip;

        /// <summary>
        /// Array of sound effects associated with the character's movements.
        /// </summary>
        public AudioClip[] soundEffects = new AudioClip[0];

        /// <summary>
        /// Indicates whether the sound effects should play continuously.
        /// </summary>
        public bool continuousSound;

        /// <summary>
        /// Particle effect associated with the character's movements.
        /// </summary>
        public ParticleInfo particleEffect = new ParticleInfo();

        /// <summary>
        /// Reference to the basic move.
        /// </summary>
        public BasicMoveReference reference;

        /// <summary>
        /// Toggle for the editor to show/hide certain properties.
        /// </summary>
        [HideInInspector] public bool editorToggle;

        /// <summary>
        /// Toggle for the editor to show/hide sound effects properties.
        /// </summary>
        [HideInInspector] public bool soundEffectsToggle;

        /// <summary>
        /// Clones the current instance of BasicMoveInfo.
        /// </summary>
        /// <returns>A cloned instance of BasicMoveInfo.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
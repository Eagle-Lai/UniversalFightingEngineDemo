using System;

namespace UFE3D
{
    /// <summary>
    /// Represents a particle effect associated with a move in the game.
    /// </summary>
    [Serializable]
    public class MoveParticleEffect : ICloneable
    {
        /// <summary>
        /// The frame at which the particle effect is cast.
        /// </summary>
        public int castingFrame;

        /// <summary>
        /// The particle effect information.
        /// </summary>
        public ParticleInfo particleEffect;

        #region trackable definitions

        /// <summary>
        /// Indicates whether the particle effect has been cast.
        /// </summary>
        public bool casted { get; set; }

        #endregion

        /// <summary>
        /// Creates a clone of the current MoveParticleEffect instance.
        /// </summary>
        /// <returns>A new instance of MoveParticleEffect that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
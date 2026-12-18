using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents a hurt box in the game, which defines a specific area that can be hit by attacks.
    /// </summary>
    [Serializable]
    public class HurtBox : ICloneable
    {
        #region trackable definitions

        /// <summary>
        /// The body part associated with this hurt box.
        /// </summary>
        public BodyPart bodyPart;

        /// <summary>
        /// Indicates whether to use the render bounds for this hurt box.
        /// </summary>
        public bool useRenderBounds;

        /// <summary>
        /// The index of the hit box definition this hurt box is associated with.
        /// </summary>
        public int hitBoxDefinitionIndex;

        /// <summary>
        /// The offset position of the hurt box.
        /// </summary>
        public FPVector _offSet;

        /// <summary>
        /// Indicates whether to invert the offset for the right side.
        /// </summary>
        public bool invertOffSetRightSide = true;

        /// <summary>
        /// The radius of the hurt box.
        /// </summary>
        public Fix64 _radius = .5;

        /// <summary>
        /// The rectangular area defined by the hurt box.
        /// </summary>
        public FPRect _rect = new FPRect();

        /// <summary>
        /// The shape of the hurt box.
        /// </summary>
        public HitBoxShape shape;

        /// <summary>
        /// The type of the hurt box, which can be physical or other types.
        /// </summary>
        public HurtBoxType type = HurtBoxType.physical;

        /// <summary>
        /// The position of the hurt box in the game world.
        /// </summary>
        public FPVector position { get; set; }

        /// <summary>
        /// The renderer bounds of the hurt box.
        /// </summary>
        public Rect rendererBounds { get; set; }

        #endregion

        /// <summary>
        /// Creates a clone of the current HurtBox instance.
        /// </summary>
        /// <returns>A new instance of HurtBox that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
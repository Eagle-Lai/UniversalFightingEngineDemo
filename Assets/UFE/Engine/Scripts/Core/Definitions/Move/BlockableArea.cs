using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Enum representing the different states of blockable active frames.
    /// </summary>
    public enum BlockableActiveFrames
    {
        Custom,
        BetweenActiveFrames,
        EntireMove,
        Disabled
    }

    /// <summary>
    /// Enum representing the types of blockable areas.
    /// </summary>
    public enum BlockableAreaType
    {
        Custom,
        Distance
    }

    /// <summary>
    /// Class representing a blockable area with various properties.
    /// Implements ICloneable for cloning functionality.
    /// </summary>
    [Serializable]
    public class BlockArea : ICloneable
    {
        /// <summary>
        /// The active frames during which the blockable area is effective.
        /// </summary>
        public BlockableActiveFrames blockableActiveFrames;

        /// <summary>
        /// The type of blockable area (custom or distance).
        /// </summary>
        public BlockableAreaType blockableAreaType;

        /// <summary>
        /// The frame at which the active block begins.
        /// </summary>
        public int activeFramesBegin;

        /// <summary>
        /// The frame at which the active block ends.
        /// </summary>
        public int activeFramesEnds;

        /// <summary>
        /// The distance in front of the character for the blockable area.
        /// </summary>
        public Fix64 frontDistance = 10;

        /// <summary>
        /// The distance behind the character for the blockable area.
        /// </summary>
        public Fix64 backDistance = 0;

        /// <summary>
        /// The body part associated with the blockable area.
        /// </summary>
        public BodyPart bodyPart;

        /// <summary>
        /// The index of the hit box definition.
        /// </summary>
        public int hitBoxDefinitionIndex;

        /// <summary>
        /// The shape of the hit box.
        /// </summary>
        public HitBoxShape shape;

        /// <summary>
        /// The rectangular area of the blockable zone.
        /// </summary>
        public Rect rect = new Rect(0, 0, 4, 4);

        /// <summary>
        /// The fixed-point rectangle representation of the blockable area.
        /// </summary>
        public FPRect _rect = new FPRect();

        /// <summary>
        /// Indicates whether to follow the X bounds.
        /// </summary>
        public bool followXBounds;

        /// <summary>
        /// Indicates whether to follow the Y bounds.
        /// </summary>
        public bool followYBounds;

        /// <summary>
        /// The radius of the blockable area.
        /// </summary>
        public Fix64 _radius = .5;

        /// <summary>
        /// The offset for the blockable area.
        /// </summary>
        public FPVector _offSet;

        /// <summary>
        /// Indicates whether to invert the offset on the right side.
        /// </summary>
        public bool invertOffSetRightSide = true;

        /// <summary>
        /// The minimum point of the cuboid representing the blockable area.
        /// </summary>
        public FPVector cuboidMin;

        /// <summary>
        /// The maximum point of the cuboid representing the blockable area.
        /// </summary>
        public FPVector cuboidMax;

        /// <summary>
        /// The current position of the blockable area.
        /// </summary>
        [HideInInspector] public FPVector position;

        /// <summary>
        /// The previous position of the blockable area.
        /// </summary>
        [HideInInspector] public FPVector prevPosition;

        /// <summary>
        /// Clones the current instance of BlockArea.
        /// </summary>
        /// <returns>A cloned instance of BlockArea.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
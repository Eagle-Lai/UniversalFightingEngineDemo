using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents a custom hitbox with properties for name, active frames, shape, collision type, and hitbox type.
    /// </summary>
    [Serializable]
    public class CustomHitBox : ICloneable
    {
        /// <summary>
        /// The name of the hitbox.
        /// </summary>
        public string name = "New Hitbox";

        /// <summary>
        /// An array of frames during which the hitbox is active.
        /// </summary>
        public FrameDefinition[] activeFrames = new FrameDefinition[0];

        /// <summary>
        /// The shape of the hitbox.
        /// </summary>
        public HitBoxShape shape;

        /// <summary>
        /// The type of collision for the hitbox.
        /// </summary>
        public CollisionType collisionType;

        /// <summary>
        /// The type of the hitbox.
        /// </summary>
        public HitBoxType hitBoxType;

        /// <summary>
        /// Clones the current instance of the CustomHitBox.
        /// </summary>
        /// <returns>A cloned instance of the CustomHitBox.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }

    /// <summary>
    /// Defines the properties of a frame for a hitbox, including its active state, position, dimensions, and range.
    /// </summary>
    [System.Serializable]
    public class FrameDefinition : ICloneable
    {
        /// <summary>
        /// Indicates whether the frame is active.
        /// </summary>
        public bool active;

        /// <summary>
        /// The position of the hitbox in the frame.
        /// </summary>
        public FPVector position;

        /// <summary>
        /// The width of the hitbox in the frame.
        /// </summary>
        public Fix64 cubeWidth = .5;

        /// <summary>
        /// The height of the hitbox in the frame.
        /// </summary>
        public Fix64 cubeHeight = .5;

        /// <summary>
        /// The radius of the hitbox in the frame.
        /// </summary>
        public Fix64 radius = .5;

        /// <summary>
        /// The range of the hitbox in the frame.
        /// </summary>
        public int range;

        /// <summary>
        /// Clones the current instance of the FrameDefinition.
        /// </summary>
        /// <returns>A cloned instance of the FrameDefinition.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }

    /// <summary>
    /// Holds information about custom hitboxes for a character, including animation clip, speed, and preview settings.
    /// </summary>
    public class CustomHitBoxesInfo : GameConfig.ConfigRecord
    {
        /// <summary>
        /// The animation clip associated with the hitboxes.
        /// </summary>
        public AnimationClip clip;

        /// <summary>
        /// The speed of the hitboxes.
        /// </summary>
        public Fix64 speed = 1;

        /// <summary>
        /// The type of storage for the preview.
        /// </summary>
        public PrefabStorageType previewStorage;

        /// <summary>
        /// The GameObject used for character preview.
        /// </summary>
        public GameObject characterPreview;

        /// <summary>
        /// The resource path for the preview.
        /// </summary>
        public string previewResourcePath;

        /// <summary>
        /// The total number of frames for the hitboxes.
        /// </summary>
        public int totalFrames = 1;

        /// <summary>
        /// An array of custom hitboxes associated with this info.
        /// </summary>
        public CustomHitBox[] customHitBoxes = new CustomHitBox[0];
    }
}
using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents a cinematic camera with various properties and settings for animation and positioning.
    /// </summary>
    [Serializable]
    public class CinematicCamera : ICloneable
    {
        /// <summary>
        /// The type of cinematic camera.
        /// </summary>
        public CinematicType cinematicType = CinematicType.CameraEditor;

        /// <summary>
        /// The prefab associated with the cinematic camera.
        /// </summary>
        public GameObject prefab;

        /// <summary>
        /// The animation clip for the camera.
        /// </summary>
        public AnimationClip animationClip;

        /// <summary>
        /// Speed of the camera animation.
        /// </summary>
        public float camAnimationSpeed = 1;

        /// <summary>
        /// The state of the animation.
        /// </summary>
        public string animationState = "cam";

        /// <summary>
        /// Speed at which the camera blends between states.
        /// </summary>
        public float blendSpeed = 100;

        /// <summary>
        /// The position of the game object.
        /// </summary>
        public Vector3 gameObjectPosition;

        /// <summary>
        /// The position of the camera.
        /// </summary>
        public Vector3 position;

        /// <summary>
        /// The rotation of the camera.
        /// </summary>
        public Vector3 rotation;

        /// <summary>
        /// The field of view of the camera.
        /// </summary>
        public float fieldOfView;

        /// <summary>
        /// Speed of the camera movement.
        /// </summary>
        public float camSpeed = 2;

        /// <summary>
        /// Duration of the cinematic effect.
        /// </summary>
        public Fix64 _duration = 1;

        /// <summary>
        /// The frame at which casting occurs.
        /// </summary>
        public int castingFrame;

        /// <summary>
        /// Indicates whether to freeze physics during the cinematic.
        /// </summary>
        public bool freezePhysics;

        /// <summary>
        /// Animation speed for the current object.
        /// </summary>
        public Fix64 _myAnimationSpeed = 100;

        /// <summary>
        /// Animation speed for the opponent object.
        /// </summary>
        public Fix64 _opAnimationSpeed = 100;

        /// <summary>
        /// Indicates whether to invert the camera on the right side.
        /// </summary>
        public bool invertOnRightSide = true;

        /// <summary>
        /// Toggle for previewing the cinematic.
        /// </summary>
        public bool previewToggle;

        /// <summary>
        /// Array of keyframes for the camera's animation.
        /// </summary>
        public CameraKeyFrame[] keyFrames = new CameraKeyFrame[0];

        /// <summary>
        /// Toggle for displaying keyframes in the editor.
        /// </summary>
        [HideInInspector] public bool keyFramesToggle = false;

        #region trackable definitions
        /// <summary>
        /// Indicates whether the camera has been casted.
        /// </summary>
        public bool casted { get; set; }

        /// <summary>
        /// Indicates whether the cinematic is over.
        /// </summary>
        public bool over { get; set; }

        /// <summary>
        /// The current time of the cinematic.
        /// </summary>
        public Fix64 time { get; set; }
        #endregion

        /// <summary>
        /// Clones the current instance of the CinematicCamera.
        /// </summary>
        /// <returns>A cloned instance of the CinematicCamera.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }

    /// <summary>
    /// Represents a keyframe for the camera's animation with position, rotation, and field of view.
    /// Implements ICloneable to allow cloning of keyframe instances.
    /// </summary>
    [Serializable]
    public class CameraKeyFrame : ICloneable
    {
        /// <summary>
        /// The position of the camera at this keyframe.
        /// </summary>
        public Vector3 position;

        /// <summary>
        /// The rotation of the camera at this keyframe.
        /// </summary>
        public Vector3 rotation;

        /// <summary>
        /// The field of view of the camera at this keyframe.
        /// </summary>
        public float fieldOfView;

        /// <summary>
        /// The time at which this keyframe occurs.
        /// </summary>
        public float time;

        /// <summary>
        /// Clones the current instance of the CameraKeyFrame.
        /// </summary>
        /// <returns>A cloned instance of the CameraKeyFrame.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the options for camera configuration in the game.
    /// </summary>
    [Serializable]
    public class CameraOptions : ICloneable
    {
        /// <summary>
        /// The initial distance of the camera from the target.
        /// </summary>
        public Vector3 initialDistance;

        /// <summary>
        /// The initial rotation of the camera.
        /// </summary>
        public Vector3 initialRotation;

        /// <summary>
        /// Indicates whether the camera should look at the target.
        /// </summary>
        public bool enableLookAt;

        /// <summary>
        /// The angle for dolly movement.
        /// </summary>
        public float dollyAngle;

        /// <summary>
        /// The distance of the camera in 3D space.
        /// </summary>
        public float distance3d;

        /// <summary>
        /// The height of the camera in 3D space.
        /// </summary>
        public float height3d;

        /// <summary>
        /// Indicates whether to stabilize the dolly movement.
        /// </summary>
        public bool stabilizeDolly = true;

        /// <summary>
        /// Indicates whether zooming is enabled.
        /// </summary>
        public bool enableZoom = true;

        /// <summary>
        /// Indicates whether the camera should follow characters.
        /// </summary>
        public bool followCharacters = true;

        /// <summary>
        /// The initial field of view of the camera.
        /// </summary>
        public float initialFieldOfView;

        /// <summary>
        /// The vertical priority setting for the camera.
        /// </summary>
        public VerticalPriority verticalPriority;

        /// <summary>
        /// The threshold for vertical movement.
        /// </summary>
        public float verticalThreshold;

        /// <summary>
        /// The speed of camera movement.
        /// </summary>
        public float movementSpeed = 15;

        /// <summary>
        /// The minimum zoom level of the camera.
        /// </summary>
        public float minZoom = 38;

        /// <summary>
        /// The maximum zoom level of the camera.
        /// </summary>
        public float maxZoom = 54;

        /// <summary>
        /// The maximum distance the camera can be from the target.
        /// </summary>
        public Fix64 _maxDistance = 22;

        /// <summary>
        /// The speed of camera rotation.
        /// </summary>
        public float rotationSpeed = 20;

        /// <summary>
        /// The left boundary for camera movement.
        /// </summary>
        public float leftBoundary = -33;

        /// <summary>
        /// The right boundary for camera movement.
        /// </summary>
        public float rightBoundary = 33;

        /// <summary>
        /// The offset for camera rotation.
        /// </summary>
        public Vector3 rotationOffSet = new Vector3(0, 4, 0);

        /// <summary>
        /// The motion sensor for the camera.
        /// </summary>
        public MotionSensor motionSensor;

        /// <summary>
        /// The sensitivity of the motion sensor.
        /// </summary>
        public float motionSensibility = 1;

        /// <summary>
        /// Creates a clone of the current CameraOptions instance.
        /// </summary>
        /// <returns>A cloned instance of CameraOptions.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
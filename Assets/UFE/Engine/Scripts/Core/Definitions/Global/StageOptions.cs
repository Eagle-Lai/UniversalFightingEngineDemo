using FPLibrary;
using System;
using UnityEngine;
using UnityEngine.Serialization;

namespace UFE3D
{
    /// <summary>
    /// Represents the options for a stage in the game, including its name, loading method, path, 
    /// visual representation, audio, and physical properties.
    /// </summary>
    [Serializable]
    public class StageOptions : ICloneable
    {
        /// <summary>
        /// The name of the stage.
        /// </summary>
        public string stageName;

        /// <summary>
        /// The method used to load the stage prefab.
        /// </summary>
        public PrefabStorageType stageLoadingMethod;

        /// <summary>
        /// The path to the stage assets.
        /// </summary>
        public string stagePath;

        /// <summary>
        /// The screenshot of the stage.
        /// </summary>
        public Texture2D screenshot;

        /// <summary>
        /// The prefab associated with the stage.
        /// </summary>
        public GameObject prefab;

        /// <summary>
        /// The background music for the stage.
        /// </summary>
        public AudioClip music;

        /// <summary>
        /// The ground friction value for the stage.
        /// </summary>
        [FormerlySerializedAs("_groundFriction")] public Fix64 groundFriction = 100;

        /// <summary>
        /// The left boundary limit of the stage.
        /// </summary>
        [FormerlySerializedAs("_leftBoundary")] public Fix64 leftBoundary = -38;

        /// <summary>
        /// The right boundary limit of the stage.
        /// </summary>
        [FormerlySerializedAs("_rightBoundary")] public Fix64 rightBoundary = 38;

        /// <summary>
        /// The position of the stage in the game world.
        /// </summary>
        public FPVector position;

        /// <summary>
        /// The rotation of the stage in the game world.
        /// </summary>
        public FPVector rotation;

        /// <summary>
        /// The scale of the stage in the game world.
        /// </summary>
        public FPVector scale = new(1, 1, 1);

        /// <summary>
        /// Creates a clone of the current StageOptions instance.
        /// </summary>
        /// <returns>A new instance of StageOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
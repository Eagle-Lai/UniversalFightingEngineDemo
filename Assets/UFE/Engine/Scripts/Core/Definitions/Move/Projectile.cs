using FPLibrary;
using System;
using UnityEngine;
using UnityEngine.Serialization;

namespace UFE3D
{
    /// <summary>
    /// Represents a projectile in the game, including its properties and behaviors.
    /// </summary>
    [System.Serializable]
    public class Projectile : ICloneable
    {
        /// <summary>
        /// The frame at which the projectile starts casting.
        /// </summary>
        public int castingFrame = 1;

        /// <summary>
        /// The prefab used for the projectile.
        /// </summary>
        public GameObject projectilePrefab;

        /// <summary>
        /// The prefab used for the impact effect.
        /// </summary>
        public GameObject impactPrefab;

        /// <summary>
        /// Duration of the impact prefab's visibility.
        /// </summary>
        public float impactPrefabDuration = 1;

        /// <summary>
        /// The body part associated with the projectile.
        /// </summary>
        public BodyPart bodyPart;

        /// <summary>
        /// Index for the hit box definition.
        /// </summary>
        public int hitBoxDefinitionIndex;

        /// <summary>
        /// Offset for the casting position.
        /// </summary>
        [FormerlySerializedAs("_castingOffSet")]
        public FPVector castingOffSet;

        /// <summary>
        /// Indicates if the projectile should mirror on the second player's side.
        /// </summary>
        public bool mirrorOn2PSide;

        /// <summary>
        /// Indicates if the projectile's Z-axis should be fixed.
        /// </summary>
        public bool fixedZAxis;

        /// <summary>
        /// Indicates if multi-casting should be limited.
        /// </summary>
        public bool limitMultiCasting;

        /// <summary>
        /// The limit of projectiles that can be on screen at once.
        /// </summary>
        public int onScreenLimit;

        /// <summary>
        /// Indicates if the limit applies only to this projectile.
        /// </summary>
        public bool limitOnlyThis;

        /// <summary>
        /// The type of movement for the projectile.
        /// </summary>
        public ProjectileMovementType movementType;

        /// <summary>
        /// The speed of the projectile.
        /// </summary>
        public int speed = 20;

        /// <summary>
        /// The angle of direction for the projectile.
        /// </summary>
        public int directionAngle;

        /// <summary>
        /// The duration for which the projectile exists.
        /// </summary>
        public Fix64 duration = 5;

        /// <summary>
        /// The force applied to the projectile.
        /// </summary>
        public FPVector forceApplied;

        /// <summary>
        /// The weight of the projectile.
        /// </summary>
        public Fix64 weight;

        /// <summary>
        /// Indicates if the projectile should follow the caster.
        /// </summary>
        public bool followCaster;

        /// <summary>
        /// Indicates if the spin should be inverted on the second player's side.
        /// </summary>
        public bool invertSpinOnP2Side = true;

        /// <summary>
        /// The radius of the spin on the X-axis.
        /// </summary>
        public Fix64 spinRadiusX = 1;

        /// <summary>
        /// The radius of the spin on the Y-axis.
        /// </summary>
        public Fix64 spinRadiusY = 1;

        /// <summary>
        /// The radius of the spin on the Z-axis.
        /// </summary>
        public Fix64 spinRadiusZ = 0;

        /// <summary>
        /// The speed of the spin.
        /// </summary>
        public Fix64 spinSpeed = 20;

        /// <summary>
        /// Indicates if the projectile obeys directional hits.
        /// </summary>
        public bool obeyDirectionalHit = true;

        /// <summary>
        /// Indicates if hit effects should be applied on hit.
        /// </summary>
        public bool hitEffectsOnHit = true;

        /// <summary>
        /// Indicates if the projectile should be destroyed when off camera bounds.
        /// </summary>
        public bool destroyWhenOffCameraBounds;

        /// <summary>
        /// Offset for the camera bounds.
        /// </summary>
        public Fix64 cameraBoundsOffSet;

        /// <summary>
        /// Information about the hit.
        /// </summary>
        public Hit hitInfo = new Hit();

        /// <summary>
        /// The area that can block the projectile.
        /// </summary>
        public BlockArea blockableArea = new BlockArea();

        /// <summary>
        /// Move information linked to the projectile on hit.
        /// </summary>
        public MoveInfo moveLinkOnHit;

        /// <summary>
        /// Move information linked to the projectile on block.
        /// </summary>
        public MoveInfo moveLinkOnBlock;

        /// <summary>
        /// Move information linked to the projectile on parry.
        /// </summary>
        public MoveInfo moveLinkOnParry;

        [HideInInspector]
        public bool moveLinksToggle;

        [HideInInspector]
        public bool preview;

        #region trackable definitions
        /// <summary>
        /// Data for the meter settings associated with the projectile.
        /// </summary>
        public MeterSettings[] gaugeData { get; set; }

        /// <summary>
        /// Indicates if the projectile has been casted.
        /// </summary>
        public bool casted { get; set; }

        /// <summary>
        /// Unique identifier for the projectile.
        /// </summary>
        public string uniqueId { get; set; }
        #endregion

        /// <summary>
        /// Clones the current projectile instance.
        /// </summary>
        /// <returns>A cloned instance of the projectile.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
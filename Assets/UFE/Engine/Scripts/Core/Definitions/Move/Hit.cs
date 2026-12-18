using FPLibrary;
using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Serialization;

namespace UFE3D
{
    [Serializable]
    public class Hit : ICloneable
    {
        // Active Frames
        /// <summary>
        /// Represents when the active frames for this hit starts.
        /// </summary>
        public int activeFramesBegin;
        /// <summary>
        /// Represents when the active frames for this hit ends.
        /// </summary>
        public int activeFramesEnds;

        // Hit Confirm Options and Hurtboxes
        /// <summary>
        /// Represents the type of hit confirm for this hit.
        /// </summary>
        public HitConfirmType hitConfirmType;
        /// <summary>
        /// The hurtboxes associated with this hit.
        /// </summary>
        public HurtBox[] hurtBoxes = new HurtBox[0];

        // Hit Conditions
        /// <summary>
        /// Conditions that limits rather the hit will collide with opponent.
        /// </summary>
        public PlayerConditions opponentConditions = new PlayerConditions();
        /// <summary>
        /// Does it hit ground opponents?
        /// </summary>
        public bool groundHit = true;
        /// <summary>
        /// Does it hit crouching opponents?
        /// </summary>
        public bool crouchingHit = true;
        /// <summary>
        /// Does it hit airborne opponents?
        /// </summary>
        public bool airHit = true;
        /// <summary>
        /// Does it hit opponents in hit stun?
        /// </summary>
        public bool stunHit = true;
        /// <summary>
        /// Does it hit down opponents?
        /// </summary>
        public bool downHit = false;
        /// <summary>
        /// Does it hit projectiles?
        /// </summary>
        public bool projectileHit = true;

        // Throw Options
        /// <summary>
        /// Represents the move information for a throw action.
        /// </summary>
        public MoveInfo throwMove;
        /// <summary>
        /// Represents the move information for a tech action.
        /// </summary>
        public MoveInfo techMove;
        /// <summary>
        /// Indicates whether the throw can be teched by the opponent.
        /// </summary>
        public bool techable = true;

        // Hit Options
        /// <summary>
        /// Represents the type of hit.
        /// </summary>
        public HitType hitType;
        /// <summary>
        /// Represents the strength of the hit.
        /// </summary>
        public HitStrengh hitStrength;
        /// <summary>
        /// Indicates whether the hit causes a stagger effect.
        /// </summary>
        public bool staggerHit = false;
        /// <summary>
        /// Indicates whether to reset hit animations after this hit.
        /// </summary>
        public bool resetHitAnimations = true;
        /// <summary>
        /// Indicates whether this hit breaks armor.
        /// </summary>
        public bool armorBreaker;
        /// <summary>
        /// Indicates whether this hit is unblockable.
        /// </summary>
        public bool unblockable;
        /// <summary>
        /// Indicates whether the opponent is forced to stand after this hit.
        /// </summary>
        public bool forceStand;
        /// <summary>
        /// Indicates whether the opponent is forced to be grounded after this hit.
        /// </summary>
        public bool forceGrounded;
        /// <summary>
        /// Indicates whether to fix the opponent's rotation.
        /// </summary>
        public bool fixRotation;
        /// <summary>
        /// Indicates whether multiple concurrent hits are allowed.
        /// </summary>
        public bool allowMultiHit = true;
        /// <summary>
        /// Indicates whether this hit can continuously hit the opponent.
        /// </summary>
        public bool continuousHit;
        /// <summary>
        /// If Continuous Hit is toggle, how many times can this hit confirm impact.
        /// </summary>
        public int totalHits = 1;
        /// <summary>
        /// If Continuous Hit is toggle, this represents the time between hits.
        /// </summary>
        public Sizes spaceBetweenHits;

        // Meter Options
        /// <summary>
        /// Adjustments to the meter when the hit occurs.
        /// </summary>
        public MeterAdjustment[] meterAdjustmentsOnHit = new MeterAdjustment[0];
        /// <summary>
        /// Adjustments to the meter when the hit is blocked.
        /// </summary>
        public MeterAdjustment[] meterAdjustmentsOnBlock = new MeterAdjustment[0];
        /// <summary>
        /// Adjustments to the meter when the hit is parried.
        /// </summary>
        public MeterAdjustment[] meterAdjustmentsOnParry = new MeterAdjustment[0];
        /// <summary>
        /// Adjustments to the meter when the hit is an armored hit.
        /// </summary>
        public MeterAdjustment[] meterAdjustmentsOnArmoredHit = new MeterAdjustment[0];

        // Hit Stun Options
        /// <summary>
        /// The type of hit stun applied (e.g., frames or other types).
        /// </summary>
        public HitStunType hitStunType = HitStunType.Frames;
        /// <summary>
        /// Indicates whether to reset the previous hit stun.
        /// </summary>
        public bool resetPreviousHitStun;
        /// <summary>
        /// Indicates whether to reset crumples.
        /// </summary>
        public bool resetCrumples;
        /// <summary>
        /// Indicates whether custom stun values are used.
        /// </summary>
        public bool customStunValues;
        /// <summary>
        /// The hit stun value applied on hit.
        /// </summary>
        [FormerlySerializedAs("_hitStunOnHit")] public Fix64 hitStunOnHit;
        /// <summary>
        /// The hit stun value applied on block.
        /// </summary>
        [FormerlySerializedAs("_hitStunOnBlock")] public Fix64 hitStunOnBlock;
        /// <summary>
        /// The frame advantage gained on hit.
        /// </summary>
        public int frameAdvantageOnHit;
        /// <summary>
        /// The frame advantage gained on block.
        /// </summary>
        public int frameAdvantageOnBlock;

        // Force Options
        /// <summary>
        /// Indicates whether to reset the previous horizontal push force applied to the opponent.
        /// </summary>
        public bool resetPreviousHorizontalPush;
        /// <summary>
        /// Indicates whether to reset the previous vertical push force applied to the opponent.
        /// </summary>
        public bool resetPreviousVerticalPush;
        /// <summary>
        /// Indicates whether to reset the previous sideways push force applied to the opponent.
        /// </summary>
        public bool resetPreviousSidewaysPush;
        /// <summary>
        /// Represents the push force applied to the opponent.
        /// </summary>
        [FormerlySerializedAs("_pushForce")] public FPVector pushForce;
        /// <summary>
        /// Indicates whether to apply a different air force to the opponent.
        /// </summary>
        public bool applyDifferentAirForce;
        /// <summary>
        /// Represents the push force applied to the opponent while in the air.
        /// </summary>
        [FormerlySerializedAs("_pushForceAir")] public FPVector pushForceAir;
        /// <summary>
        /// Indicates whether to apply a different block force to the opponent.
        /// </summary>
        public bool applyDifferentBlockForce;
        /// <summary>
        /// Represents the push force applied to the opponent when they are blocking.
        /// </summary>
        [FormerlySerializedAs("_pushForceBlock")] public FPVector pushForceBlock;
        /// <summary>
        /// Indicates whether to reset the previous horizontal push force applied to the opponent.
        /// </summary>
        public bool resetPreviousHorizontal;
        /// <summary>
        /// Indicates whether to reset the previous vertical push force applied to the opponent.
        /// </summary>
        public bool resetPreviousVertical;
        /// <summary>
        /// Indicates whether to reset the previous sideways push force applied to the opponent.
        /// </summary>
        public bool resetPreviousSideways;
        /// <summary>
        /// Represents the push force applied to the opponent.
        /// </summary>
        [FormerlySerializedAs("_appliedForce")] public FPVector appliedForce;
        /// <summary>
        /// Indicates whether to apply a different air force to the opponent.
        /// </summary>
        public bool applyDifferentSelfAirForce;
        /// <summary>
        /// Represents the push force applied to the opponent while in the air.
        /// </summary>
        [FormerlySerializedAs("_appliedForceAir")] public FPVector appliedForceAir;
        /// <summary>
        /// Indicates whether to apply a different block force to the opponent.
        /// </summary>
        public bool applyDifferentSelfBlockForce;
        /// <summary>
        /// Represents the push force applied to the opponent when they are blocking.
        /// </summary>
        [FormerlySerializedAs("_appliedForceBlock")] public FPVector appliedForceBlock;

        // Stage Reactions
        /// <summary>
        /// Indicates whether to push the opponent into the corner.
        /// </summary>
        public bool cornerPush = true;
        /// <summary>
        /// Indicates whether the opponent will bounce off the ground when hit.
        /// </summary>
        public bool groundBounce = true;
        /// <summary>
        /// Additional hit stun applied when the opponent bounces off the ground.
        /// </summary>
        [FormerlySerializedAs("_groundBounceAddHitStun")] public Fix64 groundBounceAddHitStun = 0;
        /// <summary>
        /// Indicates whether to override the forces applied during a ground bounce.
        /// </summary>
        public bool overrideForcesOnGroundBounce;
        /// <summary>
        /// Indicates whether to reset the previous horizontal push force applied during a ground bounce.
        /// </summary>
        public bool resetGroundBounceHorizontalPush;
        /// <summary>
        /// Indicates whether to reset the previous vertical push force applied during a ground bounce.
        /// </summary>
        public bool resetGroundBounceVerticalPush;
        /// <summary>
        /// Represents the push force applied to the opponent during a ground bounce.
        /// </summary>
        [FormerlySerializedAs("_groundBouncePushForce")] public FPVector groundBouncePushForce;
        /// <summary>
        /// Indicates whether the opponent will bounce off the wall when hit.
        /// </summary>
        public bool wallBounce;
        /// <summary>
        /// Indicates whether wall bounce effects apply only when the opponent is grounded.
        /// </summary>
        public bool wallBounceGroundedOnly;
        /// <summary>
        /// Additional hit stun applied when the opponent bounces off the wall.
        /// </summary>
        [FormerlySerializedAs("_wallBounceAddHitStun")] public Fix64 wallBounceAddHitStun = .3;
        /// <summary>
        /// Indicates whether the opponent is knocked out when bouncing off the wall.
        /// </summary>
        public bool knockOutOnWallBounce;
        /// <summary>
        /// Indicates whether to override the forces applied during a wall bounce.
        /// </summary>
        public bool overrideForcesOnWallBounce;
        /// <summary>
        /// Indicates whether to reset the previous horizontal push force applied during a wall bounce.
        /// </summary>
        public bool resetWallBounceHorizontalPush;
        /// <summary>
        /// Indicates whether to reset the previous vertical push force applied during a wall bounce.
        /// </summary>
        public bool resetWallBounceVerticalPush;
        /// <summary>
        /// Represents the push force applied to the opponent during a wall bounce.
        /// </summary>
        [FormerlySerializedAs("_wallBouncePushForce")] public FPVector wallBouncePushForce;
        /// <summary>
        /// Indicates whether the opponent will bounce when reaching the edge of the camera.
        /// </summary>
        public bool bounceOnCameraEdge;
        /// <summary>
        /// Offset value for the camera edge bounce effect.
        /// </summary>
        public Fix64 cameraEdgeOffSet = 0;

        // Pull-In Options
        /// <summary>
        /// Represents the pull-in options for the enemy when hit.
        /// </summary>
        public PullIn pullEnemyIn;
        /// <summary>
        /// Represents the pull-in options for the self when hit.
        /// </summary>
        public PullIn pullSelfIn;

        // Override Events
        /// <summary>
        /// Indicates whether to override the hit effects.
        /// </summary>
        public bool overrideHitEffects;
        /// <summary>
        /// The options for hit effects when the hit is successful.
        /// </summary>
        public HitTypeOptions hitEffects;
        /// <summary>
        /// Indicates whether to override the hit effects when the hit is blocked.
        /// </summary>
        public bool overrideHitEffectsBlock;
        /// <summary>
        /// The options for hit effects when the hit is blocked.
        /// </summary>
        public HitTypeOptions hitEffectsBlock;
        /// <summary>
        /// Indicates whether to override the hit animation.
        /// </summary>
        public bool overrideHitAnimation;
        /// <summary>
        /// The new hit animation to be used when this hit occurs.
        /// </summary>
        public BasicMoveReference newHitAnimation = BasicMoveReference.HitKnockBack;
        /// <summary>
        /// Indicates whether the new hit animation should only play when the opponent is grounded.
        /// </summary>
        public bool onlyWhenGrounded;
        /// <summary>
        /// Indicates whether this hit forces the opponent into a knockdown state.
        /// </summary>
        public bool forceKnockdown;
        /// <summary>
        /// Indicates whether to override the spawn point for hit effects.
        /// </summary>
        public bool overrideEffectSpawnPoint;
        /// <summary>
        /// The spawn point for hit effects when this hit occurs.
        /// </summary>
        public HitEffectSpawnPoint spawnPoint = HitEffectSpawnPoint.StrokeHitBox;
        /// <summary>
        /// Indicates whether to override the blending for the hit animation.
        /// </summary>
        public bool overrideHitAnimationBlend;
        /// <summary>
        /// The new blending value for the hit animation.
        /// </summary>
        [FormerlySerializedAs("_newHitBlendingIn")] public Fix64 newHitBlendingIn;
        /// <summary>
        /// Indicates whether to override the juggle weight for this hit.
        /// </summary>
        public bool overrideJuggleWeight;
        /// <summary>
        /// The new juggle weight to be applied when this hit occurs.
        /// </summary>
        [FormerlySerializedAs("_newJuggleWeight")] public Fix64 newJuggleWeight;
        /// <summary>
        /// Indicates whether to override the block condition for this hit.
        /// </summary>
        public bool overrideBlockCondition;
        /// <summary>
        /// The new block condition to be applied when this hit is blocked.
        /// </summary>
        public BlockStateCondition newBlockCondition;
        /// <summary>
        /// Indicates whether to override the air recovery type for this hit.
        /// </summary>
        public bool overrideAirRecoveryType;
        /// <summary>
        /// The new air recovery type to be applied when this hit occurs.
        /// </summary>
        public AirRecoveryType newAirRecoveryType = AirRecoveryType.AllowMoves;
        /// <summary>
        /// Indicates whether to allow instant air recovery after this hit.
        /// </summary>
        public bool instantAirRecovery;
        /// <summary>
        /// Indicates whether to override the camera speed during this hit.
        /// </summary>
        public bool overrideCameraSpeed;
        /// <summary>
        /// The new movement speed for the camera during this hit.
        /// </summary>
        [FormerlySerializedAs("_newMovementSpeed")] public Fix64 newMovementSpeed;
        /// <summary>
        /// The new rotation speed for the camera during this hit.
        /// </summary>
        [FormerlySerializedAs("_newRotationSpeed")] public Fix64 newRotationSpeed;
        /// <summary>
        /// The duration for the new camera speed effect.
        /// </summary>
        [FormerlySerializedAs("_cameraSpeedDuration")] public Fix64 cameraSpeedDuration;
        /// <summary>
        /// Indicates whether to show a text alert when this hit occurs.
        /// </summary>
        public bool showTextAlert;
        /// <summary>
        /// Indicates whether this hit can be inhibited in combos.
        /// </summary>
        public bool inhibitInCombos = true;
        /// <summary>
        /// The new text alert to be displayed when this hit occurs.
        /// </summary>
        public string newTextAlert;


        [HideInInspector] public bool hitToggle = true;
        [HideInInspector] public bool meterAdjustmentsToggle;
        [HideInInspector] public bool onHitToggle;
        [HideInInspector] public bool onBlockToggle;
        [HideInInspector] public bool onParryToggle;
        [HideInInspector] public bool onArmoredHitToggle;
        [HideInInspector] public bool hitStunOptionsToggle;
        [HideInInspector] public bool forceOptionsToggle;
        [HideInInspector] public bool opponentForceToggle;
        [HideInInspector] public bool selfForceToggle;
        [HideInInspector] public bool stageReactionsToggle;
        [HideInInspector] public bool overrideEventsToggle;
        [HideInInspector] public bool hitConditionsToggle;
        [HideInInspector] public bool pullInToggle;
        [HideInInspector] public bool hurtBoxesToggle;
        [HideInInspector] public bool wallBounceToggle;
        [HideInInspector] public bool groundBounceToggle;

        #region trackable definitions
        /// <summary>
        /// A list of control scripts that are impacted by this hit.
        /// </summary>
        public List<ControlsScript> impactList { get; set; }
        /// <summary>
        /// A counter to track the number of hits this hit has registered.
        /// </summary>
        public int hitCounter { get; set; }
        #endregion

        /// <summary>
        /// Gets the all damage applied when this hit occurs.
        /// </summary>
        /// <returns>The total damage applied when this hit occurs.</returns>
        public Fix64 GetDamageOnHit()
        {
            if (meterAdjustmentsOnHit.Length > 0)
            {
                Fix64 damage = 0;
                foreach (MeterAdjustment meterAdjustment in meterAdjustmentsOnHit)
                {
                    if (meterAdjustment.targetCharacter == TargetCharacter.Opponent && meterAdjustment.lifeAdjustmentType == LifeAdjustmentType.Damage)
                    {
                        damage += meterAdjustment.deltaAdjustment;
                    }
                }
                return damage;
            }
            else
            {
                return 0;
            }
        }

        /// <summary>
        /// Gets the all damage applied when this hit is blocked.
        /// </summary>
        /// <returns>The total damage applied when this hit is blocked.</returns>
        public Fix64 GetDamageOnBlock()
        {
            if (meterAdjustmentsOnBlock.Length > 0)
            {
                Fix64 damage = 0;
                foreach (MeterAdjustment meterAdjustment in meterAdjustmentsOnBlock)
                {
                    if (meterAdjustment.targetCharacter == TargetCharacter.Opponent && meterAdjustment.lifeAdjustmentType == LifeAdjustmentType.Damage)
                    {
                        damage += meterAdjustment.deltaAdjustment;
                    }
                }
                return damage;
            }
            else
            {
                return 0;
            }
        }

        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
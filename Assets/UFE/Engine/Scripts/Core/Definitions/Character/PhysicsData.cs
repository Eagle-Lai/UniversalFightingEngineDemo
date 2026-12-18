using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    [System.Serializable]
    public class PhysicsData : ICloneable
    {
        /// <summary>
        /// If defined by a move set, this character will use the move set's physics instead of the character's default physics
        /// </summary>
        public bool physicsOverride = false;

        #region Character's Physics
        /// <summary>
        /// How fast this character can move forward
        /// </summary>
        public Fix64 _moveForwardSpeed = 8;

        /// <summary>
        /// How fast this character can move backwards
        /// </summary>
        public Fix64 _moveBackSpeed = 6;

        /// <summary>
        /// How fast this character can move sizeways (3D Gameplay)
        /// </summary>
        public Fix64 _moveSidewaysSpeed = 6;

        /// <summary>
        /// When releasing the horizontal controls character will stop imediatelly
        /// </summary>
        public bool highMovingFriction = true;

        /// <summary>
        /// Friction used in case of highMovingFriction false. Also used when player is pushed
        /// </summary>
        public Fix64 _friction = 30;

        /// <summary>
        /// How long the engine waits before moving the character in any horizontal direction (useful for executing sequence inputs without moving the character)
        /// </summary>
        public Fix64 _horizontalMovementDelay = 0;

        /// <summary>
        /// Toggle for enabling or disabling damage effects.
        /// </summary>
        public bool mDamageToggle;

        /// <summary>
        /// Indicates if damage should be applied when blocking.
        /// </summary>
        public bool applyOnBlockDamage = true;

        /// <summary>
        /// Multiplier for damage dealt by moves.
        /// </summary>
        public Fix64 _moveDamageMultiplier = 1;

        /// <summary>
        /// Multiplier for damage taken by the character.
        /// </summary>
        public Fix64 _damageTakenMultiplier = 1;

        /// <summary>
        /// Toggle for enabling or disabling damage exceptions.
        /// </summary>
        [HideInInspector] public bool mDamageExceptionsToggle;

        /// <summary>
        /// Array of move damage exceptions.
        /// </summary>
        public MoveInfo[] moveDamageExceptions = new MoveInfo[0];

        /// <summary>
        /// Toggle for enabling or disabling stun effects.
        /// </summary>
        public bool mStunToggle;

        /// <summary>
        /// Indicates if stun should be applied when blocking.
        /// </summary>
        public bool applyOnBlockStun = true;

        /// <summary>
        /// Multiplier for stun dealt by moves.
        /// </summary>
        public Fix64 _moveStunMultiplier = 1;

        /// <summary>
        /// Toggle for enabling or disabling stun exceptions.
        /// </summary>
        [HideInInspector] public bool mStunExceptionsToggle;

        /// <summary>
        /// Array of move stun exceptions.
        /// </summary>
        public MoveInfo[] moveStunExceptions = new MoveInfo[0];

        /// <summary>
        /// Toggle for enabling or disabling gauge modifiers.
        /// </summary>
        [HideInInspector] public bool mGaugeModifiersToggle;

        /// <summary>
        /// Array of gauge modifiers.
        /// </summary>
        public GaugeModifier[] gaugeModifiers = new GaugeModifier[0];

        /// <summary>
        /// Indicates if the character should change stance at the start of a new round.
        /// </summary>
        public bool changeStanceOnNewRound;
        /// <summary>
        /// The new stance to switch to at the start of a new round.
        /// </summary>
        public CombatStances newStance = CombatStances.Stance1;

        /// <summary>
        /// Minimum execution timing for special moves (time between input presses to reach a move's required input sequence)
        /// </summary>
        public Fix64 _executionTiming = .3;

        /// <summary>
        /// How many moves can this character perform while in the air
        /// </summary>
        public int possibleAirMoves = 1;
        #endregion

        #region Character's Jump Physics
        /// <summary>
        /// Can this character jump?
        /// </summary>
        public bool canJump = true;

        /// <summary>
        /// How high this character will jumps
        /// </summary>
        public bool pressureSensitiveJump = false;

        /// <summary>
        /// How high this character will jumps
        /// </summary>
        public Fix64 _jumpForce = 25; // How high this character will jumps

        /// <summary>
        /// When using pressure sensitive jumping, what is the minimium force applied
        /// </summary>
        public Fix64 _minJumpForce = 30;

        /// <summary>
        /// Minimum time the jump button needs to be pressed to reach the maximum jump force
        /// </summary>
        public int minJumpDelay = 4;

        /// <summary>
        /// How far this character will move horizontally forward while jumping
        /// </summary>
        public Fix64 _jumpDistance = 8;

        /// <summary>
        /// How far this character will move horizontally backwards while jumping
        /// </summary>
        public Fix64 _jumpBackDistance = 8; // How far this character will move horizontally backwards while jumping

        /// <summary>
        /// Can this character double or triple jump? Set how many times the character can jump here
        /// </summary>
        public int multiJumps = 1;

        /// <summary>
        /// The weight of this character. This will affect how high this character will jump
        /// </summary>
        public Fix64 _weight = 175;

        /// <summary>
        /// How long this character will wait before jumping (accounts for the take off animation timer)
        /// </summary>
        public int jumpDelay = 5;

        /// <summary>
        /// How long this character can move after landing from a jump (accounts for the landing animation timer)
        /// </summary>
        public int landingDelay = 7;

        /// <summary>
        /// Base hitbox used to detect how far characters can be from each other outside the defined hitboxes
        /// </summary>
        public Fix64 _groundCollisionMass = 2;
        #endregion

        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
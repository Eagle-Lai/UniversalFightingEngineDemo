using FPLibrary;
using UnityEngine;
using UnityEngine.Serialization;

namespace UFE3D
{
    /// <summary>
    /// Represents the information and properties of a move in the game.
    /// </summary>
    public class MoveInfo : VersionedRecord
    {
        /// <summary>
        /// The type of gameplay associated with the game.
        /// </summary>
        public GameplayType gameplayType;

        /// <summary>
        /// Serialized animation data for the move.
        /// </summary>
        [FormerlySerializedAs("animMap")]
        public SerializedAnimationData animData = new SerializedAnimationData();

        /// <summary>
        /// Speed of the animation.
        /// </summary>
        public Fix64 _animationSpeed = 1;

        /// <summary>
        /// The wrap mode for the animation.
        /// </summary>
        public WrapMode wrapMode;

        /// <summary>
        /// Storage type for character prefab preview (Resource Folder recommended).
        /// </summary>
        public PrefabStorageType characterPrefabStorage;

        /// <summary>
        /// The character prefab preview for this move (warning: using different characters can cause the game to load uncessary data into the match when this move is played).
        /// </summary>
        public GameObject characterPrefab;

        /// <summary>
        /// Resource path for the character prefab preview (recommended).
        /// </summary>
        public string prefabResourcePath;

        /// <summary>
        /// The name of the move.
        /// </summary>
        public string moveName;

        /// <summary>
        /// Description of the move.
        /// </summary>
        public string description;

        /// <summary>
        /// Frames per second used in your game.
        /// </summary>
        public int fps = 60;

        /// <summary>
        /// Indicates whether to ignore gravity during the move.
        /// </summary>
        public bool ignoreGravity;

        /// <summary>
        /// Indicates whether to ignore friction during the move.
        /// </summary>
        public bool ignoreFriction;

        /// <summary>
        /// Indicates whether to cancel the move when landing.
        /// </summary>
        [FormerlySerializedAs("cancelMoveWheLanding")]
        public bool cancelMoveWhenLanding;

        /// <summary>
        /// Link to the move that occurs upon landing.
        /// </summary>
        public MoveInfo landingMoveLink;

        /// <summary>
        /// Forces the move to mirror to the left.
        /// </summary>
        public bool forceMirrorLeft;

        /// <summary>
        /// Forces the move to mirror to the right.
        /// </summary>
        public bool forceMirrorRight;

        /// <summary>
        /// Inverts rotation to the left.
        /// </summary>
        public bool invertRotationLeft;

        /// <summary>
        /// Inverts rotation to the right.
        /// </summary>
        public bool invertRotationRight;

        /// <summary>
        /// Automatically corrects rotation.
        /// </summary>
        public bool autoCorrectRotation;

        /// <summary>
        /// Allows switching sides during the move.
        /// </summary>
        public bool allowSideSwitch;

        /// <summary>
        /// Frame window for rotation.
        /// </summary>
        public int frameWindowRotation;

        /// <summary>
        /// Indicates whether the move has a cooldown.
        /// </summary>
        public bool cooldown;

        /// <summary>
        /// Number of frames for the cooldown.
        /// </summary>
        public int cooldownFrames;

        /// <summary>
        /// Indicates whether head look is disabled.
        /// </summary>
        public bool disableHeadLook = true;

        /// <summary>
        /// Toggles speed keyframe functionality.
        /// </summary>
        public bool speedKeyFrameToggle = false;

        /// <summary>
        /// Indicates whether the speed is fixed.
        /// </summary>
        public bool fixedSpeed = true;

        /// <summary>
        /// Array of animation speed keyframes.
        /// </summary>
        public AnimSpeedKeyFrame[] animSpeedKeyFrame = new AnimSpeedKeyFrame[0];

        /// <summary>
        /// Total number of frames for the move.
        /// </summary>
        public int totalFrames = 15;

        /// <summary>
        /// Number of startup frames for the move.
        /// </summary>
        public int startUpFrames = 0;

        /// <summary>
        /// Number of active frames for the move.
        /// </summary>
        public int activeFrames = 1;

        /// <summary>
        /// Number of recovery frames for the move.
        /// </summary>
        public int recoveryFrames = 2;

        /// <summary>
        /// Indicates whether to apply root motion.
        /// </summary>
        public bool applyRootMotion = false;

        /// <summary>
        /// Locks motion along the X-axis.
        /// </summary>
        public bool lockXMotion = false;

        /// <summary>
        /// Locks motion along the Y-axis.
        /// </summary>
        public bool lockYMotion = false;

        /// <summary>
        /// Locks motion along the Z-axis.
        /// </summary>
        public bool lockZMotion = false;

        /// <summary>
        /// Forces the character to remain grounded.
        /// </summary>
        public bool forceGrounded = false;

        /// <summary>
        /// The body part used for root motion.
        /// </summary>
        public BodyPart rootMotionNode = BodyPart.none;

        /// <summary>
        /// Indicates whether to override blending in.
        /// </summary>
        public bool overrideBlendingIn = true;

        /// <summary>
        /// Indicates whether to override blending out.
        /// </summary>
        public bool overrideBlendingOut = false;

        /// <summary>
        /// Blending in value.
        /// </summary>
        public Fix64 _blendingIn = 0;

        /// <summary>
        /// Blending out value.
        /// </summary>
        public Fix64 _blendingOut = 0;

        /// <summary>
        /// Default input settings for the move.
        /// </summary>
        public MoveInputs defaultInputs = new MoveInputs();

        /// <summary>
        /// Alternate input settings for the move.
        /// </summary>
        public MoveInputs altInputs = new MoveInputs();

        /// <summary>
        /// Array of previous moves linked to this move.
        /// </summary>
        public MoveInfo[] previousMoves = new MoveInfo[0];

        /// <summary>
        /// Conditions for the opponent related to this move.
        /// </summary>
        public PlayerConditions opponentConditions = new PlayerConditions();

        /// <summary>
        /// Conditions for the player related to this move.
        /// </summary>
        public PlayerConditions selfConditions = new PlayerConditions();

        /// <summary>
        /// Classification of the move.
        /// </summary>
        public MoveClassification moveClassification;

        /// <summary>
        /// Simulated input button presses for the move.
        /// </summary>
        public ButtonPress[][] simulatedInputs;

        #region trackable definitions

        /// <summary>
        /// Links to frames for the move.
        /// </summary>
        public FrameLink[] frameLinks = new FrameLink[0];

        /// <summary>
        /// Settings for the move's meter.
        /// </summary>
        public MeterSettings[] meterSettings = new MeterSettings[0];

        /// <summary>
        /// Order of the move in sorting.
        /// </summary>
        public MoveSortOrder[] sortOrder = new MoveSortOrder[0];

        /// <summary>
        /// Particle effects associated with the move.
        /// </summary>
        public MoveParticleEffect[] particleEffects = new MoveParticleEffect[0];

        /// <summary>
        /// Forces applied by the move.
        /// </summary>
        public AppliedForce[] appliedForces = new AppliedForce[0];

        /// <summary>
        /// Forces applied by the opponent.
        /// </summary>
        public AppliedForce[] opAppliedForces = new AppliedForce[0];

        /// <summary>
        /// Slow motion effects associated with the move.
        /// </summary>
        public SlowMoEffect[] slowMoEffects = new SlowMoEffect[0];

        /// <summary>
        /// Changes in visibility of body parts during the move.
        /// </summary>
        public BodyPartVisibilityChange[] bodyPartVisibilityChanges = new BodyPartVisibilityChange[0];

        /// <summary>
        /// Overrides for the opponent during the move.
        /// </summary>
        public OpponentOverride[] opponentOverride = new OpponentOverride[0];

        /// <summary>
        /// Assists from other characters during the move.
        /// </summary>
        public CharacterAssist[] characterAssist = new CharacterAssist[0];

        /// <summary>
        /// Sound effects associated with the move.
        /// </summary>
        public SoundEffect[] soundEffects = new SoundEffect[0];

        /// <summary>
        /// In-game alerts triggered by the move.
        /// </summary>
        public InGameAlert[] inGameAlert = new InGameAlert[0];

        /// <summary>
        /// Changes in stance during the move.
        /// </summary>
        public StanceChange[] stanceChanges = new StanceChange[0];

        /// <summary>
        /// Teleportation effects associated with the move.
        /// </summary>
        public Teleport[] teleports = new Teleport[0];

        /// <summary>
        /// Camera movements during the move.
        /// </summary>
        public CinematicCamera[] cameraMovements = new CinematicCamera[0];

        /// <summary>
        /// Hit effects associated with the move.
        /// </summary>
        public Hit[] hits = new Hit[0];

        /// <summary>
        /// Area that can be blocked by the move.
        /// </summary>
        public BlockArea blockableArea = new BlockArea();

        /// <summary>
        /// Targets for lock-on during the move.
        /// </summary>
        public MoveLockOnOptions[] lockOnTargets = new MoveLockOnOptions[0];

        /// <summary>
        /// Options for switching characters during the move.
        /// </summary>
        public SwitchCharacterOptions[] switchCharacterOptions = new SwitchCharacterOptions[0];

        /// <summary>
        /// Body parts that are invincible during the move.
        /// </summary>
        public InvincibleBodyParts[] invincibleBodyParts = new InvincibleBodyParts[0];

        /// <summary>
        /// Overrides for the state during the move.
        /// </summary>
        public StateOverride[] stateOverride = new StateOverride[0];

        /// <summary>
        /// Armor options associated with the move.
        /// </summary>
        public ArmorOptions armorOptions;

        /// <summary>
        /// Projectiles associated with the move.
        /// </summary>
        public Projectile[] projectiles = new Projectile[0];

        /// <summary>
        /// Indicates whether the move is cancelable.
        /// </summary>
        public bool cancelable { get; set; }

        /// <summary>
        /// Indicates whether the move can kill.
        /// </summary>
        public bool kill { get; set; }

        /// <summary>
        /// Current frame of the move.
        /// </summary>
        public int currentFrame { get; set; }

        /// <summary>
        /// Overrides the startup frame for the move.
        /// </summary>
        public int overrideStartupFrame { get; set; }

        /// <summary>
        /// Current tick of the move.
        /// </summary>
        public Fix64 currentTick { get; set; }

        /// <summary>
        /// Indicates whether to confirm hits on block.
        /// </summary>
        public bool hitConfirmOnBlock { get; set; }

        /// <summary>
        /// Indicates whether to confirm hits on parry.
        /// </summary>
        public bool hitConfirmOnParry { get; set; }

        /// <summary>
        /// Indicates whether to confirm hits on strike.
        /// </summary>
        public bool hitConfirmOnStrike { get; set; }

        /// <summary>
        /// Indicates whether to override hit animation.
        /// </summary>
        public bool hitAnimationOverride { get; set; }

        /// <summary>
        /// Options for standing up after the move.
        /// </summary>
        public StandUpOptions standUpOptions { get; set; }

        /// <summary>
        /// Data for the current frame of the move.
        /// </summary>
        public CurrentFrameData currentFrameData { get; set; }

        #endregion

        /// <summary>
        /// Character preview rotation.
        /// </summary>
        [HideInInspector]
        public Vector3 rotationPreview = new Vector3(0, 90, 0);

        /// <summary>
        /// Checks if the move is a throw and if it is techable.
        /// </summary>
        /// <param name="techable">Indicates if the throw can be teched.</param>
        /// <returns>True if the move is a techable throw; otherwise, false.</returns>
        public bool IsThrow(bool techable)
        {
            foreach (Hit hit in this.hits)
            {
                if (hit.hitConfirmType == HitConfirmType.Throw && hit.techable == techable) return true;
            }
            return false;
        }

        /// <summary>
        /// Gets the tech move associated with this move.
        /// </summary>
        /// <returns>The tech move if available; otherwise, null.</returns>
        public MoveInfo GetTechMove()
        {
            foreach (Hit hit in this.hits)
            {
                if (hit.hitConfirmType == HitConfirmType.Throw && hit.techable) return hit.techMove;
            }
            return null;
        }
    }
}
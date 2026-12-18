using FPLibrary;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the character information used in the game, including attributes, animations, and sounds.
    /// </summary>
    public class CharacterInfo : VersionedRecord
    {
        /// <summary>
        /// The gameplay type of the character.
        /// </summary>
        public GameplayType gameplayType;

        /// <summary>
        /// The small profile picture of the character.
        /// </summary>
        public Texture2D profilePictureSmall;

        /// <summary>
        /// Indicates whether to use the profile picture as an icon in the project tab.
        /// </summary>
        public bool usePicAsIcon = true;

        /// <summary>
        /// The large profile picture of the character.
        /// </summary>
        public Texture2D profilePictureBig;

        /// <summary>
        /// The name of the character.
        /// </summary>
        public string characterName;

        /// <summary>
        /// The gender of the character.
        /// </summary>
        public Gender gender;

        /// <summary>
        /// A description of the character.
        /// </summary>
        public string characterDescription;

        /// <summary>
        /// The animation played when the character is selected.
        /// </summary>
        public AnimationClip selectionAnimation;

        /// <summary>
        /// The sound played when the character is selected.
        /// </summary>
        public AudioClip selectionSound;

        /// <summary>
        /// The sound played when the character dies.
        /// </summary>
        public AudioClip deathSound;

        /// <summary>
        /// The height of the character.
        /// </summary>
        public Fix64 height;

        /// <summary>
        /// The age of the character.
        /// </summary>
        public int age;

        /// <summary>
        /// The blood type of the character.
        /// </summary>
        public string bloodType;

        /// <summary>
        /// The life points of the character.
        /// </summary>
        public int lifePoints = 1000;

        /// <summary>
        /// The type of storage for the character prefab.
        /// </summary>
        public PrefabStorageType characterPrefabStorage = PrefabStorageType.PrefabReference;

        /// <summary>
        /// The prefab representing the character, which must have hitBoxScript attached.
        /// </summary>
        public GameObject characterPrefab;

        /// <summary>
        /// The resource path for alternative loading of the prefab.
        /// </summary>
        public string prefabResourcePath;

        /// <summary>
        /// An array of alternative costumes for the character.
        /// </summary>
        public AltCostume[] alternativeCostumes = new AltCostume[0];

        /// <summary>
        /// The initial rotation of the character.
        /// </summary>
        public FPQuaternion initialRotation = FPQuaternion.Euler(0, 90, 0);

        /// <summary>
        /// The initial scale of the character.
        /// </summary>
        public FPVector initialScale = new(1, 1, 1);

        /// <summary>
        /// Physics data associated with the character.
        /// </summary>
        public PhysicsData physics;

        /// <summary>
        /// Head look data for the character.
        /// </summary>
        public HeadLook headLook;

        /// <summary>
        /// Custom control settings for the character.
        /// </summary>
        public CustomControls customControls;

        /// <summary>
        /// An array of gauge options for the character.
        /// </summary>
        public GaugeInfo[] gaugeOptions = new GaugeInfo[1];

        /// <summary>
        /// The timing required for executing special moves.
        /// </summary>
        public Fix64 _executionTiming = .3;

        /// <summary>
        /// The number of moves the character can perform while in the air.
        /// </summary>
        public int possibleAirMoves = 1;

        /// <summary>
        /// The blending time for transitioning between basic moves.
        /// </summary>
        public Fix64 _blendingTime = .1;

        /// <summary>
        /// The type of animation used for the character.
        /// </summary>
        public AnimationType animationType;

        /// <summary>
        /// The avatar used for Mecanim animations.
        /// </summary>
        public Avatar avatar;

        /// <summary>
        /// Indicates whether to use scale flipping for animations.
        /// </summary>
        public bool useScaleFlip;

        /// <summary>
        /// Indicates whether to apply root motion to the character.
        /// </summary>
        public bool applyRootMotion;

        /// <summary>
        /// The flow of animations for the character.
        /// </summary>
        public AnimationFlow animationFlow;

        /// <summary>
        /// Indicates whether to use animation maps.
        /// </summary>
        public bool useAnimationMaps;

        /// <summary>
        /// Indicates whether to normalize animation frames.
        /// </summary>
        public bool normalizeAnimationFrames;

        /// <summary>
        /// An array of move set references for the character.
        /// </summary>
        public MoveSetEntry[] moveSetReferences = new MoveSetEntry[0];

        /// <summary>
        /// An array of AI instruction sets for the character.
        /// </summary>
        public AIInstructionsSet[] aiInstructionsSet = new AIInstructionsSet[0];
    }
}
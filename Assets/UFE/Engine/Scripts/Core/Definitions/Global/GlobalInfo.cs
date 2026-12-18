using FPLibrary;
using System.Collections.Generic;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents global game information and settings for UFE3D.
    /// </summary>
    public class GlobalInfo : VersionedRecord
    {
        #region public instance fields
        /// <summary>
        /// The character selected for player 1.
        /// </summary>
        public CharacterInfo player1Character;

        /// <summary>
        /// The character selected for player 2.
        /// </summary>
        public CharacterInfo player2Character;

        /// <summary>
        /// The team of characters selected for player 1.
        /// </summary>
        public CharacterInfo[] player1Team = new CharacterInfo[0];

        /// <summary>
        /// The team of characters selected for player 2.
        /// </summary>
        public CharacterInfo[] player2Team = new CharacterInfo[0];

        /// <summary>
        /// The stage selected for the game.
        /// </summary>
        public StageOptions selectedStage;

        /// <summary>
        /// The name of the game.
        /// </summary>
        public string gameName;

        /// <summary>
        /// The type of gameplay being used.
        /// </summary>
        public GameplayType gameplayType;

        /// <summary>
        /// The language selected for the game.
        /// </summary>
        public LanguageOptions selectedLanguage;

        /// <summary>
        /// The GUI settings for the game.
        /// </summary>
        public GameGUI gameGUI;

        /// <summary>
        /// The story mode settings for the game.
        /// </summary>
        public StoryMode storyMode;

        /// <summary>
        /// The frames per second setting for the game.
        /// </summary>
        public int fps = 60;

        /// <summary>
        /// The game speed multiplier.
        /// </summary>
        public Fix64 _gameSpeed = 1;

        /// <summary>
        /// The execution buffer time in milliseconds.
        /// </summary>
        public int executionBufferTime = 10;

        /// <summary>
        /// The type of execution buffer being used.
        /// </summary>
        public ExecutionBufferType executionBufferType;

        /// <summary>
        /// The delay for plinking in milliseconds.
        /// </summary>
        public int plinkingDelay = 1;

        /// <summary>
        /// The preloading time in seconds.
        /// </summary>
        public Fix64 _preloadingTime = 1;

        /// <summary>
        /// Indicates whether to preload the stage.
        /// </summary>
        public bool preloadStage = true;

        /// <summary>
        /// Indicates whether to preload hit effects.
        /// </summary>
        public bool preloadHitEffects = true;

        /// <summary>
        /// Indicates whether to warm all shaders.
        /// </summary>
        public bool warmAllShaders = false;

        /// <summary>
        /// The gravity setting for the game.
        /// </summary>
        public Fix64 _gravity = .37;

        /// <summary>
        /// Indicates whether to detect 3D hits.
        /// </summary>
        public bool detect3D_Hits;

        /// <summary>
        /// Indicates whether to lock the Z-axis.
        /// </summary>
        public bool lockZAxis = true;

        /// <summary>
        /// Indicates whether the game can run in the background.
        /// </summary>
        public bool runInBackground;

        /// <summary>
        /// Indicates whether to sort characters on hit.
        /// </summary>
        public bool sortCharacterOnHit;

        /// <summary>
        /// The sort layer for the foreground.
        /// </summary>
        public int foregroundSortLayer;

        /// <summary>
        /// The sort layer for the background.
        /// </summary>
        public int backgroundSortLayer;

        /// <summary>
        /// The available languages for the game.
        /// </summary>
        public LanguageOptions[] languages = new LanguageOptions[] { new LanguageOptions() };

        /// <summary>
        /// The deployment options for the game.
        /// </summary>
        public DeploymentOptions deploymentOptions;

        /// <summary>
        /// The camera options for the game.
        /// </summary>
        public CameraOptions cameraOptions;

        /// <summary>
        /// The lock-on options for the game.
        /// </summary>
        public GlobalLockOnOptions lockOnOptions;

        /// <summary>
        /// The character rotation options for the game.
        /// </summary>
        public CharacterRotationOptions characterRotationOptions;

        /// <summary>
        /// The round options for the game.
        /// </summary>
        public RoundOptions roundOptions;

        /// <summary>
        /// The ground bounce options for the game.
        /// </summary>
        public BounceOptions groundBounceOptions;

        /// <summary>
        /// The wall bounce options for the game.
        /// </summary>
        public BounceOptions wallBounceOptions;

        /// <summary>
        /// The counter hit options for the game.
        /// </summary>
        public CounterHitOptions counterHitOptions;

        /// <summary>
        /// The combo options for the game.
        /// </summary>
        public ComboOptions comboOptions;

        /// <summary>
        /// The block options for the game.
        /// </summary>
        public BlockOptions blockOptions;

        /// <summary>
        /// The knockdown options for the game.
        /// </summary>
        public KnockDownOptions knockDownOptions;

        /// <summary>
        /// The hit options for the game.
        /// </summary>
        public HitOptions hitOptions;

        /// <summary>
        /// The input references for player 1.
        /// </summary>
        public InputReferences[] player1_Inputs = new InputReferences[0];

        /// <summary>
        /// The input references for player 2.
        /// </summary>
        public InputReferences[] player2_Inputs = new InputReferences[0];

        /// <summary>
        /// The input options for the game.
        /// </summary>
        public InputOptions inputOptions = new InputOptions();

        /// <summary>
        /// The available stages for the game.
        /// </summary>
        public StageOptions[] stages = new StageOptions[0];

        /// <summary>
        /// The available characters for the game.
        /// </summary>
        public CharacterInfo[] characters = new CharacterInfo[0];

        /// <summary>
        /// The available team modes for the game.
        /// </summary>
        public TeamModeOptions[] teamModes = new TeamModeOptions[0];

        /// <summary>
        /// The debug options for the game.
        /// </summary>
        public DebugOptions debugOptions = new DebugOptions();

        /// <summary>
        /// The training mode options for the game.
        /// </summary>
        public TrainingModeOptions trainingModeOptions = new TrainingModeOptions();

        /// <summary>
        /// The challenge mode options for the game.
        /// </summary>
        public ChallengeModeOptions[] challengeModeOptions = new ChallengeModeOptions[0];

        /// <summary>
        /// The AI options for the game.
        /// </summary>
        public AIOptions aiOptions = new AIOptions();

        /// <summary>
        /// The network options for the game.
        /// </summary>
        public NetworkOptions networkOptions = new NetworkOptions();

        /// <summary>
        /// Indicates whether music is enabled.
        /// </summary>
        public bool music = true;

        /// <summary>
        /// The volume of the music.
        /// </summary>
        public float musicVolume = 1f;

        /// <summary>
        /// Indicates whether sound effects are enabled.
        /// </summary>
        public bool soundfx = true;

        /// <summary>
        /// The volume of the sound effects.
        /// </summary>
        public float soundfxVolume = 1f;

        /// <summary>
        /// The color for state one.
        /// </summary>
        public Color colorStateOne = Color.red;

        /// <summary>
        /// The color when a character is hit.
        /// </summary>
        public Color colorIsHit = Color.magenta;

        /// <summary>
        /// The color for the body collider.
        /// </summary>
        public Color colorBodyCollider = Color.yellow;

        /// <summary>
        /// The color for no collider.
        /// </summary>
        public Color colorNoCollider = Color.white;

        /// <summary>
        /// The color for throw collider.
        /// </summary>
        public Color colorThrowCollider = new Color(1f, 0, .5f);

        /// <summary>
        /// The color for physical invincible collider.
        /// </summary>
        public Color colorPhysicalInvincibleCollider = Color.gray;

        /// <summary>
        /// The color for projectile invincible collider.
        /// </summary>
        public Color colorProjectileInvincibleCollider = Color.cyan;

        /// <summary>
        /// The color for hit collider.
        /// </summary>
        public Color colorHitCollider = Color.green;

        /// <summary>
        /// The color for low hit box type.
        /// </summary>
        public Color colorLowHitBoxType = Color.red;

        /// <summary>
        /// The color for high hit box type.
        /// </summary>
        public Color colorHighHitBoxType = Color.yellow;

        /// <summary>
        /// The color for collision box.
        /// </summary>
        public Color colorCollisionBox = Color.yellow;

        /// <summary>
        /// The color for hurt box throw.
        /// </summary>
        public Color colorHurtBoxThrow = new Color(1f, .5f, 0);

        /// <summary>
        /// The color for hurt box not throw.
        /// </summary>
        public Color colorHurtBoxNotThrow = Color.cyan;

        /// <summary>
        /// The color for block box.
        /// </summary>
        public Color colorBlockBox = Color.blue;

        /// <summary>
        /// Indicates whether to fill the color for state one.
        /// </summary>
        public bool colorStateOneFill = false;

        /// <summary>
        /// Indicates whether to fill the color when hit.
        /// </summary>
        public bool colorIsHitFill = false;

        /// <summary>
        /// Indicates whether to fill the color for body collider.
        /// </summary>
        public bool colorBodyColliderFill = false;

        /// <summary>
        /// Indicates whether to fill the color for no collider.
        /// </summary>
        public bool colorNoColliderFill = false;

        /// <summary>
        /// Indicates whether to fill the color for throw collider.
        /// </summary>
        public bool colorThrowColliderFill = false;

        /// <summary>
        /// Indicates whether to fill the color for physical invincible collider.
        /// </summary>
        public bool colorPhysicalInvincibleColliderFill = false;

        /// <summary>
        /// Indicates whether to fill the color for projectile invincible collider.
        /// </summary>
        public bool colorProjectileInvincibleColliderFill = false;

        /// <summary>
        /// Indicates whether to fill the color for hit collider.
        /// </summary>
        public bool colorHitColliderFill = false;

        /// <summary>
        /// Indicates whether to fill the color for low hit box type.
        /// </summary>
        public bool colorLowHitBoxTypeFill = false;

        /// <summary>
        /// Indicates whether to fill the color for high hit box type.
        /// </summary>
        public bool colorHighHitBoxTypeFill = false;

        /// <summary>
        /// Indicates whether to fill the color for collision box.
        /// </summary>
        public bool colorCollisionBoxFill = false;

        /// <summary>
        /// Indicates whether to fill the color for hurt box throw.
        /// </summary>
        public bool colorHurtBoxThrowFill = false;

        /// <summary>
        /// Indicates whether to fill the color for hurt box not throw.
        /// </summary>
        public bool colorHurtBoxNotThrowFill = false;

        /// <summary>
        /// Indicates whether to fill the color for block box.
        /// </summary>
        public bool colorBlockBoxFill = false;
        #endregion

        #region trackable definitions
        /// <summary>
        /// The selected match type for the game.
        /// </summary>
        public MatchType SelectedMatchType { get; set; }

        /// <summary>
        /// The selected team mode index.
        /// </summary>
        public int SelectedTeamMode { get; set; }
        #endregion

        #region public properties
        /// <summary>
        /// The network input delay in milliseconds.
        /// </summary>
        public int networkInputDelay { get; set; }

        /// <summary>
        /// Indicates whether rollback is enabled.
        /// </summary>
        public bool rollbackEnabled { get; set; }

        /// <summary>
        /// The index of the selected challenge.
        /// </summary>
        public int selectedChallenge { get; set; }
        #endregion

        #region public instance methods
        /// <summary>
        /// Validates the story mode information, ensuring all character indices are valid.
        /// </summary>
        public virtual void ValidateStoryModeInformation()
        {
            // Implementation...
        }
        #endregion

        #region protected instance methods
        /// <summary>
        /// Validates a character story, ensuring all character and stage indices are valid.
        /// </summary>
        /// <param name="story">The character story to validate.</param>
        protected virtual void ValidateCharacterStory(CharacterStory story)
        {
            // Implementation...
        }
        #endregion
    }
}
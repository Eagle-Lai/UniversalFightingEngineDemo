using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the graphical user interface (GUI) settings for the game.
    /// Contains properties for various screens and fade durations.
    /// </summary>
    [Serializable]
    public class GameGUI : ICloneable
    {
        /// <summary>
        /// Indicates whether the game has a gauge.
        /// </summary>
        public bool hasGauge = true;

        /// <summary>
        /// Duration of the screen fade effect.
        /// </summary>
        public Fix64 screenFadeDuration = .5;

        /// <summary>
        /// Duration of the game fade effect.
        /// </summary>
        public Fix64 gameFadeDuration = .5;

        /// <summary>
        /// Duration of the round fade effect.
        /// </summary>
        public Fix64 roundFadeDuration = .5;

        /// <summary>
        /// Color used for the screen fade effect.
        /// </summary>
        public Color screenFadeColor = Color.black;

        /// <summary>
        /// Color used for the game fade effect.
        /// </summary>
        public Color gameFadeColor = Color.black;

        /// <summary>
        /// Color used for the round fade effect.
        /// </summary>
        public Color roundFadeColor = Color.black;

        /// <summary>
        /// Indicates whether to use a canvas scaler.
        /// </summary>
        public bool useCanvasScaler = false;

        /// <summary>
        /// Information regarding the canvas scaler settings.
        /// </summary>
        public CanvasScalerInformation canvasScaler = new CanvasScalerInformation();

        /// <summary>
        /// The introductory screen of the game.
        /// </summary>
        public IntroScreen introScreen;

        /// <summary>
        /// The main menu screen of the game.
        /// </summary>
        public MainMenuScreen mainMenuScreen;

        /// <summary>
        /// The options screen for game settings.
        /// </summary>
        public OptionsScreen optionsScreen;

        /// <summary>
        /// The credits screen displayed at the end of the game.
        /// </summary>
        public CreditsScreen creditsScreen;

        /// <summary>
        /// The pause screen displayed during gameplay.
        /// </summary>
        public PauseScreen pauseScreen;

        /// <summary>
        /// The character selection screen for choosing characters.
        /// </summary>
        public CharacterSelectionScreen characterSelectionScreen;

        /// <summary>
        /// The team selection screen for choosing teams.
        /// </summary>
        public CharacterSelectionScreen teamSelectionScreen;

        /// <summary>
        /// The stage selection screen for choosing battle stages.
        /// </summary>
        public StageSelectionScreen stageSelectionScreen;

        /// <summary>
        /// The loading screen displayed while a battle is loading.
        /// </summary>
        public LoadingBattleScreen loadingBattleScreen;

        /// <summary>
        /// The battle GUI displayed during combat.
        /// </summary>
        public BattleGUI battleGUI;

        /// <summary>
        /// The continue screen for story mode.
        /// </summary>
        public StoryModeContinueScreen storyModeContinueScreen;

        /// <summary>
        /// The game over screen for story mode.
        /// </summary>
        public StoryModeScreen storyModeGameOverScreen;

        /// <summary>
        /// The congratulations screen for story mode.
        /// </summary>
        public StoryModeScreen storyModeCongratulationsScreen;

        /// <summary>
        /// The versus mode screen for player battles.
        /// </summary>
        public VersusModeScreen versusModeScreen;

        /// <summary>
        /// The after battle screen for versus mode.
        /// </summary>
        public VersusModeAfterBattleScreen versusModeAfterBattleScreen;

#if !UFE_LITE
        /// <summary>
        /// The challenge mode screen.
        /// </summary>
        public ChallengeModeScreen challengeModeScreen;

        /// <summary>
        /// The overlay for challenge mode.
        /// </summary>
        public ChallengeMode challengeModeOverlay;

        /// <summary>
        /// The after battle screen for challenge mode.
        /// </summary>
        public ChallengeModeAfterBattleScreen challengeModeAfterBattleScreen;
#endif

#if !UFE_LITE && !UFE_BASIC
        /// <summary>
        /// The screen displayed when the connection is lost.
        /// </summary>
        public ConnectionLostScreen connectionLostScreen;

        /// <summary>
        /// Tools for replay mode.
        /// </summary>
        public ReplayMode replayTools;

        /// <summary>
        /// The host game screen for online play.
        /// </summary>
        public HostGameScreen hostGameScreen;

        /// <summary>
        /// The join game screen for online play.
        /// </summary>
        public JoinGameScreen joinGameScreen;

        /// <summary>
        /// The network connection screen for online settings.
        /// </summary>
        public NetworkConnectionScreen networkConnectionScreen;

        /// <summary>
        /// The network options screen for online settings.
        /// </summary>
        public NetworkOptionsScreen networkOptionsScreen;

        /// <summary>
        /// The room match screen for online play.
        /// </summary>
        public NetworkRoomMatchScreen roomMatchScreen;

        /// <summary>
        /// The Bluetooth game screen for local multiplayer.
        /// </summary>
        public BluetoothGameScreen bluetoothGameScreen;

        /// <summary>
        /// The Bluetooth host game screen for local multiplayer.
        /// </summary>
        public BluetoothHostGameScreen bluetoothHostGameScreen;

        /// <summary>
        /// The Bluetooth join game screen for local multiplayer.
        /// </summary>
        public BluetoothJoinGameScreen bluetoothJoinGameScreen;

        /// <summary>
        /// The random match screen for online play.
        /// </summary>
        public RandomMatchScreen randomMatchScreen;

        /// <summary>
        /// The after battle screen for online mode.
        /// </summary>
        public OnlineModeAfterBattleScreen onlineModeAfterBattleScreen;
#endif

        /// <summary>
        /// An array of custom screens defined by the user.
        /// </summary>
        public UFEScreen[] customScreens = new UFEScreen[0];

        /// <summary>
        /// Creates a clone of the current GameGUI instance.
        /// </summary>
        /// <returns>A cloned instance of GameGUI.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the options for a challenge mode in the game.
    /// </summary>
    [Serializable]
    public class ChallengeModeOptions : ICloneable
    {
        /// <summary>
        /// Indicates whether fade-in effect is enabled.
        /// </summary>
        public bool enableFadeIn;

        /// <summary>
        /// Duration of the fade-in effect.
        /// </summary>
        public Fix64 fadeInDuration = .5f;

        /// <summary>
        /// Delay before the challenge starts.
        /// </summary>
        public Fix64 startDelay = .5f;

        /// <summary>
        /// Name of the challenge.
        /// </summary>
        public string challengeName = "";

        /// <summary>
        /// Description of the challenge.
        /// </summary>
        public string description = "";

        /// <summary>
        /// Index of the stage for the challenge.
        /// </summary>
        public int stageIndex;

        /// <summary>
        /// Player 1's settings for the challenge.
        /// </summary>
        public PlayerStateSettings p1Settings = new PlayerStateSettings();

        /// <summary>
        /// Player 2's settings for the challenge.
        /// </summary>
        public PlayerStateSettings p2Settings = new PlayerStateSettings();

        /// <summary>
        /// Indicates whether a timer is enabled for the challenge.
        /// </summary>
        public bool enableTimer;

        /// <summary>
        /// Duration of the timer.
        /// </summary>
        public Fix64 timer = 5;

        /// <summary>
        /// Indicates whether the game speed should change during the challenge.
        /// </summary>
        public bool changeGameSpeed;

        /// <summary>
        /// Starting game speed.
        /// </summary>
        public Fix64 gameSpeedBegins = 0;

        /// <summary>
        /// Ending game speed.
        /// </summary>
        public Fix64 gameSpeedEnds = 5;

        /// <summary>
        /// Window for game speed adjustments.
        /// </summary>
        public Fix64 windowGameSpeed = 100;

        /// <summary>
        /// Sequence of actions to be performed during the challenge.
        /// </summary>
        public ActionSequence[] actionSequence = new ActionSequence[0];

        /// <summary>
        /// Non-sequential actions to be performed during the challenge.
        /// </summary>
        public ActionSequence[] nonSequentialActions = new ActionSequence[0];

        /// <summary>
        /// Instructions to follow when the challenge times out.
        /// </summary>
        public EndChallengeInstructions onTimeOut = EndChallengeInstructions.DisplayMenu;

        /// <summary>
        /// Custom screen to display on timeout.
        /// </summary>
        public UFEScreen timeOutCustomScreen;

        /// <summary>
        /// Index of the challenge to display on timeout.
        /// </summary>
        public int timeOutChallengeIndex;

        /// <summary>
        /// Instructions to follow when the challenge is successful.
        /// </summary>
        public EndChallengeInstructions onSuccess = EndChallengeInstructions.DisplayMenu;

        /// <summary>
        /// Indicates whether to skip the outro.
        /// </summary>
        public bool skipOutro;

        /// <summary>
        /// Indicates whether to skip the finisher.
        /// </summary>
        public bool skipFinisher;

        /// <summary>
        /// Custom screen to display on success.
        /// </summary>
        public UFEScreen successCustomScreen;

        /// <summary>
        /// Index of the challenge to display on success.
        /// </summary>
        public int successChallengeIndex;

        /// <summary>
        /// Delay after the challenge ends.
        /// </summary>
        public Fix64 endDelay = .5f;

        /// <summary>
        /// Indicates whether fade-out effect is enabled.
        /// </summary>
        public bool enableFadeOut;

        /// <summary>
        /// Duration of the fade-out effect.
        /// </summary>
        public Fix64 fadeOutDuration = .5f;

        /// <summary>
        /// Toggle for the challenge options.
        /// </summary>
        [HideInInspector] public bool challengeToggle;

        /// <summary>
        /// Toggle for the sequential actions list.
        /// </summary>
        [HideInInspector] public bool sequentialListToggle;

        /// <summary>
        /// Toggle for the non-sequential actions list.
        /// </summary>
        [HideInInspector] public bool nonSequentialListToggle;

        /// <summary>
        /// Toggle for the timer options.
        /// </summary>
        [HideInInspector] public bool timerToggle;

        /// <summary>
        /// Clones the current instance of ChallengeModeOptions.
        /// </summary>
        /// <returns>A cloned instance of ChallengeModeOptions.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
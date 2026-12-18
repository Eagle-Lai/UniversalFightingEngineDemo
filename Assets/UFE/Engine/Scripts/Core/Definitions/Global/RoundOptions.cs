using FPLibrary;
using System;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the options for a round in the game, including settings for timers, positions, and other gameplay mechanics.
    /// </summary>
    [System.Serializable]
    public class RoundOptions : ICloneable
    {
        /// <summary>
        /// The total number of rounds in the match.
        /// </summary>
        public int totalRounds = 3;

        /// <summary>
        /// Indicates whether a timer is used in the round.
        /// </summary>
        public bool hasTimer = true;

        /// <summary>
        /// The duration of the timer for the round.
        /// </summary>
        public Fix64 _timer = 99;

        /// <summary>
        /// The speed at which the timer counts down.
        /// </summary>
        public Fix64 _timerSpeed = 100;

        /// <summary>
        /// The starting X position of player 1.
        /// </summary>
        public FPVector _p1XPosition = new FPVector(-5, 0, 0);

        /// <summary>
        /// The starting X position of player 2.
        /// </summary>
        public FPVector _p2XPosition = new FPVector(5, 0, 0);

        /// <summary>
        /// The starting X rotation of player 1.
        /// </summary>
        public FPVector _p1XRotation = new FPVector(0, 90, 0);

        /// <summary>
        /// The starting X rotation of player 2.
        /// </summary>
        public FPVector _p2XRotation = new FPVector(0, -90, 0);

        /// <summary>
        /// The delay before the end of the game.
        /// </summary>
        public Fix64 _endGameDelay = 4;

        /// <summary>
        /// The delay before showing the menu after a round ends.
        /// </summary>
        public Fix64 _showMenuDelay = 3.5;

        /// <summary>
        /// The delay before ending the round.
        /// </summary>
        public Fix64 _endRoundDelay = 2;

        /// <summary>
        /// The delay before starting a new round.
        /// </summary>
        public Fix64 _newRoundDelay = 1;

        /// <summary>
        /// The delay before the match starts.
        /// </summary>
        public Fix64 _matchStartDelay = 2;

        /// <summary>
        /// The duration of slow motion effect during the round.
        /// </summary>
        public Fix64 _slowMoTimer = 3;

        /// <summary>
        /// The speed of the slow motion effect.
        /// </summary>
        public Fix64 _slowMoSpeed = .2;

        /// <summary>
        /// The delay before playing the intro.
        /// </summary>
        public Fix64 _playIntroDelay = .1;

        /// <summary>
        /// The duration of the dizzy state for players.
        /// </summary>
        public Fix64 _dizzyTime = 10;

        /// <summary>
        /// The audio clip to play when a player wins.
        /// </summary>
        public AudioClip victoryMusic;

        /// <summary>
        /// Indicates whether life points should be reset at the start of a new round.
        /// </summary>
        public bool resetLifePoints = true;

        /// <summary>
        /// Indicates whether player positions should be reset at the start of a new round.
        /// </summary>
        public bool resetPositions = true;

        /// <summary>
        /// Indicates whether players can start moving at the beginning of the round.
        /// </summary>
        public bool allowMovementStart = true;

        /// <summary>
        /// Indicates whether to add minimum juggle force on the last hit.
        /// </summary>
        public bool addMinJuggleForceOnLastHit = true;

        /// <summary>
        /// Indicates whether players can move at the end of the round.
        /// </summary>
        public bool allowMovementEnd = true;

        /// <summary>
        /// Indicates whether to play intros for both players at the same time.
        /// </summary>
        public bool playIntrosAtSameTime = false;

        /// <summary>
        /// Indicates whether to inhibit gauge gain during the round.
        /// </summary>
        public bool inhibitGaugeGain = true;

        /// <summary>
        /// Indicates whether to enable slow motion effect on a knockout.
        /// </summary>
        public bool slowMotionKO = true;

        /// <summary>
        /// Indicates whether to enable camera zoom effect on a knockout.
        /// </summary>
        public bool cameraZoomKO = true;

        /// <summary>
        /// Indicates whether to allow a finishing move at the end of the round.
        /// </summary>
        public bool allowFinishingMove = false;

        /// <summary>
        /// Indicates whether to freeze the camera after the outro.
        /// </summary>
        public bool freezeCamAfterOutro = true;

        /// <summary>
        /// Creates a clone of the current RoundOptions instance.
        /// </summary>
        /// <returns>A new instance of RoundOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
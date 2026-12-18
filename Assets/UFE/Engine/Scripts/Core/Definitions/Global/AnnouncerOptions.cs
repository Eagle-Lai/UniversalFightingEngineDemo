using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Represents the options for the announcer in the game, including audio clips for various events.
    /// </summary>
    [System.Serializable]
    public class AnnouncerOptions
    {
        /// <summary>
        /// The name of the announcer.
        /// </summary>
        [HideInInspector] public string announcerName = string.Empty;

        /// <summary>
        /// Audio clip for the first round.
        /// </summary>
        public AudioClip round1;

        /// <summary>
        /// Audio clip for the second round.
        /// </summary>
        public AudioClip round2;

        /// <summary>
        /// Audio clip for the third round.
        /// </summary>
        public AudioClip round3;

        /// <summary>
        /// Audio clip for other rounds.
        /// </summary>
        public AudioClip otherRounds;

        /// <summary>
        /// Audio clip for the final round.
        /// </summary>
        public AudioClip finalRound;

        /// <summary>
        /// Audio clip for the fight announcement.
        /// </summary>
        public AudioClip fight;

        /// <summary>
        /// Audio clip for when player 1 wins.
        /// </summary>
        public AudioClip player1Wins;

        /// <summary>
        /// Audio clip for when player 2 wins.
        /// </summary>
        public AudioClip player2Wins;

        /// <summary>
        /// Audio clip for a perfect win.
        /// </summary>
        public AudioClip perfect;

        /// <summary>
        /// Audio clip for the first hit announcement.
        /// </summary>
        public AudioClip firstHit;

        /// <summary>
        /// Audio clip for a counter hit announcement.
        /// </summary>
        public AudioClip counterHit;

        /// <summary>
        /// Audio clip for a parry announcement.
        /// </summary>
        public AudioClip parry;

        /// <summary>
        /// Audio clip for when time is over.
        /// </summary>
        public AudioClip timeOver;

        /// <summary>
        /// Audio clip for a knockout announcement.
        /// </summary>
        public AudioClip ko;

        /// <summary>
        /// Array of combo announcer options.
        /// </summary>
        public ComboAnnouncer[] combos;
    }
}
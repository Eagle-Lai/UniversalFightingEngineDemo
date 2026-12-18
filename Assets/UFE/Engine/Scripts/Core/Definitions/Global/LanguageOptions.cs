using System;

namespace UFE3D
{
    /// <summary>
    /// Represents the language options for the game, including various UI strings.
    /// </summary>
    [System.Serializable]
    public class LanguageOptions : ICloneable
    {
        /// <summary>
        /// The name of the language.
        /// </summary>
        public string languageName = "English";

        /// <summary>
        /// The text for the start button.
        /// </summary>
        public string start = "Start";

        /// <summary>
        /// The text for the options menu.
        /// </summary>
        public string options = "Options";

        /// <summary>
        /// The text for the credits screen.
        /// </summary>
        public string credits = "Credits";

        /// <summary>
        /// The text prompting the user to select their character.
        /// </summary>
        public string selectYourCharacter = "Select Your Character";

        /// <summary>
        /// The text prompting the user to select their stage.
        /// </summary>
        public string selectYourStage = "Select Your Stage";

        /// <summary>
        /// The text for indicating the current round.
        /// </summary>
        public string round = "Round %round%";

        /// <summary>
        /// The text for the final round.
        /// </summary>
        public string finalRound = "Final Round";

        /// <summary>
        /// The text for the fight action.
        /// </summary>
        public string fight = "Fight!";

        /// <summary>
        /// The text for the first hit notification.
        /// </summary>
        public string firstHit = "First Hit!";

        /// <summary>
        /// The text for indicating when a combo is being executed (use %number% to show combo hits or %damage% to show total damage).
        /// </summary>
        public string combo = "%number% hit combo!";

        /// <summary>
        /// The text for the parry action.
        /// </summary>
        public string parry = "Parry!";

        /// <summary>
        /// The text for a counter hit.
        /// </summary>
        public string counterHit = "Counter!";

        /// <summary>
        /// The text for victory notification.
        /// </summary>
        public string victory = "%character% wins!";

        /// <summary>
        /// The text indicating the challenge begins.
        /// </summary>
        public string challengeBegins = "Start!";

        /// <summary>
        /// The text for challenge failure.
        /// </summary>
        public string challengeFail = "Failed!";

        /// <summary>
        /// The text for challenge success.
        /// </summary>
        public string challengeSuccess = "Success!";

        /// <summary>
        /// The text for when time is over.
        /// </summary>
        public string timeOver = "Time Over";

        /// <summary>
        /// The text for a perfect round.
        /// </summary>
        public string perfect = "Perfect!";

        /// <summary>
        /// The text for rematch option.
        /// </summary>
        public string rematch = "Rematch";

        /// <summary>
        /// The text for quitting the game.
        /// </summary>
        public string quit = "Quit";

        /// <summary>
        /// The text for a knockout.
        /// </summary>
        public string ko = "K.O.";

        /// <summary>
        /// The text for a draw result.
        /// </summary>
        public string draw = "Draw";

        /// <summary>
        /// Indicates if this language option is the default selection.
        /// </summary>
        public bool defaultSelection;

        /// <summary>
        /// Creates a clone of the current LanguageOptions instance.
        /// </summary>
        /// <returns>A new instance of LanguageOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
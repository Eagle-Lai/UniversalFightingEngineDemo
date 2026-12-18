using FPLibrary;
using System;

namespace UFE3D
{
    /// <summary>
    /// Represents the type of team mode in the game.
    /// </summary>
    public enum TeamType
    {
        /// <summary>
        /// Tag team mode where players tag in and out.
        /// </summary>
        Tag,

        /// <summary>
        /// All active team mode where all characters are active simultaneously.
        /// </summary>
        AllActive
    }

    /// <summary>
    /// Class representing options for team modes, including team names and toggles.
    /// </summary>
    [System.Serializable]
    public class TeamModeOptions : ICloneable
    {
        /// <summary>
        /// The name of the team mode.
        /// </summary>
        public string modeName;

        /// <summary>
        /// Array of teams participating in the mode.
        /// </summary>
        public Team[] teams = new Team[2];

        /// <summary>
        /// Toggle to enable or disable teams.
        /// </summary>
        public bool teamsToggle;

        /// <summary>
        /// Creates a clone of the current TeamModeOptions instance.
        /// </summary>
        /// <returns>A cloned instance of TeamModeOptions.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }

    /// <summary>
    /// Class representing a team, including its characters and properties.
    /// </summary>
    [System.Serializable]
    public class Team : ICloneable
    {
        /// <summary>
        /// Array of characters in the team.
        /// </summary>
        public CharacterTeamController[] characters = new CharacterTeamController[1];

        /// <summary>
        /// The name of the team.
        /// </summary>
        public string teamName;

        /// <summary>
        /// The type of the team (Tag or AllActive).
        /// </summary>
        public TeamType teamType;

        /// <summary>
        /// Toggle to enable or disable characters in the team.
        /// </summary>
        public bool charactersToggle;

        /// <summary>
        /// Creates a clone of the current Team instance.
        /// </summary>
        /// <returns>A cloned instance of Team.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }

    /// <summary>
    /// Class representing a character controller within a team.
    /// </summary>
    [System.Serializable]
    public class CharacterTeamController : ICloneable
    {
        /// <summary>
        /// The player controller associated with this character.
        /// </summary>
        public PlayerController player = PlayerController.Player1;

        /// <summary>
        /// Indicates whether the game ends when this character dies.
        /// </summary>
        public bool endWhenDies = false;

        /// <summary>
        /// The spawn position of the character in the game world.
        /// </summary>
        public FPVector spawnPosition;

        /// <summary>
        /// Creates a clone of the current CharacterTeamController instance.
        /// </summary>
        /// <returns>A cloned instance of CharacterTeamController.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
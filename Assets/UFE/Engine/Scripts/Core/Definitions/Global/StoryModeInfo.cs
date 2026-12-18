using System.Collections.Generic;

namespace UFE3D
{
    /// <summary>
    /// Represents a dictionary of character stories indexed by an integer.
    /// </summary>
    [System.Serializable]
    public class CharacterStories : SerializableDictionary<int, CharacterStory> { }

    /// <summary>
    /// Contains settings and information for the story mode.
    /// </summary>
    [System.Serializable]
    public class StoryMode
    {
        /// <summary>
        /// Indicates whether to use the same story for all characters.
        /// </summary>
        public bool useSameStoryForAllCharacters;

        /// <summary>
        /// Indicates whether characters can fight against themselves.
        /// </summary>
        public bool canCharactersFightAgainstThemselves;

        /// <summary>
        /// The default story to be used in story mode.
        /// </summary>
        public CharacterStory defaultStory;

        /// <summary>
        /// List of selectable characters in story mode.
        /// </summary>
        public List<int> selectableCharactersInStoryMode = new List<int>();

        /// <summary>
        /// List of selectable characters in versus mode.
        /// </summary>
        public List<int> selectableCharactersInVersusMode = new List<int>();

        /// <summary>
        /// Dictionary of character stories.
        /// </summary>
        public CharacterStories characterStories = new CharacterStories();
    }

    /// <summary>
    /// Represents a battle in story mode, including pre- and post-battle conversations.
    /// </summary>
    [System.Serializable]
    public class StoryModeBattle
    {
        /// <summary>
        /// Conversation that occurs before the battle.
        /// </summary>
        public StoryModeScreen conversationBeforeBattle;

        /// <summary>
        /// Conversation that occurs after the battle.
        /// </summary>
        public StoryModeScreen conversationAfterBattle;

        /// <summary>
        /// Index of the opponent character.
        /// </summary>
        public int opponentCharacterIndex;

        /// <summary>
        /// List of possible stage indexes for the battle.
        /// </summary>
        public List<int> possibleStagesIndexes = new List<int>();
    }

    /// <summary>
    /// Represents a group of fights with specific settings.
    /// </summary>
    [System.Serializable]
    public class FightsGroup
    {
        /// <summary>
        /// Maximum number of fights in the group.
        /// </summary>
        public int maxFights = 4;

        /// <summary>
        /// The mode of the fights group.
        /// </summary>
        public FightsGroupMode mode = FightsGroupMode.FightAgainstAllOpponentsInTheGroupInRandomOrder;

        /// <summary>
        /// Name of the fights group.
        /// </summary>
        public string name = string.Empty;

        /// <summary>
        /// Array of opponents in the fights group.
        /// </summary>
        public StoryModeBattle[] opponents = new StoryModeBattle[0];

        /// <summary>
        /// Indicates whether to show opponents in the editor.
        /// </summary>
        public bool showOpponentsInEditor;
    }

    /// <summary>
    /// Defines the modes available for fights groups.
    /// </summary>
    public enum FightsGroupMode
    {
        FightAgainstSeveralOpponentsInTheGroupInRandomOrder,
        FightAgainstAllOpponentsInTheGroupInRandomOrder,
        FightAgainstAllOpponentsInTheGroupInTheDefinedOrder
    }

    /// <summary>
    /// Represents the story of a character, including opening and ending screens and fight groups.
    /// </summary>
    [System.Serializable]
    public class CharacterStory
    {
        /// <summary>
        /// The opening screen of the character's story.
        /// </summary>
        public StoryModeScreen opening;

        /// <summary>
        /// The ending screen of the character's story.
        /// </summary>
        public StoryModeScreen ending;

        /// <summary>
        /// Array of fight groups in the character's story.
        /// </summary>
        public FightsGroup[] fightsGroups = new FightsGroup[0];

        /// <summary>
        /// Indicates whether to show the story in the editor.
        /// </summary>
        public bool showStoryInEditor;
    }

    /// <summary>
    /// Contains information about the story mode for a character, including battle information and defeated opponents.
    /// </summary>
    public class StoryModeInfo
    {
        /// <summary>
        /// The information about the character story.
        /// </summary>
        public CharacterStory characterStory = null;

        /// <summary>
        /// Indicates whether the character can fight against themselves in story mode.
        /// </summary>
        public bool canFightAgainstSelf = false;

        /// <summary>
        /// The index of the current fight group.
        /// </summary>
        public int currentGroup = 0;

        /// <summary>
        /// The index of the current battle in the current group.
        /// </summary>
        public int currentBattle = 0;

        /// <summary>
        /// The information about the current battle.
        /// </summary>
        public StoryModeBattle currentBattleInformation = null;

        /// <summary>
        /// The indexes of characters that have been defeated in the current group.
        /// </summary>
        public HashSet<int> defeatedOpponents = new HashSet<int>();
    }
}
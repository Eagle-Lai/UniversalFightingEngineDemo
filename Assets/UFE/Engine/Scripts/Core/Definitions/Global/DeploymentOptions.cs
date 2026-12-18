using System.Collections.Generic;

namespace UFE3D
{
    /// <summary>
    /// Represents the deployment options for the game, including settings for deployment type,
    /// selected stage, controllers, AI behaviors, active characters, deployment mode, and loading screen behavior.
    /// </summary>
    [System.Serializable]
    public class DeploymentOptions
    {
        /// <summary>
        /// The type of deployment (e.g., versus, challenge).
        /// </summary>
        public DeploymentType deploymentType;

        //public MatchType matchType;

        /// <summary>
        /// The index of the selected stage.
        /// </summary>
        public int selectedStageIndex = 0;

        /// <summary>
        /// A list of input sources for the controllers.
        /// </summary>
        public List<CharacterInputSource> controllers = new List<CharacterInputSource>() { 0, 0 };

        /// <summary>
        /// A list of simple AI behaviors for the characters.
        /// </summary>
        public List<SimpleAIBehaviour> simpleAIBehaviours = new List<SimpleAIBehaviour>() { null, null };

        /// <summary>
        /// A list of active characters in the deployment.
        /// </summary>
        public List<CharacterInfo> activeCharacters = new List<CharacterInfo>() { null, null };

        /// <summary>
        /// The selected team mode (e.g., single, team).
        /// </summary>
        public int selectedTeamMode = 0;

        /// <summary>
        /// Indicates whether to skip the loading screen.
        /// </summary>
        public bool skipLoadingScreen = false;
    }
}
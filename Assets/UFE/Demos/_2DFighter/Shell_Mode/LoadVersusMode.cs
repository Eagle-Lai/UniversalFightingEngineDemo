using UFE3D;
using UnityEngine;
using UnityEngine.SceneManagement;

public class LoadVersusMode : MonoBehaviour
{
    [GameConfig.ConfigId(typeof(GlobalInfo))]
    public string globalConfigFileId;
    private GlobalInfo globalConfigFile => GameConfig.GameTables.Models.Get<GlobalInfo>(globalConfigFileId);
    [GameConfig.ConfigId(typeof(UFE3D.CharacterInfo))]
    public string P1SelectedCharId;
    private UFE3D.CharacterInfo P1SelectedChar => GameConfig.GameTables.Models.Get<UFE3D.CharacterInfo>(P1SelectedCharId);
    public CharacterInputSource player1Inputs;
    [GameConfig.ConfigId(typeof(UFE3D.CharacterInfo))]
    public string P2SelectedCharId;
    private UFE3D.CharacterInfo P2SelectedChar => GameConfig.GameTables.Models.Get<UFE3D.CharacterInfo>(P2SelectedCharId);
    public CharacterInputSource player2Inputs;
    public int selectedStage;
    public string UFESceneName;

    public void LoadUFEScene()
    {
        globalConfigFile.deploymentOptions.deploymentType = DeploymentType.VersusMode;

        globalConfigFile.deploymentOptions.activeCharacters[0] = P1SelectedChar;
        globalConfigFile.deploymentOptions.activeCharacters[1] = P2SelectedChar;
        globalConfigFile.deploymentOptions.controllers[0] = player1Inputs;
        globalConfigFile.deploymentOptions.controllers[1] = player2Inputs;

        globalConfigFile.selectedStage = globalConfigFile.stages[selectedStage];

        SceneManager.LoadScene(UFESceneName);
    }
}

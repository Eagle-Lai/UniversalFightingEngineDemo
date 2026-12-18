using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public class GlobalEditorWindow : UFEEditorWindow
    {
        public static GlobalEditorWindow window;
        public static GlobalInfo sentGlobalInfo;

        private GlobalInfo globalInfo;

        private bool autoSave;
        private bool advancedOptions;
        private bool preloadOptions;
        private bool cameraOptions;
        private bool matchOptions;
        private bool characterRotationOptions;
        private bool languageOptions;
        private bool guiScreensOptions;
        private bool guiCustomScreensOptions;
        private bool screenOptions;
        private bool roundOptions;
        private bool bounceOptions;
        private bool counterHitOptions;
        private bool comboOptions;
        private bool debugOptions;
        private bool aiOptions;
        private bool blockOptions;
        private bool knockDownOptions;
        private bool hitOptions;
        private bool inputsOptions;
        private bool networkOptions;
        private bool player1InputOptions;
        private bool player2InputOptions;
        private bool cInputOptions;
        private bool touchControllerOptions;
        private bool stageOptions;
        private bool storyModeOptions;
        private bool trainingModeOptions;
        private bool challengeModeOptions;
        private int challengeFilterP1;
        private int challengeFilterP2;
        private string challengeDescription;
        private string[] characterList;
        private string[] stageList;
        private bool storyModeSelectableCharactersInStoryModeOptions;
        private bool storyModeSelectableCharactersInVersusModeOptions;
        private bool characterOptions;

        [MenuItem("Window/UFE/Global Editor", false, 0)]
        public static void Initialize()
        {
            Initialize(true);
        }

        public static void Initialize(bool newWindow)
        {
            if (newWindow)
                window = EditorWindow.CreateInstance<GlobalEditorWindow>();
            else
                window = EditorWindow.GetWindow<GlobalEditorWindow>(false, "Global Editor", true);

            window.Show();
            window.Populate();
        }

        public override void Populate()
        {
            base.Populate();

            if (sentGlobalInfo != null)
            {
                ExcelConfig.Select(sentGlobalInfo);
                globalInfo = sentGlobalInfo;
                sentGlobalInfo = null;

                if (lockSelection && globalInfo != null)
                    GlobalEditorWindow.Initialize(true);
            }

            if (lockSelection && globalInfo != null)
                return;

            this.titleContent = new GUIContent("Global", (Texture)Resources.Load("Icons/Global"));

            GameConfig.ConfigRecord[] selection = ExcelConfig.Filter(typeof(GlobalInfo), SelectionMode.Assets);
            if (selection.Length > 0)
            {
                if (selection[0] == null) return;
                globalInfo = (GlobalInfo)selection[0];
            }

            UFE.IsControlFreak1Installed = UFE.IsInstalled("TouchController");
            UFE.IsControlFreak2Installed = UFE.IsInstalled("ControlFreak2.UFEBridge");
            UFE.IsControlFreakInstalled = UFE.IsControlFreak1Installed || UFE.IsControlFreak2Installed;
            UFE.IsRewiredInstalled = UFE.IsInstalled("Rewired.Integration.UniversalFightingEngine.RewiredUFEInputManager");
            UFE.IsCInputInstalled = UFE.IsInstalled("cInput");

#if UFE_LITE
			UFE.IsAiAddonInstalled = false;
#else
            UFE.IsAiAddonInstalled = UFE.IsInstalled("RuleBasedAI");
#endif

#if UFE_LITE || UFE_BASIC
			UFE.IsPhotonInstalled = false;
            UFE.IsMirrorInstalled = false;
			UFE.IsBluetoothAddonInstalled = false;
			UFE.IsNetworkAddonInstalled = false;
#else
            UFE.IsPhotonInstalled = UFE.IsInstalled("PhotonMultiplayerAPI");
            UFE.IsMirrorInstalled = UFE.IsInstalled("MirrorMultiplayerAPI");
            UFE.IsBluetoothAddonInstalled = UFE.IsInstalled("BluetoothMultiplayerAPI");
            UFE.IsNetworkAddonInstalled = UFE.IsPhotonInstalled || UFE.IsMirrorInstalled;
#endif

            //versionUpdate();
        }

        public override void OnGUI()
        {
            base.OnGUI();
            if (globalInfo == null)
            {
                GUILayout.BeginHorizontal("GroupBox");
                GUILayout.Label("Select a Global Configuration file\nor create a new one.", UFEEditorUIStyle.LabelStyle);
                GUILayout.EndHorizontal();
                EditorGUILayout.Space();
                if (GUILayout.Button("Create new Global Configuration"))
                    ExcelConfig.Create<GlobalInfo>();

                globalInfo = (GlobalInfo)ExcelConfig.Field("Or open an existing one:", globalInfo, typeof(GlobalInfo), false);
                return;
            }

            globalInfo = (GlobalInfo)UFEGUILayout.EditorHeader(globalInfo, ref autoSave);

            EditorGUILayout.BeginVertical(UFEEditorUIStyle.TitleStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
#if !UFE_LITE && !UFE_BASIC
                    EditorGUILayout.LabelField("", globalInfo.gameName == "" ? "Universal Fighting Engine" : globalInfo.gameName + " " + (globalInfo.gameplayType == GameplayType._2DFighter ? "(2D)" : "(3D)"), UFEEditorUIStyle.TitleGUIStyle, GUILayout.Height(32));
#else
					EditorGUILayout.LabelField("", globalInfo.gameName == ""? "Universal Fighting Engine" : globalInfo.gameName, UFEEditorUIStyle.TitleGUIStyle, GUILayout.Height(32));
#endif
                    UFEGUILayout.PaneOptions("global:start");
                    lockSelection = GUILayout.Toggle(lockSelection, GUIContent.none, UFEEditorUIStyle.LockButtonStyle);
                }
                EditorGUILayout.EndHorizontal();
            }
            EditorGUILayout.EndVertical();

            scrollPos = EditorGUILayout.BeginScrollView(scrollPos);
            {
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
                {
                    EditorGUIUtility.labelWidth = 120;
#if !UFE_LITE && !UFE_BASIC
                    globalInfo.gameplayType = (GameplayType)UFEEditorGUILayout.EnumPopup("Gameplay Type:", globalInfo.gameplayType, globalInfo);
#endif
                    globalInfo.gameName = UFEEditorGUILayout.TextField("Project Name:", globalInfo.gameName, globalInfo);

                    globalInfo.deploymentOptions.deploymentType = (DeploymentType)UFEEditorGUILayout.EnumPopup("Deployment:", globalInfo.deploymentOptions.deploymentType, globalInfo);
                    if (globalInfo.deploymentOptions.deploymentType != DeploymentType.FullInterface)
                    {
                        EditorGUILayout.Space();
                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 150;
                        if (globalInfo.deploymentOptions.deploymentType == DeploymentType.ChallengeMode)
                        {
#if UFE_LITE
                            GUILayout.BeginHorizontal("GroupBox");
                            GUILayout.Label("Challenges not available in this license", "CN EntryWarn");
                            GUILayout.EndHorizontal();
#else

                            int arraySize = globalInfo.challengeModeOptions.Length;
                            if (arraySize > 0)
                            {
                                string[] challengeSelect = new string[arraySize];
                                for (int i = 0; i < globalInfo.challengeModeOptions.Length; i++)
                                {
                                    if (globalInfo.challengeModeOptions[i].challengeName != "")
                                    {
                                        challengeSelect[i] = (i + 1) + ". " + globalInfo.challengeModeOptions[i].challengeName;
                                    }
                                    else
                                    {
                                        challengeSelect[i] = "No name";
                                    }
                                }
                                globalInfo.selectedChallenge = EditorGUILayout.Popup("Selected Challenge:", globalInfo.selectedChallenge, challengeSelect);
                            }
                            else
                            {
                                GUILayout.BeginHorizontal("GroupBox");
                                GUILayout.Label("No challenges found", "CN EntryWarn");
                                GUILayout.EndHorizontal();
                            }
#endif
                        }
                        else
                        {
                            if (stageList == null || stageList.Length != globalInfo.stages.Length + 1)
                            {
                                stageList = new string[globalInfo.stages.Length];
                                for (int y = 0; y < globalInfo.stages.Length; y++)
                                {
                                    stageList[y] = globalInfo.stages[y].stageName;
                                }
                            }
                            globalInfo.deploymentOptions.selectedStageIndex = EditorGUILayout.Popup("Stage:", globalInfo.deploymentOptions.selectedStageIndex, stageList);

                            globalInfo.deploymentOptions.activeCharacters[0] = (UFE3D.CharacterInfo)UFEEditorGUILayout.ObjectField("Player 1 Character:", globalInfo.deploymentOptions.activeCharacters[0], typeof(UFE3D.CharacterInfo), globalInfo);
                            globalInfo.deploymentOptions.controllers[0] = (CharacterInputSource)UFEEditorGUILayout.EnumPopup("Player 1 Controller:", globalInfo.deploymentOptions.controllers[0], globalInfo);
                            if (globalInfo.deploymentOptions.controllers[0] == CharacterInputSource.SimpleAI)
                            {
                                globalInfo.deploymentOptions.simpleAIBehaviours[0] = (SimpleAIBehaviour)UFEEditorGUILayout.ObjectField("Simple A.I. Behaviour:", globalInfo.deploymentOptions.simpleAIBehaviours[0], typeof(SimpleAIBehaviour), globalInfo);
                                if (globalInfo.deploymentOptions.simpleAIBehaviours[0] == null)
                                {
                                    if (UFEGUILayout.StyledButton("Create Simple A.I. File"))
                                    {
                                        SimpleAIBehaviour newAIFile = new SimpleAIBehaviour();
                                        ExcelConfig.Create<SimpleAIBehaviour>(newAIFile);
                                        globalInfo.deploymentOptions.simpleAIBehaviours[0] = newAIFile;
                                        EditorUtility.FocusProjectWindow();
                                        ExcelConfig.Select(newAIFile);
                                    }
                                }
                            }
                            EditorGUILayout.Space();

                            globalInfo.deploymentOptions.activeCharacters[1] = (UFE3D.CharacterInfo)UFEEditorGUILayout.ObjectField("Player 2 Character:", globalInfo.deploymentOptions.activeCharacters[1], typeof(UFE3D.CharacterInfo), globalInfo);
                            globalInfo.deploymentOptions.controllers[1] = (CharacterInputSource)UFEEditorGUILayout.EnumPopup("Player 2 Controller:", globalInfo.deploymentOptions.controllers[1], globalInfo);
                            if (globalInfo.deploymentOptions.controllers[1] == CharacterInputSource.SimpleAI)
                            {
                                globalInfo.deploymentOptions.simpleAIBehaviours[1] = (SimpleAIBehaviour)UFEEditorGUILayout.ObjectField("Simple A.I. Behaviour:", globalInfo.deploymentOptions.simpleAIBehaviours[1], typeof(SimpleAIBehaviour), globalInfo);
                                if (globalInfo.deploymentOptions.simpleAIBehaviours[1] == null)
                                {
                                    if (UFEGUILayout.StyledButton("Create Simple A.I. File"))
                                    {
                                        SimpleAIBehaviour newAIFile = new SimpleAIBehaviour();
                                        ExcelConfig.Create<SimpleAIBehaviour>(newAIFile);
                                        globalInfo.deploymentOptions.simpleAIBehaviours[1] = newAIFile;
                                        EditorUtility.FocusProjectWindow();
                                        ExcelConfig.Select(newAIFile);
                                    }
                                }
                            }
                            EditorGUILayout.Space();

                            globalInfo.deploymentOptions.skipLoadingScreen = UFEEditorGUILayout.Toggle("Skip Loading Screen", globalInfo.deploymentOptions.skipLoadingScreen, globalInfo);
                        }
                        EditorGUIUtility.labelWidth = 150;
                        EditorGUI.indentLevel -= 1;
                        EditorGUILayout.Space();
                        EditorGUILayout.EndVertical();
                    }
                    EditorGUIUtility.labelWidth = 150;
                }
                EditorGUILayout.EndVertical();

                // Debug Options
                DebugOptionsUI.Edit(
                    ref debugOptions,
                    globalInfo
                );

                // AI Options
                AIOptionsUI.Edit(
                    ref aiOptions,
                    position,
                    globalInfo,
                    globalInfo.aiOptions
                );

                // Camera Options
                CameraOptionsUI.Edit(
                    ref cameraOptions,
                    globalInfo
                );

                // Match Options
                MatchOptionsUI.Edit(
                    ref matchOptions,
                    ref characterRotationOptions,
                    ref roundOptions,
                    ref counterHitOptions,
                    ref comboOptions,
                    ref bounceOptions,
                    ref blockOptions,
                    ref knockDownOptions,
                    ref hitOptions,
                    globalInfo
                );

                // GUI Options
                GUIOptionsUI.Edit(
                    ref screenOptions,
                    ref guiScreensOptions,
                    ref guiCustomScreensOptions,
                    ref languageOptions,
                    ref storyModeOptions,
                    globalInfo,
                    globalInfo.gameGUI,
                    OpenGUICanvas
                );

                // Inputs
                GlobalInputOptionsUI.Edit(
                    ref inputsOptions,
                    ref player1InputOptions,
                    ref player2InputOptions,
                    ref cInputOptions,
                    ref touchControllerOptions,
                    globalInfo
                );

                // Characters
                CharactersOptionsUI.Edit(
                    ref characterOptions,
                    globalInfo
                );

                // Stages
                StagesOptionsUI.Edit(
                    ref stageOptions,
                    globalInfo
                );

                // Story Mode Options
                StoryModeOptionsUI.Edit(
                    ref storyModeOptions,
                    ref storyModeSelectableCharactersInStoryModeOptions,
                    ref storyModeSelectableCharactersInVersusModeOptions,
                    globalInfo,
                    OpenGUICanvas
                );

                // Training Mode Options
                TrainingModeOptionsUI.Edit(
                    ref trainingModeOptions,
                    globalInfo,
                    globalInfo.trainingModeOptions,
                    PlayerSettings
                );

                // Challenge Mode Options
#if UFE_LITE
                EditorGUI.BeginDisabledGroup(true);
                {
#endif
                ChallengeModeOptionsUI.Edit(
                ref challengeModeOptions,
                ref challengeFilterP1,
                ref challengeFilterP2,
                ref challengeDescription,
                position,
                ref characterList,
                ref stageList,
                globalInfo,
                PlayerSettings
            );
#if UFE_LITE
                }
                EditorGUI.EndDisabledGroup();
#endif

                // Network Options
#if UFE_LITE || UFE_BASIC
                EditorGUI.BeginDisabledGroup(true);{
#endif
                NetworkOptionsUI.Edit(
                    ref networkOptions,
                    globalInfo,
                    globalInfo.networkOptions
                );
#if UFE_LITE || UFE_BASIC
            }EditorGUI.EndDisabledGroup();
#endif

                // Preload Options
                PreloadOptionsUI.Edit(
                    ref preloadOptions,
                    globalInfo
                );

                // Advanced Options
                AdvancedOptionsUI.Edit(
                    ref advancedOptions,
                    globalInfo
                );
            }
            EditorGUILayout.EndScrollView();


            Repaint();

            if (GUI.changed)
                ExcelConfig.Changed(globalInfo,autoSave);
        }

        public void OpenGUICanvas(UFEScreen screen)
        {
            /*
            System.Reflection.Assembly assembly = typeof(UnityEditor.EditorWindow).Assembly;
            System.Type type = assembly.GetType("UnityEditor.SceneView");
            EditorWindow sceneView = EditorWindow.GetWindow(type);
            sceneView.Focus();
			*/

            AssetDatabase.OpenAsset(screen);
            FocusWindowIfItsOpen<SceneView>();
        }

        private static void PlayerSettings(PlayerStateSettings playerSettings, int player, bool trainingOptions, GlobalInfo globalInfo)
        {
            playerSettings.editorToggle = UFEEditorGUILayout.Foldout(playerSettings.editorToggle, "Player " + player + " Settings", globalInfo);
            if (playerSettings.editorToggle)
            {
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                EditorGUILayout.Space();
                EditorGUI.indentLevel += 1;

                if (!trainingOptions)
                {
                    playerSettings.character = (UFE3D.CharacterInfo)UFEEditorGUILayout.ObjectField("Character:", playerSettings.character, typeof(UFE3D.CharacterInfo), globalInfo);

                    playerSettings.overrideSpawnPosition = UFEEditorGUILayout.Toggle("Override Position", playerSettings.overrideSpawnPosition, globalInfo);
                    if (playerSettings.overrideSpawnPosition)
                        playerSettings.spawnPosition = UFEEditorGUILayout.FPVectorField("New Position:", playerSettings.spawnPosition, globalInfo);

                    EditorGUILayout.Space();
                }

                playerSettings.lifeInfo = UFEEditorUtilities.MeterSettings(playerSettings.lifeInfo, "Life", globalInfo);

                playerSettings.gaugeSettingsToggle = UFEEditorGUILayout.Foldout(playerSettings.gaugeSettingsToggle, "Gauge Settings (" + playerSettings.gaugeInfos.Length + ")", globalInfo);
                if (playerSettings.gaugeSettingsToggle)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);

                    EditorGUIUtility.labelWidth = 200;
                    EditorGUI.indentLevel += 1;
                    EditorGUILayout.Space();

                    for (int i = 0; i < playerSettings.gaugeInfos.Length; i++)
                    {
                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                        EditorGUILayout.Space();
                        EditorGUILayout.BeginHorizontal();
                        playerSettings.gaugeInfos[i].gaugeId = (GaugeId)UFEEditorGUILayout.EnumPopup("Gauge Id:", playerSettings.gaugeInfos[i].gaugeId, globalInfo);
                        if (GUILayout.Button("", "PaneOptions"))
                        {
                            UFEGUILayout.PaneOptions<GaugeInfo>(globalInfo, playerSettings.gaugeInfos, playerSettings.gaugeInfos[i], delegate (GaugeInfo[] newElement) { playerSettings.gaugeInfos = newElement; });
                        }
                        EditorGUILayout.EndHorizontal();

                        playerSettings.gaugeInfos[i] = UFEEditorUtilities.MeterSettings(playerSettings.gaugeInfos[i], "Gauge", globalInfo) as GaugeInfo;

                        EditorGUILayout.Space();
                        EditorGUILayout.EndVertical();
                    }

                    if (UFEGUILayout.StyledButton("New Gauge Settings", globalInfo))
                        playerSettings.gaugeInfos = UFEGUILayout.AddElement<GaugeInfo>(playerSettings.gaugeInfos, new GaugeInfo());

                    EditorGUI.indentLevel -= 1;
                    EditorGUILayout.Space();
                    EditorGUIUtility.labelWidth = 180;

                    EditorGUILayout.EndVertical();
                }
                EditorGUILayout.Space();

                if (!trainingOptions)
                {
                    playerSettings.playerController = (CharacterInputSource)UFEEditorGUILayout.EnumPopup("Controller:", playerSettings.playerController, globalInfo);

                    if (playerSettings.playerController == CharacterInputSource.SimpleAI)
                    {
                        playerSettings.simpleAI = (SimpleAIBehaviour)UFEEditorGUILayout.ObjectField("Simple A.I. Behaviour:", playerSettings.simpleAI, typeof(SimpleAIBehaviour), globalInfo);
                        if (playerSettings.simpleAI == null)
                        {
                            if (UFEGUILayout.StyledButton("Create Simple A.I. File"))
                            {
                                SimpleAIBehaviour newAIFile = new SimpleAIBehaviour();
                                ExcelConfig.Create<SimpleAIBehaviour>(newAIFile);
                                playerSettings.simpleAI = newAIFile;
                                EditorUtility.FocusProjectWindow();
                                ExcelConfig.Select(newAIFile);
                            }
                        }
                    }
#if !UFE_LITE
                    else if (playerSettings.playerController == CharacterInputSource.FuzzyAI)
                    {
                        playerSettings.fuzzyAI = (AIInfo)UFEEditorGUILayout.ObjectField("Instructions File:", playerSettings.fuzzyAI, typeof(AIInfo), globalInfo);
                    }
#endif
                }

                EditorGUI.indentLevel -= 1;
                EditorGUILayout.Space();
                EditorGUILayout.EndVertical();
            }
        }
    }
}

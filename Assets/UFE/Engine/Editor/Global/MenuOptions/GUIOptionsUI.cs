using System;
using UnityEditor;
using UnityEngine;
using UnityEngine.UI;

namespace UFE3D
{
    public static class GUIOptionsUI
    {
        public static void Edit(
            ref bool showGUIOptions,
            ref bool guiScreensOptions,
            ref bool guiCustomScreensOptions,
            ref bool languageOptions,
            ref bool storyModeOptions,
            GlobalInfo globalInfo,
            GameGUI gameGUI,
            Action<UFEScreen> OpenGUICanvasAction
        )
        {
            // Screen Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showGUIOptions = UFEEditorGUILayout.Foldout(showGUIOptions, "GUI Options", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.gameGUI,
                            delegate (GameGUI newElement)
                            {
                                globalInfo.gameGUI = newElement;
                            },
                            "global:gui"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showGUIOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 180;

                        gameGUI.screenFadeDuration = Mathf.Max(0f, (float)UFEEditorGUILayout.Fix64Field("Screen Fade-in Duration:", (float)gameGUI.screenFadeDuration, globalInfo));
                        gameGUI.screenFadeColor = UFEEditorGUILayout.ColorField("Screen Fade-in Color:", gameGUI.screenFadeColor, globalInfo);
                        gameGUI.gameFadeDuration = Mathf.Max(0f, (float)UFEEditorGUILayout.Fix64Field("Game Fade-in Duration:", (float)gameGUI.gameFadeDuration, globalInfo));
                        gameGUI.gameFadeColor = UFEEditorGUILayout.ColorField("Game Fade-in Color:", gameGUI.gameFadeColor, globalInfo);
                        gameGUI.roundFadeDuration = Mathf.Max(0f, (float)UFEEditorGUILayout.Fix64Field("Round Fade-in Duration:", (float)gameGUI.roundFadeDuration, globalInfo));
                        gameGUI.roundFadeColor = UFEEditorGUILayout.ColorField("Round Fade-in Color:", gameGUI.roundFadeColor, globalInfo);

                        EditorGUILayout.Space();
                        gameGUI.hasGauge = UFEEditorGUILayout.Toggle("Has Gauge/Meter", gameGUI.hasGauge, globalInfo);
                        gameGUI.useCanvasScaler = UFEEditorGUILayout.Toggle("Use Canvas Scaler", gameGUI.useCanvasScaler, globalInfo);

                        if (gameGUI.useCanvasScaler)
                        {
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                            {
                                EditorGUILayout.Space();
                                gameGUI.canvasScaler.scaleMode = (CanvasScaler.ScaleMode)UFEEditorGUILayout.EnumPopup("Scale Mode:", gameGUI.canvasScaler.scaleMode, globalInfo);
                                if (gameGUI.canvasScaler.scaleMode == CanvasScaler.ScaleMode.ConstantPhysicalSize)
                                {
                                    gameGUI.canvasScaler.referencePixelsPerUnit = (float)UFEEditorGUILayout.Fix64Field("Reference Pixels Per Unit:", gameGUI.canvasScaler.referencePixelsPerUnit, globalInfo);
                                    gameGUI.canvasScaler.physicalUnit = (CanvasScaler.Unit)UFEEditorGUILayout.EnumPopup("Physical Unit:", gameGUI.canvasScaler.physicalUnit, globalInfo);
                                    gameGUI.canvasScaler.fallbackScreenDPI = (float)UFEEditorGUILayout.Fix64Field("Fallback Screen DPI:", gameGUI.canvasScaler.fallbackScreenDPI, globalInfo);
                                    gameGUI.canvasScaler.defaultSpriteDPI = (float)UFEEditorGUILayout.Fix64Field("Default Sprite DPI:", gameGUI.canvasScaler.defaultSpriteDPI, globalInfo);
                                }
                                else if (gameGUI.canvasScaler.scaleMode == CanvasScaler.ScaleMode.ConstantPixelSize)
                                {
                                    gameGUI.canvasScaler.referencePixelsPerUnit = (float)UFEEditorGUILayout.Fix64Field("Reference Pixels Per Unit:", gameGUI.canvasScaler.referencePixelsPerUnit, globalInfo);
                                    gameGUI.canvasScaler.scaleFactor = (float)UFEEditorGUILayout.Fix64Field("Scale Factor:", gameGUI.canvasScaler.scaleFactor, globalInfo);
                                }
                                else if (gameGUI.canvasScaler.scaleMode == CanvasScaler.ScaleMode.ScaleWithScreenSize)
                                {
                                    gameGUI.canvasScaler.referencePixelsPerUnit = (float)UFEEditorGUILayout.Fix64Field("Reference Pixels Per Unit:", gameGUI.canvasScaler.referencePixelsPerUnit, globalInfo);
                                    gameGUI.canvasScaler.screenMatchMode = (CanvasScaler.ScreenMatchMode)UFEEditorGUILayout.EnumPopup("Screen Match Mode:", gameGUI.canvasScaler.screenMatchMode, globalInfo);
                                    if (gameGUI.canvasScaler.screenMatchMode == CanvasScaler.ScreenMatchMode.MatchWidthOrHeight)
                                    {
                                        gameGUI.canvasScaler.matchWidthOrHeight = (float)UFEEditorGUILayout.Slider("Match Width or Height:", gameGUI.canvasScaler.matchWidthOrHeight, 0f, 1f, globalInfo);
                                    }
                                    gameGUI.canvasScaler.referenceResolution = UFEEditorGUILayout.Vector2Field("Resolution:", gameGUI.canvasScaler.referenceResolution, globalInfo);
                                }
                                EditorGUI.EndDisabledGroup();
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginHorizontal();
                        {
                            guiScreensOptions = UFEEditorGUILayout.Foldout(guiScreensOptions, "Preset Interfaces", null);
                        }
                        EditorGUILayout.EndHorizontal();

                        if (guiScreensOptions)
                        {
                            EditorGUIUtility.labelWidth = 150;
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                            {
                                EditorGUILayout.Space();

                                UFEGUILayout.SubGroupTitle("Main");

                                UFEGUILayout.EditScreen(
                                    "Main Menu:",
                                    ref gameGUI.mainMenuScreen,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                UFEGUILayout.EditScreen(
                                    "Options:",
                                    ref gameGUI.optionsScreen,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                UFEGUILayout.EditScreen(
                                    "Character Selection:",
                                    ref gameGUI.characterSelectionScreen,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                UFEGUILayout.EditScreen(
                                    "Stage Selection:",
                                    ref gameGUI.stageSelectionScreen,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                UFEGUILayout.EditScreen(
                                    "Loading Screen:",
                                    ref gameGUI.loadingBattleScreen,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                UFEGUILayout.EditScreen(
                                    "Battle GUI:",
                                    ref gameGUI.battleGUI,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                UFEGUILayout.EditScreen(
                                    "Pause Menu:",
                                    ref gameGUI.pauseScreen,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                EditorGUILayout.Space();

                                UFEGUILayout.SubGroupTitle("Extras");

                                UFEGUILayout.EditScreen(
                                    "Intro:",
                                    ref gameGUI.introScreen,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                UFEGUILayout.EditScreen(
                                    "Credits:",
                                    ref gameGUI.creditsScreen,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                EditorGUILayout.Space();

                                UFEGUILayout.SubGroupTitle("Story Mode");

                                UFEGUILayout.EditScreen(
                                    "Continue?:",
                                    ref gameGUI.storyModeContinueScreen,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                UFEGUILayout.EditScreen(
                                    "Game Over:",
                                    ref gameGUI.storyModeGameOverScreen,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                UFEGUILayout.EditScreen(
                                    "Congratulations:",
                                    ref gameGUI.storyModeCongratulationsScreen,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                EditorGUILayout.Space();

                                UFEGUILayout.SubGroupTitle("Versus Mode");

                                UFEGUILayout.EditScreen(
                                    "Options:",
                                    ref gameGUI.versusModeScreen,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                UFEGUILayout.EditScreen(
                                    "After Battle:",
                                    ref gameGUI.versusModeAfterBattleScreen,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                EditorGUILayout.Space();

#if !UFE_LITE
                                UFEGUILayout.SubGroupTitle("Challenge Mode");

                                UFEGUILayout.EditScreen(
                                    "Options:",
                                    ref gameGUI.challengeModeScreen,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                UFEGUILayout.EditScreen(
                                    "Battle Overlay:",
                                    ref gameGUI.challengeModeOverlay,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );

                                UFEGUILayout.EditScreen(
                                    "After Battle:",
                                    ref gameGUI.challengeModeAfterBattleScreen,
                                    OpenGUICanvasAction,
                                    globalInfo
                                );
#endif

#if !UFE_LITE && !UFE_BASIC
                                EditorGUI.BeginDisabledGroup(!UFE.IsNetworkAddonInstalled && !UFE.IsBluetoothAddonInstalled);
                                {
                                    EditorGUILayout.Space();

                                    UFEGUILayout.SubGroupTitle("Network Mode");

                                    UFEGUILayout.EditScreen(
                                        "Connection:",
                                        ref gameGUI.networkConnectionScreen,
                                        OpenGUICanvasAction,
                                        globalInfo
                                    );

                                    UFEGUILayout.EditScreen(
                                        "Options:",
                                        ref gameGUI.networkOptionsScreen,
                                        OpenGUICanvasAction,
                                        globalInfo
                                    );

                                    UFEGUILayout.EditScreen(
                                        "Random Match:",
                                        ref gameGUI.randomMatchScreen,
                                        OpenGUICanvasAction,
                                        globalInfo
                                    );

                                    UFEGUILayout.EditScreen(
                                        "Room/LAN Match:",
                                        ref gameGUI.roomMatchScreen,
                                        OpenGUICanvasAction,
                                        globalInfo
                                    );

                                    UFEGUILayout.EditScreen(
                                        "Host Game (Room):",
                                        ref gameGUI.hostGameScreen,
                                        OpenGUICanvasAction,
                                        globalInfo
                                    );

                                    UFEGUILayout.EditScreen(
                                        "Join Game (Room):",
                                        ref gameGUI.joinGameScreen,
                                        OpenGUICanvasAction,
                                        globalInfo
                                    );

                                    UFEGUILayout.EditScreen(
                                        "Bluetooth Match:",
                                        ref gameGUI.bluetoothGameScreen,
                                        OpenGUICanvasAction,
                                        globalInfo
                                    );

                                    UFEGUILayout.EditScreen(
                                        "Host Game (Bluetooth):",
                                        ref gameGUI.bluetoothHostGameScreen,
                                        OpenGUICanvasAction,
                                        globalInfo
                                    );

                                    UFEGUILayout.EditScreen(
                                        "Join Game (Bluetooth):",
                                        ref gameGUI.bluetoothJoinGameScreen,
                                        OpenGUICanvasAction,
                                        globalInfo
                                    );

                                    UFEGUILayout.EditScreen(
                                        "After Battle:",
                                        ref gameGUI.onlineModeAfterBattleScreen,
                                        OpenGUICanvasAction,
                                        globalInfo
                                    );

                                    UFEGUILayout.EditScreen(
                                        "Connection Lost:",
                                        ref gameGUI.connectionLostScreen,
                                        OpenGUICanvasAction,
                                        globalInfo
                                    );

                                }
                                EditorGUI.EndDisabledGroup();

                                EditorGUILayout.Space();

#if !UFE_STANDARD
                                UFEGUILayout.SubGroupTitle("Replay Mode");

                                UFEGUILayout.EditScreen(
                                    "Replay Tools:",
                                    ref gameGUI.replayTools,
                                    OpenGUICanvasAction,
                                        globalInfo
                                );
#endif
#endif
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginHorizontal();
                        {
                            guiCustomScreensOptions = UFEEditorGUILayout.Foldout(guiCustomScreensOptions, "Custom Interfaces (" + gameGUI.customScreens.Length + ")", null);
                        }
                        EditorGUILayout.EndHorizontal();

                        EditorGUILayout.Space();

                        if (guiCustomScreensOptions)
                        {
                            EditorGUIUtility.labelWidth = 120;
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUI.indentLevel += 1;

                                for (int i = 0; i < gameGUI.customScreens.Length; i++)
                                {
                                    EditorGUILayout.Space();
                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                                    {
                                        EditorGUILayout.Space();

                                        EditorGUILayout.BeginHorizontal();
                                        {
                                            UFEGUILayout.EditScreen(
                                                "Screen " + i + ":",
                                                ref gameGUI.customScreens[i],
                                                OpenGUICanvasAction,
                                                globalInfo
                                            );
                                            if (GUILayout.Button("", "PaneOptions"))
                                            {
                                                UFEGUILayout.PaneOptions<UFEScreen>(
                                                    globalInfo,
                                                    gameGUI.customScreens,
                                                    gameGUI.customScreens[i],
                                                    delegate (UFEScreen[] newElement)
                                                    {
                                                        gameGUI.customScreens = newElement;
                                                    }
                                                );
                                            }
                                        }
                                        EditorGUILayout.EndHorizontal();
                                    }
                                    EditorGUILayout.EndVertical();
                                }
                                EditorGUI.indentLevel -= 1;

                                EditorGUILayout.Space();
                                if (UFEGUILayout.StyledButton("New Custom Interface", globalInfo))
                                {
                                    gameGUI.customScreens = UFEGUILayout.AddElement<UFE3D.UFEScreen>(gameGUI.customScreens, null);
                                }

                            }
                            EditorGUILayout.EndVertical();
                        }

                        EditorGUILayout.BeginHorizontal();
                        {
                            languageOptions = UFEEditorGUILayout.Foldout(languageOptions, "In-Game Announcements (" + globalInfo.languages.Length + ")", null);
                        }
                        EditorGUILayout.EndHorizontal();

                        if (languageOptions)
                        {
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUI.indentLevel += 1;

                                EditorGUIUtility.labelWidth = 160;
                                for (int i = 0; i < globalInfo.languages.Length; i++)
                                {
                                    EditorGUILayout.Space();
                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                                    {
                                        EditorGUILayout.Space();
                                        EditorGUILayout.BeginHorizontal();
                                        {
                                            globalInfo.languages[i].languageName = UFEEditorGUILayout.TextField("Language:", globalInfo.languages[i].languageName, globalInfo);
                                            if (GUILayout.Button("", "PaneOptions"))
                                            {
                                                UFEGUILayout.PaneOptions<LanguageOptions>(globalInfo, globalInfo.languages, globalInfo.languages[i], delegate (LanguageOptions[] newElement) { globalInfo.languages = newElement; });
                                            }
                                        }
                                        EditorGUILayout.EndHorizontal();

                                        bool defaultTemp = globalInfo.languages[i].defaultSelection;
                                        globalInfo.languages[i].defaultSelection = UFEEditorGUILayout.Toggle("Default", globalInfo.languages[i].defaultSelection, globalInfo);
                                        if (defaultTemp != globalInfo.languages[i].defaultSelection)
                                        {
                                            for (int t = 0; t < globalInfo.languages.Length; t++)
                                            {
                                                if (t != i) globalInfo.languages[t].defaultSelection = false;
                                            }
                                            globalInfo.languages[i].defaultSelection = true;
                                        }
                                        EditorGUILayout.Space();

                                        globalInfo.languages[i].start = UFEEditorGUILayout.TextField("Start:", globalInfo.languages[i].start, globalInfo);
                                        globalInfo.languages[i].options = UFEEditorGUILayout.TextField("Options:", globalInfo.languages[i].options, globalInfo);
                                        globalInfo.languages[i].credits = UFEEditorGUILayout.TextField("Credits:", globalInfo.languages[i].credits, globalInfo);
                                        globalInfo.languages[i].selectYourCharacter = UFEEditorGUILayout.TextField("Select Your Character:", globalInfo.languages[i].selectYourCharacter, globalInfo);
                                        globalInfo.languages[i].selectYourStage = UFEEditorGUILayout.TextField("Select Your Stage:", globalInfo.languages[i].selectYourStage, globalInfo);
                                        globalInfo.languages[i].round = UFEEditorGUILayout.TextField("Round:", globalInfo.languages[i].round, globalInfo);
                                        globalInfo.languages[i].finalRound = UFEEditorGUILayout.TextField("Final Round:", globalInfo.languages[i].finalRound, globalInfo);
                                        globalInfo.languages[i].fight = UFEEditorGUILayout.TextField("Fight:", globalInfo.languages[i].fight, globalInfo);
                                        globalInfo.languages[i].firstHit = UFEEditorGUILayout.TextField("First Hit:", globalInfo.languages[i].firstHit, globalInfo);
                                        globalInfo.languages[i].combo = UFEEditorGUILayout.TextField("Combo:", globalInfo.languages[i].combo, globalInfo);
                                        globalInfo.languages[i].parry = UFEEditorGUILayout.TextField("Parry:", globalInfo.languages[i].parry, globalInfo);
                                        globalInfo.languages[i].counterHit = UFEEditorGUILayout.TextField("Counter Hit:", globalInfo.languages[i].counterHit, globalInfo);
                                        globalInfo.languages[i].victory = UFEEditorGUILayout.TextField("Victory:", globalInfo.languages[i].victory, globalInfo);
                                        globalInfo.languages[i].challengeBegins = UFEEditorGUILayout.TextField("Challenge Begins:", globalInfo.languages[i].challengeBegins, globalInfo);
                                        globalInfo.languages[i].challengeFail = UFEEditorGUILayout.TextField("Challenge Fail:", globalInfo.languages[i].challengeFail, globalInfo);
                                        globalInfo.languages[i].challengeSuccess = UFEEditorGUILayout.TextField("Challenge Success:", globalInfo.languages[i].challengeSuccess, globalInfo);
                                        globalInfo.languages[i].timeOver = UFEEditorGUILayout.TextField("Time Over:", globalInfo.languages[i].timeOver, globalInfo);
                                        globalInfo.languages[i].perfect = UFEEditorGUILayout.TextField("Perfect:", globalInfo.languages[i].perfect, globalInfo);
                                        globalInfo.languages[i].rematch = UFEEditorGUILayout.TextField("Rematch:", globalInfo.languages[i].rematch, globalInfo);
                                        globalInfo.languages[i].quit = UFEEditorGUILayout.TextField("Quit:", globalInfo.languages[i].quit, globalInfo);
                                        globalInfo.languages[i].ko = UFEEditorGUILayout.TextField("K.O.:", globalInfo.languages[i].ko, globalInfo);
                                        globalInfo.languages[i].draw = UFEEditorGUILayout.TextField("Draw:", globalInfo.languages[i].draw, globalInfo);
                                        EditorGUILayout.Space();
                                    }
                                    EditorGUILayout.EndVertical();
                                    EditorGUILayout.Space();
                                }

                                if (UFEGUILayout.StyledButton("New Language", globalInfo))
                                    globalInfo.languages = UFEGUILayout.AddElement<LanguageOptions>(globalInfo.languages, new LanguageOptions());

                                EditorGUIUtility.labelWidth = 150;
                                EditorGUI.indentLevel -= 1;
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }

                        EditorGUILayout.Space();
                        EditorGUIUtility.labelWidth = 150;
                        EditorGUI.indentLevel -= 1;

                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}
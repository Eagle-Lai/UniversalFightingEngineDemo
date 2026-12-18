using FPLibrary;
using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class ChallengeModeOptionsUI
    {
        public static void Edit(
            ref bool showChallengeModeOptions,
            ref int challengeFilterP1,
            ref int challengeFilterP2,
            ref string challengeDescription,
            Rect position,
            ref string[] characterList,
            ref string[] stageList,
            GlobalInfo globalInfo,
            Action<PlayerStateSettings, int, bool, GlobalInfo> PlayerSettings
        )
        {
            string[] challengeSelect = new string[globalInfo.challengeModeOptions.Length];
            for (int i = 0; i < globalInfo.challengeModeOptions.Length; i++)
            {
                if (globalInfo.challengeModeOptions[i].challengeName != "")
                {
                    challengeSelect[i] = (i + 1) + ". " + globalInfo.challengeModeOptions[i].challengeName;
                }
                else
                {
                    challengeSelect[i] = (i + 1) + ". No name";
                }
            }

            // Challenge Mode Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showChallengeModeOptions = UFEEditorGUILayout.Foldout(showChallengeModeOptions, "Challenge Mode (" + globalInfo.challengeModeOptions.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.challengeModeOptions,
                            delegate (ChallengeModeOptions[] newElement)
                            {
                                globalInfo.challengeModeOptions = newElement;
                            },
                            "global:challengeMode"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showChallengeModeOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        if (characterList == null || characterList.Length != globalInfo.characters.Length + 1)
                        {
                            characterList = new string[globalInfo.characters.Length + 1];
                            characterList[0] = "Any";
                            for (int i = 0; i < globalInfo.characters.Length; i++)
                            {
                                characterList[i + 1] = globalInfo.characters[i].characterName;
                            }
                        }

                        challengeFilterP1 = EditorGUILayout.Popup("Filter by P1 character:", challengeFilterP1, characterList);
                        challengeFilterP2 = EditorGUILayout.Popup("Filter by P2 character:", challengeFilterP2, characterList);
                        EditorGUIUtility.labelWidth = 200;
                        challengeDescription = UFEEditorGUILayout.TextField("Search by name or description:", challengeDescription, globalInfo);
                        EditorGUIUtility.labelWidth = 150;

                        ChallengeModeOptions[] challengeArray;
                        int totalNewEntries = 0;
                        if (challengeFilterP1 > 0 || challengeFilterP2 > 0 || !string.IsNullOrEmpty(challengeDescription))
                        {
                            List<ChallengeModeOptions> challengeList = new List<ChallengeModeOptions>();
                            foreach (ChallengeModeOptions challenge in globalInfo.challengeModeOptions)
                            {
                                bool newEntry = (challenge.p1Settings.character == null && challenge.p2Settings.character == null && string.IsNullOrEmpty(challenge.description));
                                bool descriptionMatch = string.IsNullOrEmpty(challengeDescription)
                                    || challenge.challengeName.ToLower().Contains(challengeDescription.ToLower())
                                    || challenge.description.ToLower().Contains(challengeDescription.ToLower());
                                bool filtersMatch = (challengeFilterP1 == 0 && challengeFilterP2 == 0) ||
                                        (challengeFilterP1 > 0 && challengeFilterP2 == 0 && challenge.p1Settings.character != null && challenge.p1Settings.character.name == characterList[challengeFilterP1]) ||
                                        (challengeFilterP2 > 0 && challengeFilterP1 == 0 && challenge.p2Settings.character != null && challenge.p2Settings.character.name == characterList[challengeFilterP2]) ||
                                        (challengeFilterP1 > 0 && challengeFilterP2 > 0 &&
                                        challenge.p1Settings.character != null &&
                                        challenge.p2Settings.character != null &&
                                        challenge.p1Settings.character.name == characterList[challengeFilterP1] &&
                                        challenge.p2Settings.character.name == characterList[challengeFilterP2]);

                                if (newEntry || (descriptionMatch && filtersMatch))
                                {
                                    challengeList.Add(challenge);
                                    if (newEntry) totalNewEntries++;
                                }
                            }
                            challengeArray = challengeList.ToArray();
                            EditorGUILayout.LabelField((challengeArray.Length - totalNewEntries) + " Challenge" + (challengeArray.Length == 1 ? "" : "s") + " Found.");
                        }
                        else
                        {
                            challengeArray = globalInfo.challengeModeOptions;
                        }

                        for (int i = 0; i < challengeArray.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                if (string.IsNullOrEmpty(challengeArray[i].challengeName))
                                    challengeArray[i].challengeName = "New Challenge";

                                EditorGUILayout.BeginHorizontal();
                                challengeArray[i].challengeToggle = UFEEditorGUILayout.Foldout(challengeArray[i].challengeToggle, (i + 1) + ". " + challengeArray[i].challengeName, globalInfo);

                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions<ChallengeModeOptions>(
                                        globalInfo,
                                        globalInfo.challengeModeOptions,
                                        challengeArray[i],
                                        delegate (ChallengeModeOptions[] newElement)
                                        {
                                            globalInfo.challengeModeOptions = newElement;
                                        }
                                    );
                                }
                                EditorGUILayout.EndHorizontal();

                                if (challengeArray[i].challengeToggle)
                                {
                                    EditorGUIUtility.labelWidth = 180;
                                    EditorGUI.indentLevel += 1;

                                    EditorGUILayout.Space();
                                    UFEGUILayout.SubGroupTitle("Starting Conditions");
                                    EditorGUILayout.Space();

                                    challengeArray[i].challengeName = UFEEditorGUILayout.TextField("Name:", challengeArray[i].challengeName, globalInfo);
                                    challengeArray[i].description = UFEEditorGUILayout.TextField("Description:", challengeArray[i].description, globalInfo);
                                    challengeArray[i].enableFadeIn = UFEEditorGUILayout.Toggle("Enable Fade-In", challengeArray[i].enableFadeIn, globalInfo);
                                    if (challengeArray[i].enableFadeIn)
                                    {
                                        EditorGUI.indentLevel += 1;
                                        challengeArray[i].fadeInDuration = UFEEditorGUILayout.Fix64Field("Duration (seconds)", (float)challengeArray[i].fadeInDuration, globalInfo);
                                        EditorGUI.indentLevel -= 1;
                                    }
                                    challengeArray[i].startDelay = UFEEditorGUILayout.Fix64Field("Start Delay (seconds)", (float)challengeArray[i].startDelay, globalInfo);

                                    EditorGUILayout.Space();

                                    if (stageList == null || stageList.Length != globalInfo.stages.Length + 1)
                                    {
                                        stageList = new string[globalInfo.stages.Length];
                                        for (int y = 0; y < globalInfo.stages.Length; y++)
                                        {
                                            stageList[y] = globalInfo.stages[y].stageName;
                                        }
                                    }
                                    challengeArray[i].stageIndex = EditorGUILayout.Popup("Stage:", challengeArray[i].stageIndex, stageList);

                                    PlayerSettings(challengeArray[i].p1Settings, 1, false, globalInfo);
                                    PlayerSettings(challengeArray[i].p2Settings, 2, false, globalInfo);
                                    EditorGUILayout.Space();

                                    EditorGUILayout.Space();
                                    UFEGUILayout.SubGroupTitle("Required Actions");
                                    EditorGUILayout.Space();

                                    EditorGUIUtility.labelWidth = 200;

                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                    {
                                        EditorGUILayout.BeginHorizontal();
                                        {
                                            challengeArray[i].sequentialListToggle = UFEEditorGUILayout.Foldout(challengeArray[i].sequentialListToggle, "Sequential Actions (" + challengeArray[i].actionSequence.Length + ")", globalInfo);

                                            if (GUILayout.Button("", "PaneOptions"))
                                            {
                                                UFEGUILayout.PaneOptions(globalInfo, challengeArray[i].actionSequence,
                                                    delegate (ActionSequence[] newElement)
                                                    {
                                                        challengeArray[i].actionSequence = newElement;
                                                    }
                                                );
                                            }
                                        }
                                        EditorGUILayout.EndHorizontal();
                                        if (challengeArray[i].sequentialListToggle)
                                        {
                                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                            EditorGUI.indentLevel += 1;

                                            EditorGUILayout.Space();
                                            challengeArray[i].actionSequence = ActionListUI(position, challengeArray[i], 0, globalInfo);

                                            EditorGUI.indentLevel -= 1;
                                            EditorGUILayout.Space();
                                            EditorGUILayout.EndVertical();
                                        }
                                    }
                                    EditorGUILayout.EndVertical();

                                    EditorGUILayout.Space();

                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                    {
                                        EditorGUILayout.BeginHorizontal();
                                        {
                                            challengeArray[i].nonSequentialListToggle = UFEEditorGUILayout.Foldout(challengeArray[i].nonSequentialListToggle, "Non-Sequential Actions (" + challengeArray[i].nonSequentialActions.Length + ")", globalInfo);

                                            if (GUILayout.Button("", "PaneOptions"))
                                            {
                                                UFEGUILayout.PaneOptions(globalInfo, challengeArray[i].nonSequentialActions,
                                                    delegate (ActionSequence[] newElement)
                                                    {
                                                        challengeArray[i].nonSequentialActions = newElement;
                                                    }
                                                );
                                            }
                                        }
                                        EditorGUILayout.EndHorizontal();
                                        if (challengeArray[i].nonSequentialListToggle)
                                        {
                                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                            EditorGUI.indentLevel += 1;

                                            EditorGUILayout.Space();
                                            challengeArray[i].nonSequentialActions = ActionListUI(position, challengeArray[i], 1, globalInfo);

                                            EditorGUI.indentLevel -= 1;
                                            EditorGUILayout.Space();
                                            EditorGUILayout.EndVertical();
                                        }
                                    }
                                    EditorGUILayout.EndVertical();

                                    EditorGUILayout.Space();
                                    EditorGUIUtility.labelWidth = 180;

                                    EditorGUILayout.Space();
                                    UFEGUILayout.SubGroupTitle("Time Limit");
                                    EditorGUILayout.Space();

                                    challengeArray[i].enableTimer = UFEEditorGUILayout.Toggle("Enable Time Limit", challengeArray[i].enableTimer, globalInfo);
                                    if (challengeArray[i].enableTimer)
                                    {
                                        challengeArray[i].timer = UFEEditorGUILayout.Fix64Field("Timer (seconds)", challengeArray[i].timer, globalInfo);
                                        challengeArray[i].changeGameSpeed = UFEEditorGUILayout.Toggle("Change Time Scale", challengeArray[i].changeGameSpeed, globalInfo);
                                        if (challengeArray[i].changeGameSpeed)
                                        {
                                            EditorGUI.indentLevel += 1;
                                            float actionWindowBegin = (float)challengeArray[i].gameSpeedBegins;
                                            float actionWindowEnds = (float)challengeArray[i].gameSpeedEnds;
                                            UFEGUILayout.StyledMinMaxSlider("Time Scale Window", ref actionWindowBegin, ref actionWindowEnds, 0, (float)challengeArray[i].timer, EditorGUI.indentLevel, position);
                                            challengeArray[i].gameSpeedBegins = (Fix64)actionWindowBegin;
                                            challengeArray[i].gameSpeedEnds = (Fix64)actionWindowEnds;
                                            EditorGUIUtility.labelWidth = 200;
                                            challengeArray[i].windowGameSpeed = UFEEditorGUILayout.Slider("Game Speed (%):", (float)challengeArray[i].windowGameSpeed, 0, 100, globalInfo);
                                            EditorGUIUtility.labelWidth = 180;
                                            EditorGUI.indentLevel -= 1;
                                        }
                                    }
                                    EditorGUI.EndDisabledGroup();
                                    EditorGUILayout.Space();

                                    EditorGUILayout.Space();
                                    UFEGUILayout.SubGroupTitle("On Fail");
                                    EditorGUILayout.Space();

                                    challengeArray[i].onTimeOut = (EndChallengeInstructions)UFEEditorGUILayout.EnumPopup("Next Step:", challengeArray[i].onTimeOut, globalInfo);
                                    if (challengeArray[i].onTimeOut == EndChallengeInstructions.MoveToSpecificChallenge)
                                    {
                                        challengeArray[i].timeOutChallengeIndex = EditorGUILayout.Popup("Go To Challenge:", challengeArray[i].timeOutChallengeIndex, challengeSelect);
                                    }
                                    else if (challengeArray[i].onTimeOut == EndChallengeInstructions.StartCustomScreen)
                                    {
                                        challengeArray[i].timeOutCustomScreen = (UFEScreen)UFEEditorGUILayout.ObjectField("Custom Screen", challengeArray[i].timeOutCustomScreen, typeof(UFEScreen), globalInfo);
                                    }

                                    EditorGUILayout.Space();

                                    EditorGUILayout.Space();
                                    UFEGUILayout.SubGroupTitle("On Success");
                                    EditorGUILayout.Space();

                                    challengeArray[i].onSuccess = (EndChallengeInstructions)UFEEditorGUILayout.EnumPopup("Next Step:", challengeArray[i].onSuccess, globalInfo);
                                    if (challengeArray[i].onSuccess == EndChallengeInstructions.MoveToSpecificChallenge)
                                    {
                                        challengeArray[i].successChallengeIndex = EditorGUILayout.Popup("Go To Challenge:", challengeArray[i].successChallengeIndex, challengeSelect);
                                    }
                                    else if (challengeArray[i].onSuccess == EndChallengeInstructions.StartCustomScreen)
                                    {
                                        challengeArray[i].successCustomScreen = (UFEScreen)UFEEditorGUILayout.ObjectField("Custom Screen", challengeArray[i].successCustomScreen, typeof(UFEScreen), globalInfo);
                                    }

                                    challengeArray[i].skipOutro = UFEEditorGUILayout.Toggle("Skip Outro Animation", challengeArray[i].skipOutro, globalInfo);
                                    challengeArray[i].skipFinisher = UFEEditorGUILayout.Toggle("Skip Finisher", challengeArray[i].skipFinisher, globalInfo);

                                    EditorGUILayout.Space();
                                    challengeArray[i].endDelay = UFEEditorGUILayout.Fix64Field("End Delay (seconds)", (float)challengeArray[i].endDelay, globalInfo);
                                    challengeArray[i].enableFadeOut = UFEEditorGUILayout.Toggle("Enable Fade-Out", challengeArray[i].enableFadeOut, globalInfo);
                                    if (challengeArray[i].enableFadeOut)
                                    {
                                        EditorGUI.indentLevel += 1;
                                        challengeArray[i].fadeOutDuration = UFEEditorGUILayout.Fix64Field("Duration (seconds)", (float)challengeArray[i].fadeOutDuration, globalInfo);
                                        EditorGUI.indentLevel -= 1;
                                    }

                                    EditorGUILayout.Space();

                                    EditorGUI.indentLevel -= 1;
                                    EditorGUIUtility.labelWidth = 150;
                                }
                            }
                            EditorGUILayout.EndVertical();
                        }
                        EditorGUI.indentLevel -= 1;

                        if (UFEGUILayout.StyledButton("New Challenge", globalInfo))
                        {
                            globalInfo.challengeModeOptions = UFEGUILayout.AddElement<ChallengeModeOptions>(globalInfo.challengeModeOptions, new ChallengeModeOptions());
                        }

                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }

        private static ActionSequence[] ActionListUI(Rect position, ChallengeModeOptions challengeModeOptions, int selectedActionList, GlobalInfo globalInfo)
        {
            ActionSequence[] actionSequences = new ActionSequence[0];
            if (selectedActionList == 0)
            {
                actionSequences = challengeModeOptions.actionSequence;
            }
            else
            {
                actionSequences = challengeModeOptions.nonSequentialActions;
            }

            for (int k = 0; k < actionSequences.Length; k++)
            {
                EditorGUILayout.Space();
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                {
                    EditorGUILayout.Space();
                    EditorGUILayout.BeginHorizontal();
                    {
                        actionSequences[k].actionType = (ActionType)UFEEditorGUILayout.EnumPopup("Action Type:", actionSequences[k].actionType, globalInfo);
                        if (GUILayout.Button("", "PaneOptions"))
                        {
                            UFEGUILayout.PaneOptions<ActionSequence>(globalInfo, actionSequences, actionSequences[k], delegate (ActionSequence[] newElement)
                            {
                                if (selectedActionList == 0)
                                {
                                    challengeModeOptions.actionSequence = newElement;
                                }
                                else
                                {
                                    challengeModeOptions.nonSequentialActions = newElement;
                                }
                            });
                        }
                    }
                    EditorGUILayout.EndHorizontal();
                    EditorGUILayout.Space();

                    if (actionSequences[k].actionType == ActionType.TimeElapsed && !challengeModeOptions.enableTimer)
                    {
                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.LabelField("Time Limit must be enabled.");
                        }
                        EditorGUILayout.EndVertical();
                    }

                    actionSequences[k].player = (PlayerController)UFEEditorGUILayout.EnumPopup("Player:", actionSequences[k].player, globalInfo);

                    if (actionSequences[k].actionType == ActionType.BasicMove)
                    {
                        actionSequences[k].basicMove = (BasicMoveReference)UFEEditorGUILayout.EnumPopup("Basic Move:", actionSequences[k].basicMove, globalInfo);

                    }
                    else if (actionSequences[k].actionType == ActionType.ButtonPress)
                    {
                        actionSequences[k].button = (ButtonPress)UFEEditorGUILayout.EnumPopup("Button:", actionSequences[k].button, globalInfo);

                    }
                    else if (actionSequences[k].actionType == ActionType.SpecialMove)
                    {
                        actionSequences[k].specialMove = (MoveInfo)UFEEditorGUILayout.ObjectField("Special Move:", actionSequences[k].specialMove, typeof(MoveInfo), globalInfo);
                        actionSequences[k].mustHit = UFEEditorGUILayout.Toggle("Must Hit", actionSequences[k].mustHit, globalInfo);
                        if (actionSequences[k].mustHit)
                        {
                            EditorGUI.indentLevel += 1;
                            actionSequences[k].isCombo = UFEEditorGUILayout.Toggle("Is Combo", actionSequences[k].isCombo, globalInfo);
                            EditorGUI.indentLevel -= 1;
                        }
                    }
                    else if (actionSequences[k].actionType == ActionType.HealthPercentage || actionSequences[k].actionType == ActionType.GaugePercentage)
                    {
                        if (actionSequences[k].actionType == ActionType.GaugePercentage)
                        {
                            actionSequences[k].gaugeId = (GaugeId)UFEEditorGUILayout.EnumPopup("Gauge Id:", actionSequences[k].gaugeId, globalInfo);
                        }
                        actionSequences[k].requirementCondition = (RequirementCondition)UFEEditorGUILayout.EnumPopup("Condition:", actionSequences[k].requirementCondition, globalInfo);
                        actionSequences[k].requirementValue = UFEEditorGUILayout.Slider("Value (%):", (float)actionSequences[k].requirementValue, 0, 100, globalInfo);
                    }
                    else if (actionSequences[k].actionType == ActionType.ComboDamage)
                    {
                        actionSequences[k].requirementCondition = (RequirementCondition)UFEEditorGUILayout.EnumPopup("Condition:", actionSequences[k].requirementCondition, globalInfo);
                        actionSequences[k].requirementValue = UFEEditorGUILayout.Fix64Field("Damage:", (float)actionSequences[k].requirementValue, globalInfo);
                    }
                    else if (actionSequences[k].actionType == ActionType.ComboHits)
                    {
                        actionSequences[k].requirementCondition = (RequirementCondition)UFEEditorGUILayout.EnumPopup("Condition:", actionSequences[k].requirementCondition, globalInfo);
                        actionSequences[k].requirementValue = UFEEditorGUILayout.IntField("Hits:", (int)actionSequences[k].requirementValue, globalInfo);
                    }
                    else if (actionSequences[k].actionType == ActionType.TimeElapsed)
                    {
                        actionSequences[k].requirementCondition = (RequirementCondition)UFEEditorGUILayout.EnumPopup("Condition:", actionSequences[k].requirementCondition, globalInfo);
                        actionSequences[k].requirementValue = UFEEditorGUILayout.Fix64Field("Time (seconds):", (float)actionSequences[k].requirementValue, globalInfo);
                    }

                    EditorGUI.BeginDisabledGroup(!challengeModeOptions.enableTimer);
                    actionSequences[k].limitExecutionWindow = UFEEditorGUILayout.Toggle("Limit Execution Window", actionSequences[k].limitExecutionWindow, globalInfo);
                    if (actionSequences[k].limitExecutionWindow)
                    {
                        float actionWindowBegins = (float)actionSequences[k].actionWindowBegins;
                        float actionWindowEnds = (float)actionSequences[k].actionWindowEnds;
                        UFEGUILayout.StyledMinMaxSlider("Execution Window", ref actionWindowBegins, ref actionWindowEnds, 0, (float)challengeModeOptions.timer, EditorGUI.indentLevel, position);
                        actionSequences[k].actionWindowBegins = (Fix64)actionWindowBegins;
                        actionSequences[k].actionWindowEnds = (Fix64)actionWindowEnds;
                    }
                    EditorGUI.EndDisabledGroup();


                    EditorGUILayout.Space();
                }
                EditorGUILayout.EndVertical();
            }
            EditorGUILayout.Space();
            if (UFEGUILayout.StyledButton("New Action", globalInfo))
                actionSequences = UFEGUILayout.AddElement<ActionSequence>(actionSequences, new ActionSequence());

            return actionSequences;
        }
    }
}
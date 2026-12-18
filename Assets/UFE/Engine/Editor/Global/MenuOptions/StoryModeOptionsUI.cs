using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class StoryModeOptionsUI
    {
        public static void Edit(
            ref bool showStoryModeOptions,
            ref bool storyModeSelectableCharactersInStoryModeOptions,
            ref bool storyModeSelectableCharactersInVersusModeOptions,
            GlobalInfo globalInfo,
            Action<UFEScreen> OpenGUICanvasAction
        )
        {
            // Story Mode Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showStoryModeOptions = UFEEditorGUILayout.Foldout(showStoryModeOptions, "Story Mode", null);
                    UFEGUILayout.PaneOptions("global:storymode");
                }
                EditorGUILayout.EndHorizontal();

                if (showStoryModeOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        EditorGUILayout.Space();
                        EditorGUIUtility.labelWidth = 180;

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginHorizontal();
                            {
                                storyModeSelectableCharactersInStoryModeOptions = UFEEditorGUILayout.Foldout(storyModeSelectableCharactersInStoryModeOptions, "Selectable characters (Story Mode)", null);
                            }
                            EditorGUILayout.EndHorizontal();

                            if (storyModeSelectableCharactersInStoryModeOptions)
                            {
                                EditorGUI.indentLevel += 1;
                                for (int i = 0; i < globalInfo.characters.Length; i++)
                                {
                                    EditorGUILayout.Space();
                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                                    {
                                        EditorGUILayout.Space();
                                        EditorGUILayout.BeginHorizontal();
                                        {
                                            string name;
                                            if (globalInfo.characters[i] != null)
                                            {
                                                name = globalInfo.characters[i].characterName;
                                            }
                                            else
                                            {
                                                name = "Character " + i;
                                            }

                                            bool oldValue = globalInfo.storyMode.selectableCharactersInStoryMode.Contains(i);
                                            bool newValue = UFEEditorGUILayout.Toggle(name, oldValue, globalInfo);

                                            if (oldValue != newValue)
                                            {
                                                if (newValue)
                                                {
                                                    globalInfo.storyMode.selectableCharactersInStoryMode.Add(i);
                                                    globalInfo.ValidateStoryModeInformation();
                                                }
                                                else
                                                {
                                                    int index = globalInfo.storyMode.selectableCharactersInStoryMode.IndexOf(i);
                                                    globalInfo.storyMode.selectableCharactersInStoryMode.RemoveAt(index);
                                                    globalInfo.ValidateStoryModeInformation();
                                                }
                                            }
                                        }
                                        EditorGUILayout.EndHorizontal();
                                        EditorGUILayout.Space();
                                    }
                                    EditorGUILayout.EndVertical();
                                }
                                EditorGUI.indentLevel -= 1;
                            }
                            EditorGUILayout.Space();

                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginHorizontal();
                            {
                                storyModeSelectableCharactersInVersusModeOptions = UFEEditorGUILayout.Foldout(storyModeSelectableCharactersInVersusModeOptions, "Selectable characters (Versus Mode)", null);
                            }
                            EditorGUILayout.EndHorizontal();

                            if (storyModeSelectableCharactersInVersusModeOptions)
                            {
                                EditorGUI.indentLevel += 1;
                                for (int i = 0; i < globalInfo.characters.Length; i++)
                                {
                                    EditorGUILayout.Space();
                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                                    {
                                        EditorGUILayout.Space();
                                        EditorGUILayout.BeginHorizontal();
                                        {
                                            string name;
                                            if (globalInfo.characters[i] != null)
                                            {
                                                name = globalInfo.characters[i].characterName;
                                            }
                                            else
                                            {
                                                name = "Character " + i;
                                            }

                                            bool oldValue = globalInfo.storyMode.selectableCharactersInVersusMode.Contains(i);
                                            bool newValue = UFEEditorGUILayout.Toggle(name, oldValue, globalInfo);

                                            if (oldValue != newValue)
                                            {
                                                if (newValue)
                                                {
                                                    globalInfo.storyMode.selectableCharactersInVersusMode.Add(i);
                                                }
                                                else
                                                {
                                                    int index = globalInfo.storyMode.selectableCharactersInVersusMode.IndexOf(i);
                                                    globalInfo.storyMode.selectableCharactersInVersusMode.RemoveAt(index);
                                                }
                                            }
                                        }
                                        EditorGUILayout.EndHorizontal();
                                        EditorGUILayout.Space();
                                    }
                                    EditorGUILayout.EndVertical();
                                }
                                EditorGUI.indentLevel -= 1;
                            }
                            EditorGUILayout.Space();

                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();
                        EditorGUILayout.Space();
                        EditorGUIUtility.labelWidth = 250;

                        globalInfo.storyMode.canCharactersFightAgainstThemselves = UFEEditorGUILayout.Toggle("Allow mirror matches", globalInfo.storyMode.canCharactersFightAgainstThemselves, globalInfo);
                        globalInfo.storyMode.useSameStoryForAllCharacters = UFEEditorGUILayout.Toggle("Use the same story for all characters", globalInfo.storyMode.useSameStoryForAllCharacters, globalInfo);

                        EditorGUIUtility.labelWidth = 180;
                        EditorGUILayout.Space();
                        EditorGUILayout.Space();

                        if (globalInfo.storyMode.useSameStoryForAllCharacters)
                        {
                            EditCharacterStory(globalInfo.storyMode.defaultStory, "Story Mode", globalInfo, OpenGUICanvasAction);
                        }
                        else
                        {
                            globalInfo.ValidateStoryModeInformation();

                            for (int i = 0; i < globalInfo.characters.Length; i++)
                            {
                                if (globalInfo.storyMode.selectableCharactersInStoryMode.Contains(i))
                                {
                                    string name;
                                    if (globalInfo.characters[i] != null)
                                    {
                                        name = globalInfo.characters[i].characterName;
                                    }
                                    else
                                    {
                                        name = "Character " + i;
                                    }
                                    EditCharacterStory(globalInfo.storyMode.characterStories[i], name + "'s Story", globalInfo, OpenGUICanvasAction);
                                }
                            }
                        }

                        EditorGUIUtility.labelWidth = 150;
                        EditorGUI.indentLevel -= 1;
                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }

        public static void EditCharacterStory(
            CharacterStory characterStory,
            string storyName,
            GlobalInfo globalInfo,
            Action<UFEScreen> OpenGUICanvasAction)
        {
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
            {
                EditorGUILayout.Space();
                characterStory.showStoryInEditor = UFEEditorGUILayout.Foldout(characterStory.showStoryInEditor, storyName, globalInfo);

                if (characterStory.showStoryInEditor)
                {
                    EditorGUI.indentLevel += 1;
                    EditorGUIUtility.labelWidth = 130;

                    UFEGUILayout.EditScreen(
                        "Opening Scene:",
                        ref characterStory.opening,
                        OpenGUICanvasAction,
                        globalInfo
                    );

                    UFEGUILayout.EditScreen(
                        "Ending Scene:",
                        ref characterStory.ending,
                        OpenGUICanvasAction,
                        globalInfo
                    );

                    EditorGUILayout.Space();

                    UFEGUILayout.SubGroupTitle("Fight Groups");

                    FightGroupsBlock(
                        characterStory.fightsGroups,
                        delegate (FightsGroup[] obj)
                        {
                            int previousLength = characterStory.fightsGroups.Length;
                            int currentLength = obj.Length;


                            characterStory.fightsGroups = obj;


                            if (previousLength == 0 && currentLength == 1)
                            {
                                characterStory.fightsGroups[0].name = "Random Fights";
                                characterStory.fightsGroups[0].mode = FightsGroupMode.FightAgainstAllOpponentsInTheGroupInRandomOrder;
                            }
                            else if (previousLength == 1 && currentLength == 2)
                            {
                                characterStory.fightsGroups[1].name = "Boss Fights";
                                characterStory.fightsGroups[1].mode = FightsGroupMode.FightAgainstAllOpponentsInTheGroupInTheDefinedOrder;
                            }
                            else if (currentLength == previousLength + 1)
                            {
                                characterStory.fightsGroups[previousLength].name = "Group " + currentLength;
                                characterStory.fightsGroups[previousLength].mode = FightsGroupMode.FightAgainstAllOpponentsInTheGroupInTheDefinedOrder;
                            }
                        },
                        globalInfo,
                        OpenGUICanvasAction
                    );

                    EditorGUIUtility.labelWidth = 150;
                    EditorGUI.indentLevel -= 1;
                }
                EditorGUILayout.Space();
            }
            EditorGUILayout.EndVertical();
            EditorGUILayout.Space();
        }

        public static void FightGroupsBlock(
            FightsGroup[] fights,
            Action<FightsGroup[]> callback,
            GlobalInfo globalInfo,
            Action<UFEScreen> OpenGUICanvasAction)
        {
            List<string> characterNames = new List<string>();
            for (int i = 0; i < globalInfo.characters.Length; ++i)
            {
                if (globalInfo.characters[i] != null)
                {
                    characterNames.Add(globalInfo.characters[i].name);
                }
                else
                {
                    characterNames.Add("Character " + i);
                }
            }

            EditorGUILayout.BeginVertical();
            {
                for (int i = 0; i < fights.Length; ++i)
                {
                    EditorGUILayout.Space();
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                    {
                        EditorGUILayout.Space();

                        EditorGUIUtility.labelWidth = 130;
                        EditorGUILayout.BeginHorizontal();
                        {
                            fights[i].name = UFEEditorGUILayout.TextField("Group Name:", fights[i].name, globalInfo);

                            if (GUILayout.Button("", "PaneOptions"))
                            {
                                UFEGUILayout.PaneOptions<FightsGroup>(globalInfo, fights, fights[i], delegate (FightsGroup[] newElement) { if (callback != null) callback(newElement); });
                                return;
                            }
                        }
                        EditorGUILayout.EndHorizontal();


                        fights[i].mode = (FightsGroupMode)UFEEditorGUILayout.EnumPopup("Fight Mode:", fights[i].mode, globalInfo);

                        EditorGUIUtility.labelWidth = 150;

                        if (fights[i].mode == FightsGroupMode.FightAgainstSeveralOpponentsInTheGroupInRandomOrder)
                        {
                            fights[i].maxFights = UFEEditorGUILayout.IntSlider("How many opponents?", fights[i].maxFights, 1, Mathf.Max(fights[i].opponents.Length, 1), globalInfo);
                        }

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                        {
                            EditorGUILayout.Space();
                            fights[i].showOpponentsInEditor = UFEEditorGUILayout.Foldout(fights[i].showOpponentsInEditor, "Opponents", globalInfo);

                            if (fights[i].showOpponentsInEditor)
                            {
                                StoryModeBattleBlock(fights, i, characterNames.ToArray(), delegate (FightsGroup[] obj)
                                {
                                    callback?.Invoke(obj);
                                },
                                globalInfo,
                                OpenGUICanvasAction);
                            }
                            EditorGUILayout.Space();
                        }
                        EditorGUILayout.EndVertical();
                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();
                }

                if (UFEGUILayout.StyledButton("New Group", globalInfo))
                {
                    fights = UFEGUILayout.AddElement<FightsGroup>(fights, new FightsGroup());
                }
            }
            EditorGUILayout.EndVertical();

            callback?.Invoke(fights);
        }

        public static void StoryModeBattleBlock(FightsGroup[] fights,
            int fightIndex,
            string[] characterNames,
            Action<FightsGroup[]> callback,
            GlobalInfo globalInfo,
            Action<UFEScreen> OpenGUICanvasAction)
        {
            StoryModeBattleBlock(
                fights[fightIndex].opponents,
                characterNames,
                delegate (StoryModeBattle[] obj)
                {
                    int previousLength = fights[fightIndex].opponents.Length;
                    int currentLength = obj.Length;

                    fights[fightIndex].opponents = obj;

                    if (currentLength == previousLength + 1)
                    {
                        fights[fightIndex].opponents[previousLength].opponentCharacterIndex = previousLength % globalInfo.characters.Length;
                        fights[fightIndex].opponents[previousLength].possibleStagesIndexes.Add(previousLength % globalInfo.stages.Length);
                    }

                    callback?.Invoke(fights);
                },
                globalInfo,
                OpenGUICanvasAction);
        }

        public static void StoryModeBattleBlock(
            StoryModeBattle[] battles, string[] characterNames,
            Action<StoryModeBattle[]> callback,
            GlobalInfo globalInfo,
            Action<UFEScreen> OpenGUICanvasAction)
        {
            EditorGUILayout.BeginVertical();
            {
                EditorGUI.indentLevel += 1;
                for (int i = 0; i < battles.Length; ++i)
                {
                    EditorGUILayout.Space();
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUILayout.BeginHorizontal();
                        {
                            battles[i].opponentCharacterIndex = EditorGUILayout.Popup("Opponent:", battles[i].opponentCharacterIndex, characterNames);

                            if (GUILayout.Button("", "PaneOptions"))
                            {
                                UFEGUILayout.PaneOptions<StoryModeBattle>(globalInfo, battles, battles[i], delegate (StoryModeBattle[] newElement) { if (callback != null) callback(newElement); });
                                return;
                            }
                        }
                        EditorGUILayout.EndHorizontal();

                        string[] stageNames = new string[globalInfo.stages.Length];
                        int stageFlags = 0;

                        for (int j = 0; j < globalInfo.stages.Length; ++j)
                        {
                            if (globalInfo.stages[j] != null && !string.IsNullOrEmpty(globalInfo.stages[j].stageName))
                            {
                                stageNames[j] = globalInfo.stages[j].stageName;
                            }
                            else
                            {
                                stageNames[j] = "Stage " + j;
                            }

                            if (battles[i].possibleStagesIndexes.Contains(j))
                            {
                                stageFlags |= 1 << j;
                            }
                        }

                        stageFlags = EditorGUILayout.MaskField("Possible Stages:", stageFlags, stageNames);
                        battles[i].possibleStagesIndexes.Clear();

                        for (int j = 0; j < globalInfo.stages.Length; ++j)
                        {

                            if ((stageFlags & (1 << j)) != 0)
                            {
                                battles[i].possibleStagesIndexes.Add(j);
                            }
                        }

                        UFEGUILayout.EditScreen(
                            "Before the battle:",
                            ref battles[i].conversationBeforeBattle,
                            OpenGUICanvasAction,
                            globalInfo
                        );

                        UFEGUILayout.EditScreen(
                            "After the battle:",
                            ref battles[i].conversationAfterBattle,
                            OpenGUICanvasAction,
                            globalInfo
                        );

                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();
                }
                EditorGUI.indentLevel -= 1;

                if (UFEGUILayout.StyledButton("New Opponent", globalInfo))
                {
                    battles = UFEGUILayout.AddElement<StoryModeBattle>(battles, new StoryModeBattle());
                }
            }
            EditorGUILayout.EndVertical();

            callback?.Invoke(battles);
        }
    }
}
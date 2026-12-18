using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class CharactersOptionsUI
    {
        public static void Edit(
            ref bool showCharacterOptions,
            GlobalInfo globalInfo
        )
        {
            // Characters
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showCharacterOptions = UFEEditorGUILayout.Foldout(showCharacterOptions, "Characters (" + globalInfo.characters.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.characters,
                            delegate (UFE3D.CharacterInfo[] newElement)
                            {
                                globalInfo.characters = newElement;
                            },
                            "global:characters"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showCharacterOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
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
                                    globalInfo.characters[i] = (UFE3D.CharacterInfo)UFEEditorGUILayout.ObjectField("Character File:", globalInfo.characters[i], typeof(UFE3D.CharacterInfo), globalInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<UFE3D.CharacterInfo>(
                                            globalInfo,
                                            globalInfo.characters,
                                            globalInfo.characters[i],
                                            delegate (UFE3D.CharacterInfo[] newElement)
                                            {
                                                globalInfo.characters = newElement;
                                                globalInfo.ValidateStoryModeInformation();
                                            }
                                        );
                                    }
                                }
                                EditorGUILayout.EndHorizontal();

                                if (GUILayout.Button("Open in the Character Editor"))
                                {
                                    CharacterEditorWindow.sentCharacterInfo = globalInfo.characters[i];
                                    CharacterEditorWindow.Initialize(false);
                                }
                            }
                            EditorGUILayout.EndVertical();
                        }
                        EditorGUI.indentLevel -= 1;

                        EditorGUILayout.Space();
                        if (UFEGUILayout.StyledButton("New Character", globalInfo))
                        {
                            globalInfo.characters = UFEGUILayout.AddElement<UFE3D.CharacterInfo>(globalInfo.characters, null);
                            globalInfo.storyMode.selectableCharactersInStoryMode.Add(globalInfo.characters.Length - 1);
                            globalInfo.storyMode.selectableCharactersInVersusMode.Add(globalInfo.characters.Length - 1);
                            globalInfo.ValidateStoryModeInformation();
                        }

                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}
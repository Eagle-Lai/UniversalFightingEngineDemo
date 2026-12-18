using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class CharacterAssistOptionsUI
    {
        public static void Edit(
            ref bool charAssistOptions,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Character Assist Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    charAssistOptions = UFEEditorGUILayout.Foldout(charAssistOptions, "Character Assist (" + moveInfo.characterAssist.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.characterAssist,
                            delegate (CharacterAssist[] newElement)
                            {
                                moveInfo.characterAssist = newElement;
                            },
                            "move:characterassist"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (charAssistOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (CharacterAssist characterAssist in moveInfo.characterAssist)
                            castingValues.Add(characterAssist.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.characterAssist.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.characterAssist[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.characterAssist[i].castingFrame, 0, maxCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<CharacterAssist>(moveInfo, moveInfo.characterAssist, moveInfo.characterAssist[i], delegate (CharacterAssist[] newElement) { moveInfo.characterAssist = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();

                                EditorGUILayout.Space();
                                EditorGUIUtility.labelWidth = 180;

                                moveInfo.characterAssist[i].characterInfo = (UFE3D.CharacterInfo)UFEEditorGUILayout.ObjectField("Character:", moveInfo.characterAssist[i].characterInfo, typeof(UFE3D.CharacterInfo), moveInfo);
                                moveInfo.characterAssist[i]._spawnPosition = UFEEditorGUILayout.FPVectorField("Relative Spawn Position", moveInfo.characterAssist[i]._spawnPosition, moveInfo);
                                moveInfo.characterAssist[i].enterMove = (MoveInfo)UFEEditorGUILayout.ObjectField("Enter Move:", moveInfo.characterAssist[i].enterMove, typeof(MoveInfo), moveInfo);
                                moveInfo.characterAssist[i].exitMove = (MoveInfo)UFEEditorGUILayout.ObjectField("Exit Move:", moveInfo.characterAssist[i].exitMove, typeof(MoveInfo), moveInfo);

                                EditorGUIUtility.labelWidth = 150;
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                        if (UFEGUILayout.StyledButton("New Character Assist", moveInfo))
                            moveInfo.characterAssist = UFEGUILayout.AddElement<CharacterAssist>(moveInfo.characterAssist, new CharacterAssist());

                        EditorGUI.indentLevel -= 1;

                    }
                    EditorGUILayout.EndVertical();

                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}
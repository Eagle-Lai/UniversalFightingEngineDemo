using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class SwitchCharacterOptionsUI
    {
        public static void Edit(
            ref bool switchCharOptions,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Switch Character Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    switchCharOptions = UFEEditorGUILayout.Foldout(switchCharOptions, "Switch Character Options (" + moveInfo.switchCharacterOptions.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.switchCharacterOptions,
                            delegate (SwitchCharacterOptions[] newElement)
                            {
                                moveInfo.switchCharacterOptions = newElement;
                            },
                            "move:switchcharacter"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (switchCharOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (SwitchCharacterOptions switchCharFrame in moveInfo.switchCharacterOptions)
                            castingValues.Add(switchCharFrame.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.switchCharacterOptions.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.switchCharacterOptions[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.switchCharacterOptions[i].castingFrame, 0, maxCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<SwitchCharacterOptions>(moveInfo, moveInfo.switchCharacterOptions, moveInfo.switchCharacterOptions[i], delegate (SwitchCharacterOptions[] newElement) { moveInfo.switchCharacterOptions = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();

                                EditorGUILayout.Space();

                                EditorGUIUtility.labelWidth = 200;
                                moveInfo.switchCharacterOptions[i].characterSwitchType = (CharacterSwitchType)UFEEditorGUILayout.EnumPopup("Target:", moveInfo.switchCharacterOptions[i].characterSwitchType, moveInfo);
                                EditorGUIUtility.labelWidth = 150;

                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                        if (UFEGUILayout.StyledButton("New Switch Character Group", moveInfo))
                            moveInfo.switchCharacterOptions = UFEGUILayout.AddElement(moveInfo.switchCharacterOptions, new SwitchCharacterOptions());

                        EditorGUI.indentLevel -= 1;

                    }
                    EditorGUILayout.EndVertical();
                }

            }
            EditorGUILayout.EndVertical();
        }
    }
}
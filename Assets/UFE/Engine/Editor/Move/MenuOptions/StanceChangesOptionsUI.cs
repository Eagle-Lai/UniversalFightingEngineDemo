using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class StanceChangesOptionsUI
    {
        public static void Edit(
            ref bool stanceOptions,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Begin Stance Changes
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    stanceOptions = UFEEditorGUILayout.Foldout(stanceOptions, "Stance Changes (" + moveInfo.stanceChanges.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.stanceChanges,
                            delegate (StanceChange[] newElement)
                            {
                                moveInfo.stanceChanges = newElement;
                            },
                            "move:stancechanges"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (stanceOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (StanceChange stanceChange in moveInfo.stanceChanges)
                            castingValues.Add(stanceChange.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.stanceChanges.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.stanceChanges[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.stanceChanges[i].castingFrame, 0, maxCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<StanceChange>(moveInfo, moveInfo.stanceChanges, moveInfo.stanceChanges[i], delegate (StanceChange[] newElement) { moveInfo.stanceChanges = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                moveInfo.stanceChanges[i].newStance = (CombatStances)UFEEditorGUILayout.EnumPopup("New Stance:", moveInfo.stanceChanges[i].newStance, moveInfo);
                                EditorGUILayout.Space();

                            }
                            EditorGUILayout.EndVertical();
                            EditorGUILayout.Space();
                        }

                        if (UFEGUILayout.StyledButton("New Stance Change", moveInfo))
                            moveInfo.stanceChanges = UFEGUILayout.AddElement<StanceChange>(moveInfo.stanceChanges, new StanceChange());

                        EditorGUI.indentLevel -= 1;
                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}
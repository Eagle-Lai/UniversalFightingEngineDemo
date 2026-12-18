using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class StateOverrideOptionsUI
    {
        public static void Edit(
            ref bool stateOverrideOptions,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // State Override Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    stateOverrideOptions = UFEEditorGUILayout.Foldout(stateOverrideOptions, "State Override (" + moveInfo.stateOverride.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.stateOverride,
                            delegate (StateOverride[] newElement)
                            {
                                moveInfo.stateOverride = newElement;
                            },
                            "move:stateoverride"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (stateOverrideOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (StateOverride stateOverride in moveInfo.stateOverride)
                            castingValues.Add(stateOverride.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.stateOverride.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.stateOverride[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.stateOverride[i].castingFrame, 0, maxCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<StateOverride>(moveInfo, moveInfo.stateOverride, moveInfo.stateOverride[i], delegate (StateOverride[] newElement) { moveInfo.stateOverride = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                moveInfo.stateOverride[i].newState = (PossibleStates)UFEEditorGUILayout.EnumPopup("New State:", moveInfo.stateOverride[i].newState, moveInfo);
                                EditorGUILayout.Space();

                            }
                            EditorGUILayout.EndVertical();
                            EditorGUILayout.Space();
                        }

                        EditorGUILayout.Space();
                        if (UFEGUILayout.StyledButton("New Override", moveInfo))
                            moveInfo.stateOverride = UFEGUILayout.AddElement<StateOverride>(moveInfo.stateOverride, new StateOverride());
                        EditorGUI.indentLevel -= 1;
                    }
                    EditorGUILayout.EndVertical();

                }

            }
            EditorGUILayout.EndVertical();
        }
    }
}
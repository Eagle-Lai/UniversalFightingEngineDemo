using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class SlowMotionEffectsOptionsUI
    {
        public static void Edit(
            ref bool slowMoOptions,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Begin Slow Mo Effect Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    slowMoOptions = UFEEditorGUILayout.Foldout(slowMoOptions, "Slow Motion Effects (" + moveInfo.slowMoEffects.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.slowMoEffects,
                            delegate (SlowMoEffect[] newElement)
                            {
                                moveInfo.slowMoEffects = newElement;
                            },
                            "move:slowmoeffects"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (slowMoOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (SlowMoEffect slowMoEffect in moveInfo.slowMoEffects)
                            castingValues.Add(slowMoEffect.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.slowMoEffects.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.slowMoEffects[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.slowMoEffects[i].castingFrame, 0, maxCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<SlowMoEffect>(moveInfo, moveInfo.slowMoEffects, moveInfo.slowMoEffects[i], delegate (SlowMoEffect[] newElement) { moveInfo.slowMoEffects = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                moveInfo.slowMoEffects[i]._duration = UFEEditorGUILayout.Fix64Field("Duration (Seconds):", (float)moveInfo.slowMoEffects[i]._duration, moveInfo);
                                moveInfo.slowMoEffects[i]._percentage = UFEEditorGUILayout.Slider("Speed (%):", (float)moveInfo.slowMoEffects[i]._percentage, 0, 100, moveInfo);
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                        if (UFEGUILayout.StyledButton("New Slow Motion Effect", moveInfo))
                            moveInfo.slowMoEffects = UFEGUILayout.AddElement<SlowMoEffect>(moveInfo.slowMoEffects, new SlowMoEffect());

                        EditorGUI.indentLevel -= 1;

                    }
                    EditorGUILayout.EndVertical();
                }

            }
            EditorGUILayout.EndVertical();
        }
    }
}
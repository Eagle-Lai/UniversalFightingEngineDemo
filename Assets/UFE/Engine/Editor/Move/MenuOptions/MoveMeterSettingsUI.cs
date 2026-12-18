using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class MoveMeterSettingsUI
    {
        public static void Edit(
            ref bool showGaugeOptions,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Begin Gauge Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showGaugeOptions = UFEEditorGUILayout.Foldout(showGaugeOptions, "Meter Adjustments (" + moveInfo.meterSettings.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.meterSettings,
                            delegate (MeterSettings[] newElement)
                            {
                                moveInfo.meterSettings = newElement;
                            },
                            "move:meters"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showGaugeOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (MeterSettings gaugeInfo in moveInfo.meterSettings)
                            castingValues.Add(gaugeInfo.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.meterSettings.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();

                                EditorGUIUtility.labelWidth = 200;

                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.meterSettings[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.meterSettings[i].castingFrame, 0, maxCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<MeterSettings>(moveInfo, moveInfo.meterSettings, moveInfo.meterSettings[i], delegate (MeterSettings[] newElement) { moveInfo.meterSettings = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                EditorGUILayout.Space();

                                moveInfo.meterSettings[i].meterAdjustment.targetMeter = (TargetMeter)UFEEditorGUILayout.EnumPopup("Target Meter:", moveInfo.meterSettings[i].meterAdjustment.targetMeter, moveInfo);
                                UFEEditorUtilities.MeterAdjustment(moveInfo.meterSettings[i].meterAdjustment, false, moveInfo);

                                EditorGUILayout.Space();
                                EditorGUIUtility.labelWidth = 150;
                            }
                            EditorGUILayout.EndVertical();
                        }
                        if (UFEGUILayout.StyledButton("New Meter Adjustment", moveInfo))
                            moveInfo.meterSettings = UFEGUILayout.AddElement<MeterSettings>(moveInfo.meterSettings, new MeterSettings());

                        EditorGUI.indentLevel -= 1;

                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}
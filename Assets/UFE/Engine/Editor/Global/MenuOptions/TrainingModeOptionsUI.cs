using System;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class TrainingModeOptionsUI
    {
        public static void Edit(
            ref bool showTrainingModeOptions,
            GlobalInfo globalInfo,
            TrainingModeOptions trainingModeOptions,
            Action<PlayerStateSettings, int, bool, GlobalInfo> PlayerSettings
        )
        {
            // Training Mode Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showTrainingModeOptions = UFEEditorGUILayout.Foldout(showTrainingModeOptions, "Training Mode", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.trainingModeOptions,
                            delegate (TrainingModeOptions newElement)
                            {
                                globalInfo.trainingModeOptions = newElement;
                            },
                            "global:trainingmode"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showTrainingModeOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 200;

                        trainingModeOptions.freezeTime = UFEEditorGUILayout.Toggle("Freeze Timer", trainingModeOptions.freezeTime, globalInfo);
                        PlayerSettings(trainingModeOptions.p1Settings, 1, true, globalInfo);
                        EditorGUILayout.Space();
                        PlayerSettings(trainingModeOptions.p2Settings, 2, true, globalInfo);
                        EditorGUILayout.Space();

                        EditorGUIUtility.labelWidth = 150;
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
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class TextAlertsOptionsUI
    {
        public static void Edit(
            ref bool textWarningOptions,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // In Game Alert Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    textWarningOptions = UFEEditorGUILayout.Foldout(textWarningOptions, "Text Alerts (" + moveInfo.inGameAlert.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.inGameAlert,
                            delegate (InGameAlert[] newElement)
                            {
                                moveInfo.inGameAlert = newElement;
                            },
                            "move:textalerts"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (textWarningOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (InGameAlert inGameAlert in moveInfo.inGameAlert)
                            castingValues.Add(inGameAlert.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.inGameAlert.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.inGameAlert[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.inGameAlert[i].castingFrame, 0, maxCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<InGameAlert>(moveInfo, moveInfo.inGameAlert, moveInfo.inGameAlert[i], delegate (InGameAlert[] newElement) { moveInfo.inGameAlert = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                moveInfo.inGameAlert[i].alert = UFEEditorGUILayout.TextField("Message:", moveInfo.inGameAlert[i].alert, moveInfo);
                                EditorGUILayout.Space();

                            }
                            EditorGUILayout.EndVertical();
                            EditorGUILayout.Space();
                        }

                        if (UFEGUILayout.StyledButton("New Alert", moveInfo))
                            moveInfo.inGameAlert = UFEGUILayout.AddElement<InGameAlert>(moveInfo.inGameAlert, new InGameAlert());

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
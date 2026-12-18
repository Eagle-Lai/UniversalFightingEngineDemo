using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class MoveLockOnOptionsUI
    {
        public static void Edit(
            ref bool lockOnOptions,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Lock-On Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    lockOnOptions = UFEEditorGUILayout.Foldout(lockOnOptions, "Lock-On (" + moveInfo.lockOnTargets.Length + ")", null);
                    UFEGUILayout.PaneOptions("move:lockonframes");
                }
                EditorGUILayout.EndHorizontal();

                if (lockOnOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<Vector3> castingValues = new List<Vector3>();
                        foreach (MoveLockOnOptions lockOnTarget in moveInfo.lockOnTargets)
                            castingValues.Add(new Vector3(lockOnTarget.activeFramesBegin, lockOnTarget.activeFramesEnds));
                        UFEGUILayout.StyledMarker("Lock-On Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, false, maxCastingFrame, position, moveInfo);

                        EditorGUI.indentLevel += 1;
                        for (int i = 0; i < moveInfo.lockOnTargets.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    UFEGUILayout.StyledMinMaxSlider("Lock-On Frames", ref moveInfo.lockOnTargets[i].activeFramesBegin, ref moveInfo.lockOnTargets[i].activeFramesEnds, 0, maxCastingFrame, EditorGUI.indentLevel, position);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.lockOnTargets, moveInfo.lockOnTargets[i], delegate (MoveLockOnOptions[] newElement) { moveInfo.lockOnTargets = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();

                                EditorGUILayout.Space();

                                EditorGUIUtility.labelWidth = 200;
                                moveInfo.lockOnTargets[i].targetSwitchType = (TargetSwitchType)UFEEditorGUILayout.EnumPopup("Target:", moveInfo.lockOnTargets[i].targetSwitchType, moveInfo);
                                EditorGUIUtility.labelWidth = 150;

                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                        if (UFEGUILayout.StyledButton("New Lock-On Frame Group", moveInfo))
                            moveInfo.lockOnTargets = UFEGUILayout.AddElement(moveInfo.lockOnTargets, new MoveLockOnOptions());

                        EditorGUI.indentLevel -= 2;

                    }
                    EditorGUILayout.EndVertical();
                }

            }
            EditorGUILayout.EndVertical();
        }
    }
}
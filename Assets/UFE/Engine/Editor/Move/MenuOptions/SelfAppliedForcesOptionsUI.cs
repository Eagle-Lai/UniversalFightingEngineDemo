using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class SelfAppliedForcesOptionsUI
    {
        public static void Edit(
            ref bool selfAppliedForceOptions,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Self Applied Force Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    selfAppliedForceOptions = UFEEditorGUILayout.Foldout(selfAppliedForceOptions, "Self Applied Forces (" + moveInfo.appliedForces.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.appliedForces,
                            delegate (AppliedForce[] newElement)
                            {
                                moveInfo.appliedForces = newElement;
                            },
                            "move:selfappliedforce"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (selfAppliedForceOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (AppliedForce appliedForce in moveInfo.appliedForces)
                            castingValues.Add(appliedForce.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.appliedForces.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.appliedForces[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.appliedForces[i].castingFrame, 0, maxCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<AppliedForce>(moveInfo, moveInfo.appliedForces, moveInfo.appliedForces[i], delegate (AppliedForce[] newElement) { moveInfo.appliedForces = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                moveInfo.appliedForces[i].resetPreviousHorizontal = UFEEditorGUILayout.Toggle("Reset X Force", moveInfo.appliedForces[i].resetPreviousHorizontal, moveInfo);
                                moveInfo.appliedForces[i].resetPreviousVertical = UFEEditorGUILayout.Toggle("Reset Y Force", moveInfo.appliedForces[i].resetPreviousVertical, moveInfo);
                                if (moveInfo.gameplayType == GameplayType._2DFighter)
                                {
                                    moveInfo.appliedForces[i]._force = UFEEditorGUILayout.FPVector2Field("Force Applied:", moveInfo.appliedForces[i]._force, moveInfo);
                                }
                                else
                                {
                                    moveInfo.appliedForces[i]._force = UFEEditorGUILayout.FPVectorField("Force Applied:", moveInfo.appliedForces[i]._force, moveInfo);
                                }
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                        if (UFEGUILayout.StyledButton("New Applied Force", moveInfo))
                            moveInfo.appliedForces = UFEGUILayout.AddElement<AppliedForce>(moveInfo.appliedForces, new AppliedForce());

                        EditorGUI.indentLevel -= 1;

                    }
                    EditorGUILayout.EndVertical();
                }

            }
            EditorGUILayout.EndVertical();
        }
    }
}
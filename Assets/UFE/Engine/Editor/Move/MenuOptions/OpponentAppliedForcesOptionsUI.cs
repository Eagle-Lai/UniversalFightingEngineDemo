using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class OpponentAppliedForcesOptionsUI
    {
        public static void Edit(
            ref bool opAppliedForceOptions,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Opponent Applied Force Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    opAppliedForceOptions = UFEEditorGUILayout.Foldout(opAppliedForceOptions, "Opponent Applied Forces (" + moveInfo.opAppliedForces.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.opAppliedForces,
                            delegate (AppliedForce[] newElement)
                            {
                                moveInfo.opAppliedForces = newElement;
                            },
                            "move:opponentappliedforce"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (opAppliedForceOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (AppliedForce appliedForce in moveInfo.opAppliedForces)
                            castingValues.Add(appliedForce.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.opAppliedForces.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.opAppliedForces[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.opAppliedForces[i].castingFrame, 0, maxCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<AppliedForce>(moveInfo, moveInfo.opAppliedForces, moveInfo.opAppliedForces[i], delegate (AppliedForce[] newElement) { moveInfo.opAppliedForces = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                moveInfo.opAppliedForces[i].resetPreviousHorizontal = UFEEditorGUILayout.Toggle("Reset X Force", moveInfo.opAppliedForces[i].resetPreviousHorizontal, moveInfo);
                                moveInfo.opAppliedForces[i].resetPreviousVertical = UFEEditorGUILayout.Toggle("Reset Y Force", moveInfo.opAppliedForces[i].resetPreviousVertical, moveInfo);
                                moveInfo.opAppliedForces[i].affectCharacter = UFEEditorGUILayout.Toggle("Affect Character", moveInfo.opAppliedForces[i].affectCharacter, moveInfo);
                                moveInfo.opAppliedForces[i].affectAssists = UFEEditorGUILayout.Toggle("Affect Assists", moveInfo.opAppliedForces[i].affectAssists, moveInfo);
                                if (moveInfo.gameplayType == GameplayType._2DFighter)
                                {
                                    moveInfo.opAppliedForces[i]._force = UFEEditorGUILayout.FPVector2Field("Force Applied:", moveInfo.opAppliedForces[i]._force, moveInfo);
                                }
                                else
                                {
                                    moveInfo.opAppliedForces[i]._force = UFEEditorGUILayout.FPVectorField("Force Applied:", moveInfo.opAppliedForces[i]._force, moveInfo);
                                }
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                        if (UFEGUILayout.StyledButton("New Applied Force", moveInfo))
                            moveInfo.opAppliedForces = UFEGUILayout.AddElement<AppliedForce>(moveInfo.opAppliedForces, new AppliedForce());

                        EditorGUI.indentLevel -= 1;

                    }
                    EditorGUILayout.EndVertical();
                }

            }
            EditorGUILayout.EndVertical();
        }
    }
}
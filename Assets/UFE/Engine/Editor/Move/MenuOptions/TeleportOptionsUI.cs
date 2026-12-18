using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class TeleportOptionsUI
    {
        public static void Edit(
            ref bool teleportOptions,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Begin Teleport Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    teleportOptions = UFEEditorGUILayout.Foldout(teleportOptions, "Teleport Options (" + moveInfo.teleports.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.teleports,
                            delegate (Teleport[] newElement)
                            {
                                moveInfo.teleports = newElement;
                            },
                            "move:teleport"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (teleportOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (Teleport teleport in moveInfo.teleports)
                            castingValues.Add(teleport.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.teleports.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.teleports[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.teleports[i].castingFrame, 0, maxCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<Teleport>(moveInfo, moveInfo.teleports, moveInfo.teleports[i], delegate (Teleport[] newElement) { moveInfo.teleports = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                moveInfo.teleports[i].locationReference = (TeleportLocationReference)UFEEditorGUILayout.EnumPopup("Location Reference:", moveInfo.teleports[i].locationReference, moveInfo);

                                string offSetName = " Position Off Set:";
                                bool isOpponent = false;
                                switch (moveInfo.teleports[i].locationReference)
                                {
                                    case TeleportLocationReference.Opponent:
                                        offSetName = "Opponent" + offSetName;
                                        isOpponent = true;
                                        break;
                                    case TeleportLocationReference.Self:
                                        offSetName = "Self" + offSetName;
                                        break;
                                    case TeleportLocationReference.Stage:
                                        offSetName = "Stage" + offSetName;
                                        break;
                                }

                                moveInfo.teleports[i].forceGrounded = UFEEditorGUILayout.Toggle("Force Grounded", moveInfo.teleports[i].forceGrounded, moveInfo);

                                if (isOpponent)
                                {
                                    moveInfo.teleports[i].ignoreXPos = UFEEditorGUILayout.Toggle("Ignore X Position", moveInfo.teleports[i].ignoreXPos, moveInfo);
                                    moveInfo.teleports[i].ignoreYPos = UFEEditorGUILayout.Toggle("Ignore Y Position", moveInfo.teleports[i].ignoreYPos, moveInfo);
                                    if (moveInfo.gameplayType != GameplayType._2DFighter)
                                        moveInfo.teleports[i].ignoreZPos = UFEEditorGUILayout.Toggle("Ignore Z Position", moveInfo.teleports[i].ignoreZPos, moveInfo);
                                }

                                if (moveInfo.gameplayType == GameplayType._2DFighter)
                                {
                                    moveInfo.teleports[i].offSet = UFEEditorGUILayout.FPVector2Field(offSetName, moveInfo.teleports[i].offSet, moveInfo);
                                }
                                else
                                {
                                    moveInfo.teleports[i].offSet = UFEEditorGUILayout.FPVectorField(offSetName, moveInfo.teleports[i].offSet, moveInfo);
                                }
                                moveInfo.teleports[i].invertOffSetRightSide = UFEEditorGUILayout.Toggle("Invert X On Right Side", moveInfo.teleports[i].invertOffSetRightSide, moveInfo);
                                EditorGUILayout.Space();

                            }
                            EditorGUILayout.EndVertical();
                            EditorGUILayout.Space();
                        }

                        if (UFEGUILayout.StyledButton("New Teleport", moveInfo))
                            moveInfo.teleports = UFEGUILayout.AddElement<Teleport>(moveInfo.teleports, new Teleport());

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
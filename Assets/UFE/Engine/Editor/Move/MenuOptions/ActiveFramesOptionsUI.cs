using FPLibrary;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class ActiveFramesOptionsUI
    {
        public static void Edit(
            ref bool showActiveFramesOptions,
            ref bool hitsToggle,
            ref bool blockableAreaToggle,
            int maxCastingFrame,
            int totalFramesGlobal,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Begin Active Frame Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showActiveFramesOptions = UFEEditorGUILayout.Foldout(showActiveFramesOptions, "Hit Options (" + moveInfo.hits.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.hits,
                            delegate (Hit[] newElement)
                            {
                                moveInfo.hits = newElement;
                            },
                            "move:activeframes"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showActiveFramesOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        // Hits Toggle
                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                hitsToggle = UFEEditorGUILayout.Foldout(hitsToggle, "Hits (" + moveInfo.hits.Length + ")", null);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(moveInfo, moveInfo.hits,
                                        delegate (Hit[] newElement)
                                        {
                                            moveInfo.hits = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();

                            if (hitsToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                {
                                    List<Vector3> castingValues = new List<Vector3>();
                                    foreach (Hit hit in moveInfo.hits)
                                    {
                                        castingValues.Add(new Vector3(hit.activeFramesBegin, hit.activeFramesEnds, hit.hitConfirmType == HitConfirmType.Throw ? 1 : 0));
                                    }
                                    UFEGUILayout.StyledMarker("Frame Data Timeline", castingValues.ToArray(), maxCastingFrame,
                                                 EditorGUI.indentLevel, true, maxCastingFrame, position, moveInfo);

                                    for (int i = 0; i < moveInfo.hits.Length; i++)
                                    {
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                                        {
                                            EditorGUILayout.BeginHorizontal();
                                            {
                                                moveInfo.hits[i].hitToggle = UFEEditorGUILayout.Foldout(moveInfo.hits[i].hitToggle, "Hit " + (i + 1), moveInfo); if (GUILayout.Button("", "PaneOptions"))
                                                {
                                                    UFEGUILayout.PaneOptions<Hit>(moveInfo, moveInfo.hits, moveInfo.hits[i], delegate (Hit[] newElement) { moveInfo.hits = newElement; });
                                                }
                                            }
                                            EditorGUILayout.EndHorizontal();

                                            if (moveInfo.hits[i].hitToggle)
                                            {
                                                EditorGUI.indentLevel += 1;
                                                EditorGUIUtility.labelWidth = 180;
                                                UFEEditorUtilities.HitOptions(moveInfo.hits[i], moveInfo, position, maxCastingFrame, totalFramesGlobal);
                                                EditorGUIUtility.labelWidth = 150;
                                                EditorGUILayout.Space();
                                                EditorGUI.indentLevel -= 1;
                                            }
                                        }
                                        EditorGUILayout.EndVertical();
                                        EditorGUILayout.Space();
                                    }

                                    if (UFEGUILayout.StyledButton("New Hit", moveInfo))
                                        moveInfo.hits = UFEGUILayout.AddElement<Hit>(moveInfo.hits, new Hit());

                                }
                                EditorGUILayout.Space();
                                EditorGUILayout.EndVertical();
                            }
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        // Blockable Area Toggle
                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                blockableAreaToggle = UFEEditorGUILayout.Foldout(blockableAreaToggle, "Blockable Area", null);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(moveInfo, moveInfo.blockableArea,
                                        delegate (BlockArea newElement)
                                        {
                                            moveInfo.blockableArea = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();

                            if (blockableAreaToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                                {
                                    EditorGUILayout.Space();
                                    EditorGUI.indentLevel += 1;

                                    int firstActiveFrame = 0;
                                    int lastActiveFrame = 0;
                                    if (moveInfo.blockableArea.blockableActiveFrames == BlockableActiveFrames.BetweenActiveFrames)
                                    {
                                        foreach (Hit hit in moveInfo.hits)
                                        {
                                            if (hit.activeFramesBegin < firstActiveFrame || firstActiveFrame == 0) firstActiveFrame = hit.activeFramesBegin;
                                            if (hit.activeFramesEnds > lastActiveFrame) lastActiveFrame = hit.activeFramesEnds;
                                        }
                                        moveInfo.blockableArea.activeFramesBegin = firstActiveFrame - 1;
                                        if (moveInfo.blockableArea.activeFramesBegin < 0) moveInfo.blockableArea.activeFramesBegin = 0;
                                        moveInfo.blockableArea.activeFramesEnds = lastActiveFrame;
                                    }
                                    else if (moveInfo.blockableArea.blockableActiveFrames == BlockableActiveFrames.EntireMove)
                                    {
                                        moveInfo.blockableArea.activeFramesBegin = 0;
                                        moveInfo.blockableArea.activeFramesEnds = moveInfo.totalFrames;
                                    }

                                    moveInfo.blockableArea.blockableActiveFrames = (BlockableActiveFrames)UFEEditorGUILayout.EnumPopup("Blockable Frames:", moveInfo.blockableArea.blockableActiveFrames, moveInfo);

                                    EditorGUI.BeginDisabledGroup(moveInfo.blockableArea.blockableActiveFrames == BlockableActiveFrames.Disabled);

                                    UFEGUILayout.StyledMinMaxSlider("Active Frames", ref moveInfo.blockableArea.activeFramesBegin, ref moveInfo.blockableArea.activeFramesEnds,
                                        0, maxCastingFrame, EditorGUI.indentLevel, position, moveInfo.blockableArea.blockableActiveFrames != BlockableActiveFrames.Custom);

                                    moveInfo.blockableArea.blockableAreaType = (BlockableAreaType)UFEEditorGUILayout.EnumPopup("Area Type:", moveInfo.blockableArea.blockableAreaType, moveInfo);

                                    if (moveInfo.blockableArea.blockableAreaType == BlockableAreaType.Distance)
                                    {
                                        moveInfo.blockableArea.frontDistance = UFEEditorGUILayout.Fix64Field("Front Distance:", (float)moveInfo.blockableArea.frontDistance, moveInfo);
                                        moveInfo.blockableArea.backDistance = UFEEditorGUILayout.Fix64Field("Back Distance:", (float)moveInfo.blockableArea.backDistance, moveInfo);
                                    }
                                    else
                                    {
                                        if (moveInfo.animData.hitBoxDefinitionType == HitBoxDefinitionType.Custom && moveInfo.animData.customHitBoxDefinition != null)
                                        {
                                            string[] definitionsSelection = new string[moveInfo.animData.customHitBoxDefinition.customHitBoxes.Length];
                                            for (int k = 0; k < definitionsSelection.Length; k++)
                                            {
                                                definitionsSelection[k] = moveInfo.animData.customHitBoxDefinition.customHitBoxes[k].name;
                                            }
                                            moveInfo.blockableArea.hitBoxDefinitionIndex = EditorGUILayout.Popup("Hit Box Reference:", moveInfo.blockableArea.hitBoxDefinitionIndex, definitionsSelection);

                                            CustomHitBox selectedHitBoxDef = moveInfo.animData.customHitBoxDefinition.customHitBoxes[moveInfo.blockableArea.hitBoxDefinitionIndex];
                                            int firstActive = totalFramesGlobal;
                                            int lastActive = -1;
                                            for (int e = 0; e < selectedHitBoxDef.activeFrames.Length; e++)
                                            {
                                                if (selectedHitBoxDef.activeFrames[e].active && e < firstActive) firstActive = e;
                                                if (selectedHitBoxDef.activeFrames[e].active && e > lastActive) lastActive = e;
                                            }
                                            moveInfo.blockableArea.activeFramesBegin = firstActive;
                                            moveInfo.blockableArea.activeFramesEnds = lastActive;
                                        }
                                        else
                                        {
                                            moveInfo.blockableArea.bodyPart = (BodyPart)UFEEditorGUILayout.EnumPopup("Body Part:", moveInfo.blockableArea.bodyPart, moveInfo);
                                        }

                                        if (moveInfo.animData.hitBoxDefinitionType == HitBoxDefinitionType.AutoMap)
                                        {
                                            if (moveInfo.gameplayType == GameplayType._2DFighter)
                                                moveInfo.blockableArea.shape = (HitBoxShape)UFEEditorGUILayout.EnumPopup("Shape:", moveInfo.blockableArea.shape, moveInfo);
                                            else
                                                moveInfo.blockableArea.shape = HitBoxShape.circle;

                                            if (moveInfo.blockableArea.shape == HitBoxShape.circle)
                                            {
                                                moveInfo.blockableArea._radius = UFEEditorGUILayout.Fix64Field("Radius:", (float)moveInfo.blockableArea._radius, moveInfo);
                                                if (moveInfo.gameplayType == GameplayType._2DFighter)
                                                {
                                                    moveInfo.blockableArea._offSet = UFEEditorGUILayout.FPVector2Field("Off Set:", moveInfo.blockableArea._offSet, moveInfo);
                                                    EditorGUIUtility.labelWidth = 180;
                                                    moveInfo.blockableArea.invertOffSetRightSide = UFEEditorGUILayout.Toggle("Invert On Right Side", moveInfo.blockableArea.invertOffSetRightSide, moveInfo);
                                                    EditorGUIUtility.labelWidth = 150;
                                                }
                                                else
                                                {
                                                    moveInfo.blockableArea._offSet = UFEEditorGUILayout.FPVectorField("Off Set:", moveInfo.blockableArea._offSet, moveInfo);
                                                }
                                            }
                                            else
                                            {
                                                moveInfo.blockableArea.rect = UFEEditorGUILayout.RectField("Rectangle:", moveInfo.blockableArea.rect, moveInfo);
                                                moveInfo.blockableArea._rect = new FPRect(moveInfo.blockableArea.rect);
                                            }
                                        }
                                    }
                                    EditorGUI.EndDisabledGroup();

                                    EditorGUILayout.Space();

                                    EditorGUI.indentLevel -= 1;
                                }
                                EditorGUILayout.EndVertical();
                            }
                        }
                        EditorGUILayout.EndVertical();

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
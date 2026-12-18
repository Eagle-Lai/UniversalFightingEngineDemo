using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class SpecialMovesOptionsUI
    {
        public static void Edit(
            ref bool attackMovesToggle,
            ref string moveSearch,
            ref ListOrder moveListOrder,
            MoveSetInfo moveSetInfo
        )
        {
            // Special Moves Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    attackMovesToggle = UFEEditorGUILayout.Foldout(attackMovesToggle, "Attack & Special Moves (" + moveSetInfo.attackMoves.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveSetInfo, moveSetInfo.attackMoves,
                            delegate (MoveInfo[] newElement)
                            {
                                moveSetInfo.attackMoves = newElement;
                            },
                            "moveset:attackmoves"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();
                if (attackMovesToggle)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUIUtility.labelWidth = 100;
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        /*EditorGUILayout.BeginHorizontal();
                        moveSearch = UFEEditorGUILayout.TextField("Search:", moveSearch, GUILayout.ExpandWidth(true), moveSetInfo);
                        Rect lastRect = GUILayoutUtility.GetLastRect();
                        lastRect.x += lastRect.width - 42;
                        lastRect.width = 115;
                        moveListOrder = (ListOrder)EditorGUI.EnumPopup(lastRect, moveListOrder);
                        EditorGUILayout.LabelField("", GUILayout.Width(70));
                        EditorGUILayout.EndHorizontal();*/

                        moveSearch = UFEEditorGUILayout.TextField("Search:", moveSearch, moveSetInfo, GUILayout.ExpandWidth(true));
                        bool updateList = false;
                        EditorGUILayout.BeginHorizontal();
                        moveListOrder = (ListOrder)UFEEditorGUILayout.EnumPopup("Auto Order: ", moveListOrder, moveSetInfo);
                        if (GUILayout.Button("Update"))
                        {
                            updateList = true;
                        }
                        EditorGUILayout.EndHorizontal();

                        MoveInfo[] specialMovesArray;
                        if (moveSearch != "")
                        {
                            List<MoveInfo> specialMovesList = new List<MoveInfo>();
                            foreach (MoveInfo move in moveSetInfo.attackMoves)
                            {
                                if (move.moveName.ToLower().IndexOf(moveSearch.ToLower()) != -1 || move.name.ToLower().IndexOf(moveSearch.ToLower()) != -1)
                                {
                                    specialMovesList.Add(move);
                                }
                            }
                            specialMovesArray = specialMovesList.ToArray();
                        }
                        else
                        {
                            specialMovesArray = moveSetInfo.attackMoves;
                        }

                        if (updateList)
                        {
                            updateList = false;
                            if (moveListOrder == ListOrder.Ascending)
                            {
                                Array.Sort(specialMovesArray, delegate (MoveInfo move1, MoveInfo move2)
                                {
                                    if (move1 == null || move2 == null) return 0;
                                    return move1.name.CompareTo(move2.name);
                                });
                            }
                            else if (moveListOrder == ListOrder.Descending)
                            {
                                Array.Sort(specialMovesArray, delegate (MoveInfo move1, MoveInfo move2)
                                {
                                    if (move1 == null || move2 == null) return 0;
                                    return move2.name.CompareTo(move1.name);
                                });
                            }
                        }

                        for (int y = 0; y < specialMovesArray.Length; y++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    specialMovesArray[y] = (MoveInfo)UFEEditorGUILayout.ObjectField("Move File:", specialMovesArray[y], typeof(MoveInfo), moveSetInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<MoveInfo>(moveSetInfo, moveSetInfo.attackMoves, specialMovesArray[y], delegate (MoveInfo[] newElement) { moveSetInfo.attackMoves = newElement; }, true);
                                    }
                                }
                                EditorGUILayout.EndHorizontal();

                                if (GUILayout.Button("Open Move File"))
                                {
                                    MoveEditorWindow.sentMoveInfo = specialMovesArray[y];
                                    MoveEditorWindow.Initialize(false);
                                }
                            }
                            EditorGUILayout.EndVertical();
                        }
                        EditorGUILayout.Space();

                        if (UFEGUILayout.StyledButton("New Move", moveSetInfo))
                            moveSetInfo.attackMoves = UFEGUILayout.AddElement<MoveInfo>(moveSetInfo.attackMoves, null);


                        EditorGUIUtility.labelWidth = 150;
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel -= 1;
                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class SortLayerOptionsUI
    {
        public static void Edit(
            ref bool sortOrderOptions,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Sort Order Changes
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    sortOrderOptions = UFEEditorGUILayout.Foldout(sortOrderOptions, "Sort Layer (" + moveInfo.sortOrder.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.sortOrder,
                            delegate (MoveSortOrder[] newElement)
                            {
                                moveInfo.sortOrder = newElement;
                            },
                            "move:sortlayer"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (sortOrderOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (MoveSortOrder sortOrder in moveInfo.sortOrder)
                            castingValues.Add(sortOrder.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.sortOrder.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    EditorGUILayout.Space();
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.sortOrder, moveInfo.sortOrder[i], delegate (MoveSortOrder[] newElement) { moveInfo.sortOrder = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();

                                moveInfo.sortOrder[i].value = UFEEditorGUILayout.IntField("Sort Order:", moveInfo.sortOrder[i].value, moveInfo);
                                moveInfo.sortOrder[i].castingFrame = UFEEditorGUILayout.IntSlider("CastingFrame:", moveInfo.sortOrder[i].castingFrame, 0, maxCastingFrame, moveInfo);
                            }
                            EditorGUILayout.EndVertical();
                        }

                        if (UFEGUILayout.StyledButton("New Sort Order", moveInfo))
                            moveInfo.sortOrder = UFEGUILayout.AddElement(moveInfo.sortOrder, new MoveSortOrder());
                        EditorGUI.indentLevel -= 1;
                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}
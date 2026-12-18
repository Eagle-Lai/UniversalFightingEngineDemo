using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class BodyPartsVisibilityChangesOptionsUI
    {
        public static void Edit(
            ref bool bodyPartVisibilityOptions,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Body Parts Visibility Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    bodyPartVisibilityOptions = UFEEditorGUILayout.Foldout(bodyPartVisibilityOptions, "Body Part Visibility (" + moveInfo.bodyPartVisibilityChanges.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.bodyPartVisibilityChanges,
                            delegate (BodyPartVisibilityChange[] newElement)
                            {
                                moveInfo.bodyPartVisibilityChanges = newElement;
                            },
                            "move:bodypartvisibilitychanges"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (bodyPartVisibilityOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (BodyPartVisibilityChange bodyPartVisibilityChangesEffect in moveInfo.bodyPartVisibilityChanges)
                            castingValues.Add(bodyPartVisibilityChangesEffect.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.bodyPartVisibilityChanges.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.bodyPartVisibilityChanges[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.bodyPartVisibilityChanges[i].castingFrame, 0, maxCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<BodyPartVisibilityChange>(moveInfo, moveInfo.bodyPartVisibilityChanges, moveInfo.bodyPartVisibilityChanges[i], delegate (BodyPartVisibilityChange[] newElement) { moveInfo.bodyPartVisibilityChanges = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                moveInfo.bodyPartVisibilityChanges[i].bodyPart = (BodyPart)UFEEditorGUILayout.EnumPopup("Body Part:", moveInfo.bodyPartVisibilityChanges[i].bodyPart, moveInfo);
                                moveInfo.bodyPartVisibilityChanges[i].visible = UFEEditorGUILayout.Toggle("Visible:", moveInfo.bodyPartVisibilityChanges[i].visible, moveInfo);
                                moveInfo.bodyPartVisibilityChanges[i].left = UFEEditorGUILayout.Toggle("Left:", moveInfo.bodyPartVisibilityChanges[i].left, moveInfo);
                                moveInfo.bodyPartVisibilityChanges[i].right = UFEEditorGUILayout.Toggle("Right:", moveInfo.bodyPartVisibilityChanges[i].right, moveInfo);

                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                        if (UFEGUILayout.StyledButton("New Visibility Change", moveInfo))
                            moveInfo.bodyPartVisibilityChanges = UFEGUILayout.AddElement<BodyPartVisibilityChange>(moveInfo.bodyPartVisibilityChanges, new BodyPartVisibilityChange());

                        EditorGUI.indentLevel -= 1;

                    }
                    EditorGUILayout.EndVertical();
                }

            }
            EditorGUILayout.EndVertical();
        }
    }
}
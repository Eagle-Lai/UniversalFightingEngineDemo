using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class InvincibleFramesOptionsUI
    {
        public static void Edit(
            ref bool invincibleFramesOptions,
            ref bool bodyPartsToggle,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Invincible Frames Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    invincibleFramesOptions = UFEEditorGUILayout.Foldout(invincibleFramesOptions, "Invincible Frames (" + moveInfo.invincibleBodyParts.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.invincibleBodyParts,
                            delegate (InvincibleBodyParts[] newElement)
                            {
                                moveInfo.invincibleBodyParts = newElement;
                            },
                            "move:invincibleframes"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (invincibleFramesOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<Vector3> castingValues = new List<Vector3>();
                        foreach (InvincibleBodyParts invBodyPart in moveInfo.invincibleBodyParts)
                            castingValues.Add(new Vector3(invBodyPart.activeFramesBegin, invBodyPart.activeFramesEnds));
                        UFEGUILayout.StyledMarker("Invincible Frames Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, false, maxCastingFrame, position, moveInfo);

                        EditorGUI.indentLevel += 1;
                        for (int i = 0; i < moveInfo.invincibleBodyParts.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    UFEGUILayout.StyledMinMaxSlider("Invincible Frames", ref moveInfo.invincibleBodyParts[i].activeFramesBegin, ref moveInfo.invincibleBodyParts[i].activeFramesEnds, 0, maxCastingFrame, EditorGUI.indentLevel, position);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<InvincibleBodyParts>(moveInfo, moveInfo.invincibleBodyParts, moveInfo.invincibleBodyParts[i], delegate (InvincibleBodyParts[] newElement) { moveInfo.invincibleBodyParts = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();

                                EditorGUILayout.Space();

                                EditorGUIUtility.labelWidth = 240;
                                moveInfo.invincibleBodyParts[i].completelyInvincible = UFEEditorGUILayout.Toggle("Completely Invincible", moveInfo.invincibleBodyParts[i].completelyInvincible, moveInfo);
                                moveInfo.invincibleBodyParts[i].ignoreBodyColliders = UFEEditorGUILayout.Toggle("Ignore Body Colliders", moveInfo.invincibleBodyParts[i].ignoreBodyColliders, moveInfo);
                                EditorGUIUtility.labelWidth = 150;

                                if (!moveInfo.invincibleBodyParts[i].completelyInvincible)
                                {
                                    bodyPartsToggle = UFEEditorGUILayout.Foldout(bodyPartsToggle, "Body Parts (" + moveInfo.invincibleBodyParts[i].bodyParts.Length + ")", null);
                                    if (bodyPartsToggle)
                                    {
                                        EditorGUILayout.Space();
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                        {
                                            EditorGUI.indentLevel += 1;
                                            if (moveInfo.invincibleBodyParts[i].bodyParts != null)
                                            {
                                                for (int y = 0; y < moveInfo.invincibleBodyParts[i].bodyParts.Length; y++)
                                                {
                                                    EditorGUILayout.Space();
                                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                                    {
                                                        EditorGUILayout.BeginHorizontal();
                                                        {
                                                            moveInfo.invincibleBodyParts[i].bodyParts[y] = (BodyPart)UFEEditorGUILayout.EnumPopup("Body Part:", moveInfo.invincibleBodyParts[i].bodyParts[y], moveInfo);
                                                            if (GUILayout.Button("", "PaneOptions"))
                                                            {
                                                                UFEGUILayout.PaneOptions<BodyPart>(moveInfo, moveInfo.invincibleBodyParts[i].bodyParts, moveInfo.invincibleBodyParts[i].bodyParts[y], delegate (BodyPart[] newElement) { moveInfo.invincibleBodyParts[i].bodyParts = newElement; });
                                                            }
                                                        }
                                                        EditorGUILayout.EndHorizontal();
                                                        EditorGUILayout.Space();
                                                    }
                                                    EditorGUILayout.EndVertical();
                                                }
                                            }

                                            if (UFEGUILayout.StyledButton("New Body Part", moveInfo))
                                                moveInfo.invincibleBodyParts[i].bodyParts = UFEGUILayout.AddElement<BodyPart>(moveInfo.invincibleBodyParts[i].bodyParts, BodyPart.none);

                                            EditorGUI.indentLevel -= 1;
                                        }
                                        EditorGUILayout.EndHorizontal();
                                    }
                                }
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                        if (UFEGUILayout.StyledButton("New Invincible Frame Group", moveInfo))
                            moveInfo.invincibleBodyParts = UFEGUILayout.AddElement<InvincibleBodyParts>(moveInfo.invincibleBodyParts, new InvincibleBodyParts());

                        EditorGUI.indentLevel -= 2;

                    }
                    EditorGUILayout.EndVertical();
                }

            }
            EditorGUILayout.EndVertical();
        }
    }
}
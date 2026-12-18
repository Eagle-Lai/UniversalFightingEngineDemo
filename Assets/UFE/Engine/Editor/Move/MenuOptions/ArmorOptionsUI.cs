using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class ArmorOptionsUI
    {
        public static void Edit(
            ref bool armorOptions,
            ref bool bodyPartsToggle,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Armor Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    armorOptions = UFEEditorGUILayout.Foldout(armorOptions, "Armor Options", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.armorOptions,
                            delegate (ArmorOptions newElement)
                            {
                                moveInfo.armorOptions = newElement;
                            },
                            "move:armor"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (armorOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 2;
                        UFEGUILayout.StyledMinMaxSlider("Armor Frames", ref moveInfo.armorOptions.activeFramesBegin, ref moveInfo.armorOptions.activeFramesEnds, 0, maxCastingFrame, EditorGUI.indentLevel, position);

                        EditorGUI.indentLevel -= 1;
                        EditorGUIUtility.labelWidth = 200;
                        moveInfo.armorOptions.hitAbsorption = Mathf.Max(0, UFEEditorGUILayout.IntField("Hit Absorption:", moveInfo.armorOptions.hitAbsorption, moveInfo));

                        EditorGUI.BeginDisabledGroup(moveInfo.armorOptions.hitAbsorption == 0);
                        {
                            moveInfo.armorOptions.damageAbsorption = UFEEditorGUILayout.IntSlider("Damage Absorption (%):", moveInfo.armorOptions.damageAbsorption, 0, 100, moveInfo);
                            moveInfo.armorOptions.blockHits = UFEEditorGUILayout.Toggle("Block Hits", moveInfo.armorOptions.blockHits, moveInfo);
                            moveInfo.armorOptions.overrideHitEffects = UFEEditorGUILayout.Toggle("Override Hit Effects", moveInfo.armorOptions.overrideHitEffects, moveInfo);
                            if (moveInfo.armorOptions.overrideHitEffects)
                            {
                                EditorGUILayout.BeginHorizontal(UFEEditorUIStyle.SubArrayElementStyle);
                                {
                                    moveInfo.armorOptions.hitEffects.editorToggle = UFEEditorGUILayout.Foldout(moveInfo.armorOptions.hitEffects.editorToggle, "Hit Effects", moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.armorOptions.hitEffects,
                                            delegate (HitTypeOptions newElement)
                                            {
                                                moveInfo.armorOptions.hitEffects = newElement;
                                            }
                                        );
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                if (moveInfo.armorOptions.hitEffects.editorToggle) UFEEditorUtilities.HitEffectOptions("Hit Effects", moveInfo.armorOptions.hitEffects, moveInfo);
                            }

                            EditorGUILayout.BeginHorizontal(UFEEditorUIStyle.SubArrayElementStyle);
                            {
                                bodyPartsToggle = UFEEditorGUILayout.Foldout(bodyPartsToggle, "Non Affected Body Parts (" + moveInfo.armorOptions.nonAffectedBodyParts.Length + ")", null);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(moveInfo, moveInfo.armorOptions.nonAffectedBodyParts,
                                        delegate (BodyPart[] newElement)
                                        {
                                            moveInfo.armorOptions.nonAffectedBodyParts = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (bodyPartsToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                {
                                    EditorGUILayout.Space();
                                    EditorGUI.indentLevel += 1;
                                    if (moveInfo.armorOptions.nonAffectedBodyParts != null)
                                    {
                                        for (int y = 0; y < moveInfo.armorOptions.nonAffectedBodyParts.Length; y++)
                                        {
                                            EditorGUILayout.Space();
                                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                            {
                                                EditorGUILayout.BeginHorizontal();
                                                {
                                                    moveInfo.armorOptions.nonAffectedBodyParts[y] = (BodyPart)UFEEditorGUILayout.EnumPopup("Body Part:", moveInfo.armorOptions.nonAffectedBodyParts[y], moveInfo);
                                                    if (GUILayout.Button("", "PaneOptions"))
                                                    {
                                                        UFEGUILayout.PaneOptions<BodyPart>(moveInfo, moveInfo.armorOptions.nonAffectedBodyParts, moveInfo.armorOptions.nonAffectedBodyParts[y], delegate (BodyPart[] newElement) { moveInfo.armorOptions.nonAffectedBodyParts = newElement; });
                                                    }
                                                }
                                                EditorGUILayout.EndHorizontal();
                                                EditorGUILayout.Space();
                                            }
                                            EditorGUILayout.EndVertical();
                                        }
                                    }
                                    if (UFEGUILayout.StyledButton("New Body Part", moveInfo))
                                        moveInfo.armorOptions.nonAffectedBodyParts = UFEGUILayout.AddElement<BodyPart>(moveInfo.armorOptions.nonAffectedBodyParts, BodyPart.none);

                                    EditorGUI.indentLevel -= 1;
                                }
                                EditorGUILayout.EndVertical();
                            }
                            EditorGUIUtility.labelWidth = 150;
                            EditorGUILayout.Space();
                        }
                        EditorGUI.EndDisabledGroup();

                        EditorGUI.indentLevel -= 1;
                    }
                    EditorGUILayout.EndVertical();
                }

            }
            EditorGUILayout.EndVertical();
        }
    }
}
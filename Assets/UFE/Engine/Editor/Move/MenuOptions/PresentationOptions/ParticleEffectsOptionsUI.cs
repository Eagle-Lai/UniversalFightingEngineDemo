using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class ParticleEffectsOptionsUI
    {
        public static void Edit(
            ref bool particleEffectsOptions,
            int maxCastingFrame,
            int totalFramesGlobal,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Particle Effects Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    particleEffectsOptions = UFEEditorGUILayout.Foldout(particleEffectsOptions, "Particle Effects (" + moveInfo.particleEffects.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.particleEffects,
                            delegate (MoveParticleEffect[] newElement)
                            {
                                moveInfo.particleEffects = newElement;
                            },
                            "move:particleeffects"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (particleEffectsOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (MoveParticleEffect particleEffect in moveInfo.particleEffects)
                            castingValues.Add(particleEffect.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.particleEffects.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.particleEffects[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.particleEffects[i].castingFrame, 0, maxCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<MoveParticleEffect>(moveInfo, moveInfo.particleEffects, moveInfo.particleEffects[i], delegate (MoveParticleEffect[] newElement) { moveInfo.particleEffects = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                if (moveInfo.particleEffects[i].particleEffect == null) moveInfo.particleEffects[i].particleEffect = new ParticleInfo();
                                moveInfo.particleEffects[i].particleEffect.prefab = (GameObject)UFEEditorGUILayout.ObjectField("Particle Effect:", moveInfo.particleEffects[i].particleEffect.prefab, typeof(UnityEngine.GameObject), moveInfo);

                                EditorGUIUtility.labelWidth = 180;
                                moveInfo.particleEffects[i].particleEffect.stick = UFEEditorGUILayout.Toggle("Sticky", moveInfo.particleEffects[i].particleEffect.stick, moveInfo);
                                moveInfo.particleEffects[i].particleEffect.destroyOnMoveOver = UFEEditorGUILayout.Toggle("Destroy when move ends", moveInfo.particleEffects[i].particleEffect.destroyOnMoveOver, moveInfo);
                                EditorGUI.BeginDisabledGroup(moveInfo.particleEffects[i].particleEffect.destroyOnMoveOver);
                                {
                                    moveInfo.particleEffects[i].particleEffect.duration = (float)UFEEditorGUILayout.Fix64Field("Duration (seconds):", moveInfo.particleEffects[i].particleEffect.duration, moveInfo);
                                }
                                EditorGUI.EndDisabledGroup();

                                if (moveInfo.particleEffects[i].particleEffect.stick)
                                    moveInfo.particleEffects[i].particleEffect.followRotation = UFEEditorGUILayout.Toggle("Follow Rotation", moveInfo.particleEffects[i].particleEffect.followRotation, moveInfo);

                                if (moveInfo.animData.hitBoxDefinitionType == HitBoxDefinitionType.Custom && moveInfo.animData.customHitBoxDefinition != null)
                                {
                                    string[] definitionsSelection = new string[moveInfo.animData.customHitBoxDefinition.customHitBoxes.Length];
                                    for (int k = 0; k < definitionsSelection.Length; k++)
                                    {
                                        definitionsSelection[k] = moveInfo.animData.customHitBoxDefinition.customHitBoxes[k].name;
                                    }
                                    moveInfo.particleEffects[i].particleEffect.hitBoxDefinitionIndex = EditorGUILayout.Popup("Hitbox Reference:", moveInfo.particleEffects[i].particleEffect.hitBoxDefinitionIndex, definitionsSelection);

                                    CustomHitBox selectedHitBoxDef = moveInfo.animData.customHitBoxDefinition.customHitBoxes[moveInfo.particleEffects[i].particleEffect.hitBoxDefinitionIndex];
                                    int firstActive = totalFramesGlobal;
                                    int lastActive = -1;
                                    for (int e = 0; e < selectedHitBoxDef.activeFrames.Length; e++)
                                    {
                                        if (selectedHitBoxDef.activeFrames[e].active && e < firstActive) firstActive = e;
                                        if (selectedHitBoxDef.activeFrames[e].active && e > lastActive) lastActive = e;
                                    }
                                    //moveInfo.hits[i].activeFramesBegin = firstActive;
                                    //moveInfo.hits[i].activeFramesEnds = lastActive;
                                }
                                else
                                {
                                    moveInfo.particleEffects[i].particleEffect.bodyPart = (BodyPart)UFEEditorGUILayout.EnumPopup("Body Part:", moveInfo.particleEffects[i].particleEffect.bodyPart, moveInfo);
                                }

                                moveInfo.particleEffects[i].particleEffect.overrideRotation = UFEEditorGUILayout.Toggle("Override Prefab Rotation", moveInfo.particleEffects[i].particleEffect.overrideRotation, moveInfo);
                                if (moveInfo.particleEffects[i].particleEffect.overrideRotation)
                                    moveInfo.particleEffects[i].particleEffect.initialRotation = UFEEditorGUILayout.Vector3Field("Initial Rotation:", moveInfo.particleEffects[i].particleEffect.initialRotation, moveInfo);

                                moveInfo.particleEffects[i].particleEffect.positionOffSet = UFEEditorGUILayout.Vector3Field("Off Set (Position):", moveInfo.particleEffects[i].particleEffect.positionOffSet, moveInfo);
                                moveInfo.particleEffects[i].particleEffect.lockLocalPosition = UFEEditorGUILayout.Toggle("Lock Local Position", moveInfo.particleEffects[i].particleEffect.lockLocalPosition, moveInfo);
                                moveInfo.particleEffects[i].particleEffect.mirrorOn2PSide = UFEEditorGUILayout.Toggle("Mirror on Right Side:", moveInfo.particleEffects[i].particleEffect.mirrorOn2PSide, moveInfo);
                                EditorGUIUtility.labelWidth = 150;

                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                        if (UFEGUILayout.StyledButton("New Particle Effect", moveInfo))
                            moveInfo.particleEffects = UFEGUILayout.AddElement<MoveParticleEffect>(moveInfo.particleEffects, new MoveParticleEffect());

                        EditorGUI.indentLevel -= 1;

                    }
                    EditorGUILayout.EndVertical();
                }

            }
            EditorGUILayout.EndVertical();
        }
    }
}

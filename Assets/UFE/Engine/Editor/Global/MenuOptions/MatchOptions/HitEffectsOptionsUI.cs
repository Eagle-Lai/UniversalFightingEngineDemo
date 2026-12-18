using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class HitEffectsOptionsUI
    {
        public static void Edit(
            ref bool showHitOptions,
            GlobalInfo globalInfo
        )
        {
            // Hit Effects Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showHitOptions = UFEEditorGUILayout.Foldout(showHitOptions, "Preset Hit Effects", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.hitOptions,
                            delegate (HitOptions newElement)
                            {
                                globalInfo.hitOptions = newElement;
                            },
                            "global:hitEffects"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showHitOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        EditorGUIUtility.labelWidth = 230;

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                globalInfo.hitOptions.weakHit.editorToggle = UFEEditorGUILayout.Foldout(globalInfo.hitOptions.weakHit.editorToggle, "Weak Hit Effects", globalInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(globalInfo, globalInfo.hitOptions.weakHit,
                                        delegate (HitTypeOptions newElement)
                                        {
                                            globalInfo.hitOptions.weakHit = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (globalInfo.hitOptions.weakHit.editorToggle) HitOptionBlock(globalInfo.hitOptions.weakHit, globalInfo);
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                globalInfo.hitOptions.mediumHit.editorToggle = UFEEditorGUILayout.Foldout(globalInfo.hitOptions.mediumHit.editorToggle, "Medium Hit Effects", globalInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(globalInfo, globalInfo.hitOptions.mediumHit,
                                        delegate (HitTypeOptions newElement)
                                        {
                                            globalInfo.hitOptions.mediumHit = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (globalInfo.hitOptions.mediumHit.editorToggle) HitOptionBlock(globalInfo.hitOptions.mediumHit, globalInfo);
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                globalInfo.hitOptions.heavyHit.editorToggle = UFEEditorGUILayout.Foldout(globalInfo.hitOptions.heavyHit.editorToggle, "Heavy Hit Effects", globalInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(globalInfo, globalInfo.hitOptions.heavyHit,
                                        delegate (HitTypeOptions newElement)
                                        {
                                            globalInfo.hitOptions.heavyHit = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (globalInfo.hitOptions.heavyHit.editorToggle) HitOptionBlock(globalInfo.hitOptions.heavyHit, globalInfo);
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                globalInfo.hitOptions.crumpleHit.editorToggle = UFEEditorGUILayout.Foldout(globalInfo.hitOptions.crumpleHit.editorToggle, "Crumple Hit Effects", globalInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(globalInfo, globalInfo.hitOptions.crumpleHit,
                                        delegate (HitTypeOptions newElement)
                                        {
                                            globalInfo.hitOptions.crumpleHit = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (globalInfo.hitOptions.crumpleHit.editorToggle) HitOptionBlock(globalInfo.hitOptions.crumpleHit, globalInfo);
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                globalInfo.hitOptions.customHit1.editorToggle = UFEEditorGUILayout.Foldout(globalInfo.hitOptions.customHit1.editorToggle, "Custom Hit 1 Effects", globalInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(globalInfo, globalInfo.hitOptions.customHit1,
                                        delegate (HitTypeOptions newElement)
                                        {
                                            globalInfo.hitOptions.customHit1 = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (globalInfo.hitOptions.customHit1.editorToggle) HitOptionBlock(globalInfo.hitOptions.customHit1, globalInfo);
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                globalInfo.hitOptions.customHit2.editorToggle = UFEEditorGUILayout.Foldout(globalInfo.hitOptions.customHit2.editorToggle, "Custom Hit 2 Effects", globalInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(globalInfo, globalInfo.hitOptions.customHit2,
                                        delegate (HitTypeOptions newElement)
                                        {
                                            globalInfo.hitOptions.customHit2 = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (globalInfo.hitOptions.customHit2.editorToggle) HitOptionBlock(globalInfo.hitOptions.customHit2, globalInfo);
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                globalInfo.hitOptions.customHit3.editorToggle = UFEEditorGUILayout.Foldout(globalInfo.hitOptions.customHit3.editorToggle, "Custom Hit 3 Effects", globalInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(globalInfo, globalInfo.hitOptions.customHit3,
                                        delegate (HitTypeOptions newElement)
                                        {
                                            globalInfo.hitOptions.customHit3 = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (globalInfo.hitOptions.customHit3.editorToggle) HitOptionBlock(globalInfo.hitOptions.customHit3, globalInfo);
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                globalInfo.hitOptions.customHit4.editorToggle = UFEEditorGUILayout.Foldout(globalInfo.hitOptions.customHit4.editorToggle, "Custom Hit 4 Effects", globalInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(globalInfo, globalInfo.hitOptions.customHit4,
                                        delegate (HitTypeOptions newElement)
                                        {
                                            globalInfo.hitOptions.customHit4 = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (globalInfo.hitOptions.customHit4.editorToggle) HitOptionBlock(globalInfo.hitOptions.customHit4, globalInfo);
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                globalInfo.hitOptions.customHit5.editorToggle = UFEEditorGUILayout.Foldout(globalInfo.hitOptions.customHit5.editorToggle, "Custom Hit 5 Effects", globalInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(globalInfo, globalInfo.hitOptions.customHit5,
                                        delegate (HitTypeOptions newElement)
                                        {
                                            globalInfo.hitOptions.customHit5 = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (globalInfo.hitOptions.customHit5.editorToggle) HitOptionBlock(globalInfo.hitOptions.customHit5, globalInfo);
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                globalInfo.hitOptions.customHit6.editorToggle = UFEEditorGUILayout.Foldout(globalInfo.hitOptions.customHit6.editorToggle, "Custom Hit 6 Effects", globalInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(globalInfo, globalInfo.hitOptions.customHit6,
                                        delegate (HitTypeOptions newElement)
                                        {
                                            globalInfo.hitOptions.customHit6 = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (globalInfo.hitOptions.customHit6.editorToggle) HitOptionBlock(globalInfo.hitOptions.customHit6, globalInfo);
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                globalInfo.blockOptions.blockHitEffects.editorToggle = UFEEditorGUILayout.Foldout(globalInfo.blockOptions.blockHitEffects.editorToggle, "Block Hit Effects", globalInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(globalInfo, globalInfo.blockOptions.blockHitEffects,
                                        delegate (HitTypeOptions newElement)
                                        {
                                            globalInfo.blockOptions.blockHitEffects = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (globalInfo.blockOptions.blockHitEffects.editorToggle) HitOptionBlock(globalInfo.blockOptions.blockHitEffects, globalInfo);
                        }
                        EditorGUILayout.EndVertical();
                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                globalInfo.blockOptions.parryHitEffects.editorToggle = UFEEditorGUILayout.Foldout(globalInfo.blockOptions.parryHitEffects.editorToggle, "Parry Hit Effects", globalInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(globalInfo, globalInfo.blockOptions.parryHitEffects,
                                        delegate (HitTypeOptions newElement)
                                        {
                                            globalInfo.blockOptions.parryHitEffects = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (globalInfo.blockOptions.parryHitEffects.editorToggle) HitOptionBlock(globalInfo.blockOptions.parryHitEffects, globalInfo);
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        globalInfo.hitOptions.resetAnimationOnHit = UFEEditorGUILayout.Toggle("Restart Animation on Hit", globalInfo.hitOptions.resetAnimationOnHit, globalInfo);

                        EditorGUILayout.Space();
                        globalInfo.sortCharacterOnHit = UFEEditorGUILayout.Toggle("Sort Layer on Hit (2D Animations)", globalInfo.sortCharacterOnHit, globalInfo);
                        if (globalInfo.sortCharacterOnHit)
                        {
                            EditorGUI.indentLevel += 1;
                            globalInfo.foregroundSortLayer = UFEEditorGUILayout.IntField("Foreground Layer:", globalInfo.foregroundSortLayer, globalInfo);
                            globalInfo.backgroundSortLayer = UFEEditorGUILayout.IntField("Background Layer:", globalInfo.backgroundSortLayer, globalInfo);
                            EditorGUI.indentLevel -= 1;
                        }

                        EditorGUIUtility.labelWidth = 150;

                        EditorGUI.indentLevel -= 1;
                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }


        public static void HitOptionBlock(HitTypeOptions hit, GlobalInfo globalInfo)
        {
            HitOptionBlock(hit, false, globalInfo);
        }

        public static void HitOptionBlock(HitTypeOptions hit, bool disableFreezingTime, GlobalInfo globalInfo)
        {
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
            {
                EditorGUILayout.Space();
                EditorGUI.indentLevel += 1;

                hit.hitParticle = (GameObject)UFEEditorGUILayout.ObjectField("Particle Effect:", hit.hitParticle, typeof(UnityEngine.GameObject), globalInfo);
                hit.spawnPoint = (HitEffectSpawnPoint)UFEEditorGUILayout.EnumPopup("Spawn Point:", hit.spawnPoint, globalInfo);
                hit.killTime = (float)UFEEditorGUILayout.Fix64Field("Effect Duration:", hit.killTime, globalInfo);
                hit.hitSound = (AudioClip)UFEEditorGUILayout.ObjectField("Sound Effect:", hit.hitSound, typeof(UnityEngine.AudioClip), globalInfo);
                hit.sticky = UFEEditorGUILayout.Toggle("Stick to Character", hit.sticky, globalInfo);

                if (disableFreezingTime)
                {
                    EditorGUI.BeginDisabledGroup(true);
                    UFEEditorGUILayout.TextField("Freezing Time (seconds):", "(Automatic)", globalInfo);
                    UFEEditorGUILayout.TextField("Animation Speed", "(Automatic)", globalInfo);
                    EditorGUI.EndDisabledGroup();
                }
                else
                {
                    hit._freezingTime = UFEEditorGUILayout.Fix64Field("Freezing Time (seconds):", (float)hit._freezingTime, globalInfo);
                    hit._animationSpeed = UFEEditorGUILayout.Fix64Field("Animation Speed (%):", (float)hit._animationSpeed, globalInfo);
                }

                hit.autoHitStop = UFEEditorGUILayout.Toggle("Auto Hit Stop", hit.autoHitStop, globalInfo);
                if (!hit.autoHitStop)
                {
                    hit._hitStop = UFEEditorGUILayout.Fix64Field("Hit Stop (seconds):", (float)hit._hitStop, globalInfo);
                }
                else
                {
                    hit._hitStop = hit._freezingTime;
                }

                hit.mirrorOn2PSide = UFEEditorGUILayout.Toggle("Mirror on Right Side", hit.mirrorOn2PSide, globalInfo);
                hit.shakeCharacterOnHit = UFEEditorGUILayout.Toggle("Shake Character On Hit", hit.shakeCharacterOnHit, globalInfo);
                if (hit.shakeCharacterOnHit) hit._shakeDensity = UFEEditorGUILayout.Fix64Field("- Shake Density:", (float)hit._shakeDensity, globalInfo);
                hit.shakeCameraOnHit = UFEEditorGUILayout.Toggle("Shake Camera On Hit", hit.shakeCameraOnHit, globalInfo);
                if (hit.shakeCameraOnHit) hit._shakeCameraDensity = UFEEditorGUILayout.Fix64Field("- Shake Density:", (float)hit._shakeCameraDensity, globalInfo);

                EditorGUI.indentLevel -= 1;
                EditorGUILayout.Space();

            }
            EditorGUILayout.EndVertical();
        }
    }
}
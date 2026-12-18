using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class SoundEffectsOptionsUI
    {
        public static void Edit(
            ref bool soundOptions,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Sound Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    soundOptions = UFEEditorGUILayout.Foldout(soundOptions, "Sound Effects (" + moveInfo.soundEffects.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.soundEffects,
                            delegate (SoundEffect[] newElement)
                            {
                                moveInfo.soundEffects = newElement;
                            },
                            "move:soundeffects"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (soundOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (SoundEffect soundEffect in moveInfo.soundEffects)
                            castingValues.Add(soundEffect.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.soundEffects.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.soundEffects[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.soundEffects[i].castingFrame, 0, maxCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<SoundEffect>(moveInfo, moveInfo.soundEffects, moveInfo.soundEffects[i], delegate (SoundEffect[] newElement) { moveInfo.soundEffects = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();

                                moveInfo.soundEffects[i].soundEffectsToggle = UFEEditorGUILayout.Foldout(moveInfo.soundEffects[i].soundEffectsToggle, "Possible Sound Effects (" + moveInfo.soundEffects[i].sounds.Length + ")", moveInfo);
                                if (moveInfo.soundEffects[i].soundEffectsToggle)
                                {
                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                    {
                                        EditorGUIUtility.labelWidth = 150;
                                        for (int k = 0; k < moveInfo.soundEffects[i].sounds.Length; k++)
                                        {
                                            EditorGUILayout.Space();
                                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                            {
                                                EditorGUILayout.Space();
                                                EditorGUILayout.BeginHorizontal();
                                                {
                                                    moveInfo.soundEffects[i].sounds[k] = (AudioClip)UFEEditorGUILayout.ObjectField("Audio Clip:", moveInfo.soundEffects[i].sounds[k], typeof(UnityEngine.AudioClip), moveInfo);
                                                    if (GUILayout.Button("", "PaneOptions"))
                                                    {
                                                        UFEGUILayout.PaneOptions<AudioClip>(moveInfo, moveInfo.soundEffects[i].sounds, moveInfo.soundEffects[i].sounds[k], delegate (AudioClip[] newElement) { moveInfo.soundEffects[i].sounds = newElement; });
                                                    }
                                                }
                                                EditorGUILayout.EndHorizontal();
                                                EditorGUILayout.Space();
                                            }
                                            EditorGUILayout.EndVertical();
                                        }
                                        if (UFEGUILayout.StyledButton("New Sound Effect", moveInfo))
                                            moveInfo.soundEffects[i].sounds = UFEGUILayout.AddElement<AudioClip>(moveInfo.soundEffects[i].sounds, null);

                                    }
                                    EditorGUILayout.EndVertical();
                                }

                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                        if (UFEGUILayout.StyledButton("New Sound Effect", moveInfo))
                            moveInfo.soundEffects = UFEGUILayout.AddElement<SoundEffect>(moveInfo.soundEffects, new SoundEffect());

                        EditorGUI.indentLevel -= 1;

                    }
                    EditorGUILayout.EndVertical();
                }

            }
            EditorGUILayout.EndVertical();
        }
    }
}
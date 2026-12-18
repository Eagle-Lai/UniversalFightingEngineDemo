using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class CounterHitOptionsUI
    {
        public static void Edit(
            ref bool showCounterHitOptions,
            GlobalInfo globalInfo,
            CounterHitOptions counterHitOptions
        )
        {
            // Counter Hit Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showCounterHitOptions = UFEEditorGUILayout.Foldout(showCounterHitOptions, "Counter Hit Options", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.counterHitOptions,
                            delegate (CounterHitOptions newElement)
                            {
                                globalInfo.counterHitOptions = newElement;
                            },
                            "global:counterhit"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showCounterHitOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        EditorGUIUtility.labelWidth = 180;
                        counterHitOptions.startUpFrames = UFEEditorGUILayout.Toggle("Start Up Frames", counterHitOptions.startUpFrames, globalInfo);
                        counterHitOptions.activeFrames = UFEEditorGUILayout.Toggle("Active Frames", counterHitOptions.activeFrames, globalInfo);
                        counterHitOptions.recoveryFrames = UFEEditorGUILayout.Toggle("Recovery Frames", counterHitOptions.recoveryFrames, globalInfo);
                        counterHitOptions._damageMultiplier = UFEEditorGUILayout.Fix64Field("Damage Multiplier:", (float)counterHitOptions._damageMultiplier, globalInfo);
                        counterHitOptions._hitStunMultiplier = UFEEditorGUILayout.Fix64Field("Hit Stun Multiplier:", (float)counterHitOptions._hitStunMultiplier, globalInfo);
                        counterHitOptions.sound = (AudioClip)UFEEditorGUILayout.ObjectField("Sound File:", counterHitOptions.sound, typeof(AudioClip), globalInfo);
                        EditorGUIUtility.labelWidth = 150;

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
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class CharacterRotationOptionsUI
    {
        public static void Edit(
            ref bool showCharacterRotationOptions,
            GlobalInfo globalInfo
        )
        {
            // Character Rotation Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showCharacterRotationOptions = UFEEditorGUILayout.Foldout(showCharacterRotationOptions, "Character Rotation Options", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.characterRotationOptions,
                            delegate (CharacterRotationOptions newElement)
                            {
                                globalInfo.characterRotationOptions = newElement;
                            },
                            "global:rotation"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showCharacterRotationOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        EditorGUIUtility.labelWidth = 220;
                        globalInfo.characterRotationOptions.autoMirror = UFEEditorGUILayout.Toggle("Right Side Mirror", globalInfo.characterRotationOptions.autoMirror, globalInfo);
                        globalInfo.characterRotationOptions.alwaysFaceOpponent = UFEEditorGUILayout.Toggle("Always Face Opponent", globalInfo.characterRotationOptions.alwaysFaceOpponent, globalInfo);
                        globalInfo.characterRotationOptions.rotateWhileJumping = UFEEditorGUILayout.Toggle("Rotate While Jumping", globalInfo.characterRotationOptions.rotateWhileJumping, globalInfo);
#if !UFE_LITE && !UFE_BASIC
                        if (globalInfo.gameplayType == GameplayType._3DFighter)
                            globalInfo.characterRotationOptions.allowAirBorneSideSwitch = UFEEditorGUILayout.Toggle("Allow Airborne Side Switch", globalInfo.characterRotationOptions.allowAirBorneSideSwitch, globalInfo);
#endif

                        globalInfo.characterRotationOptions.rotateOnMoveOnly = UFEEditorGUILayout.Toggle("Rotate On Move Only", globalInfo.characterRotationOptions.rotateOnMoveOnly, globalInfo);

                        globalInfo.characterRotationOptions.fixRotationWhenStunned = UFEEditorGUILayout.Toggle("Fix Rotation When Stunned", globalInfo.characterRotationOptions.fixRotationWhenStunned, globalInfo);
                        globalInfo.characterRotationOptions.fixRotationWhenBlocking = UFEEditorGUILayout.Toggle("Fix Rotation When Blocking", globalInfo.characterRotationOptions.fixRotationWhenBlocking, globalInfo);
                        globalInfo.characterRotationOptions.fixRotationOnHit = UFEEditorGUILayout.Toggle("Fix Rotation On Hit", globalInfo.characterRotationOptions.fixRotationOnHit, globalInfo);
                        globalInfo.characterRotationOptions.allowCornerStealing = UFEEditorGUILayout.Toggle("Allow Corner Stealing", globalInfo.characterRotationOptions.allowCornerStealing, globalInfo);

                        globalInfo.characterRotationOptions.smoothRotation = UFEEditorGUILayout.Toggle("Smooth Rotation", globalInfo.characterRotationOptions.smoothRotation, globalInfo);
                        if (globalInfo.characterRotationOptions.smoothRotation)
                            globalInfo.characterRotationOptions._rotationSpeed = UFEEditorGUILayout.Fix64Field("Rotation Speed:", (float)globalInfo.characterRotationOptions._rotationSpeed, globalInfo);

                        globalInfo.characterRotationOptions._mirrorBlending = UFEEditorGUILayout.Fix64Field("Mirror Blending (Mecanim only):", (float)globalInfo.characterRotationOptions._mirrorBlending, globalInfo);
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
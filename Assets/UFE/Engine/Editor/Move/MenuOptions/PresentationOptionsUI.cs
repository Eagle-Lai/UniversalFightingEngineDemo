using System;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class PresentationOptionsUI
    {
        public static void Edit(
            ref bool showPresentationOptions,
            ref bool cameraOptions,
            ref float animTime,
            ref float animFrame,
            ref float camTime,
            ref float prevCamTime,
            ref float initialFieldOfView,
            ref Vector3 initialCamPosition,
            ref Quaternion initialCamRotation,
            ref bool characterWarning,
            ref string errorMsg,
            int maxCastingFrame,
            bool animationOptions,
            Rect position,
            ref GameObject characterPrefab,
            ref GameObject emulatedPlayer,
            ref GameObject emulatedCamera,
            ref GlobalInfo globalInfo,
            Action<GameObject, AnimationClip, int, bool, bool, bool, bool> AnimationSampler,
            Action<bool, bool> Clear,
            ref bool slowMoOptions,
            ref bool particleEffectsOptions,
            ref int totalFramesGlobal,
            ref bool soundOptions,
            ref bool textWarningOptions,
            ref bool sortOrderOptions,
            ref bool bodyPartVisibilityOptions,
            MoveInfo moveInfo
        )
        {
            // Presentation Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showPresentationOptions = UFEEditorGUILayout.Foldout(showPresentationOptions, "Presentation", null);
                    UFEGUILayout.PaneOptions("move:presentation");
                }
                EditorGUILayout.EndHorizontal();

                if (showPresentationOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        //EditorGUI.indentLevel += 1;

                        // Sound Options
                        SoundEffectsOptionsUI.Edit(
                            ref soundOptions,
                            maxCastingFrame,
                            position,
                            moveInfo
                        );


                        // Particle Effects Options
                        ParticleEffectsOptionsUI.Edit(
                            ref particleEffectsOptions,
                            maxCastingFrame,
                            totalFramesGlobal,
                            position,
                            moveInfo
                        );

                        // Cinematic Options
                        CinematicOptionsUI.Edit(
                            ref cameraOptions,
                            ref animTime,
                            ref animFrame,
                            ref camTime,
                            ref prevCamTime,
                            ref initialFieldOfView,
                            ref initialCamPosition,
                            ref initialCamRotation,
                            ref characterWarning,
                            ref errorMsg,
                            maxCastingFrame,
                            animationOptions,
                            position,
                            ref characterPrefab,
                            ref emulatedPlayer,
                            ref emulatedCamera,
                            moveInfo,
                            ref globalInfo,
                            AnimationSampler,
                            Clear
                        );


                        // Slow Mo Effect Options
                        SlowMotionEffectsOptionsUI.Edit(
                            ref slowMoOptions,
                            maxCastingFrame,
                            position,
                            moveInfo
                        );


                        // In Game Alert Options
                        TextAlertsOptionsUI.Edit(
                            ref textWarningOptions,
                            maxCastingFrame,
                            position,
                            moveInfo
                        );


                        // Body Parts Visibility Options
                        BodyPartsVisibilityChangesOptionsUI.Edit(
                            ref bodyPartVisibilityOptions,
                            maxCastingFrame,
                            position,
                            moveInfo
                        );


                        // Sort Order Changes
                        SortLayerOptionsUI.Edit(
                            ref sortOrderOptions,
                            maxCastingFrame,
                            position,
                            moveInfo
                        );

                        //EditorGUI.indentLevel -= 1;
                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}

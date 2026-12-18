using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class CharacterAnimationOptionsUI
    {
        public static void Edit(
            ref bool showAnimationOptions,
            CharacterInfo characterInfo
        )
        {
            // Animation Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showAnimationOptions = UFEEditorGUILayout.Foldout(showAnimationOptions, "Animator Options", null);
                    UFEGUILayout.PaneOptions("character:animation");
                }
                EditorGUILayout.EndHorizontal();

                if (showAnimationOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        EditorGUILayout.Space();

                        EditorGUIUtility.labelWidth = 200;
                        characterInfo.animationType = (AnimationType)UFEEditorGUILayout.EnumPopup("Animation Type:", characterInfo.animationType, characterInfo);
                        if (characterInfo.animationType == AnimationType.Mecanim3D)
                        {
                            characterInfo.avatar = (Avatar)UFEEditorGUILayout.ObjectField("Avatar:", characterInfo.avatar, typeof(Avatar), characterInfo);
                        }

                        if (characterInfo.animationType == AnimationType.Mecanim3D || characterInfo.animationType == AnimationType.Mecanim2D)
                        {
                            characterInfo.useScaleFlip = UFEEditorGUILayout.Toggle("Mirror Using Scale Flip", characterInfo.useScaleFlip, characterInfo);
                        }

                        characterInfo._blendingTime = UFEEditorGUILayout.Fix64Field("Default Blending Duration:", (float)characterInfo._blendingTime, characterInfo);
                        characterInfo.animationFlow = (AnimationFlow)UFEEditorGUILayout.EnumPopup("Animation Control:", characterInfo.animationFlow, characterInfo);
                        characterInfo.normalizeAnimationFrames = UFEEditorGUILayout.Toggle("Normalize Animation Frames", characterInfo.normalizeAnimationFrames, characterInfo);
#if UFE_LITE || UFE_BASIC || UFE_STANDARD
                        characterInfo.useAnimationMaps = false;
#else
                        characterInfo.useAnimationMaps = UFEEditorGUILayout.Toggle("Use Animation Maps", characterInfo.useAnimationMaps, characterInfo);
#endif
                        EditorGUIUtility.labelWidth = 150;


                        EditorGUILayout.Space();
                        EditorGUI.indentLevel -= 1;

                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class CustomControlsOptionsUI
    {
        public static void Edit(
            ref bool showCustomControls,
            CharacterInfo characterInfo,
            CustomControls customControls
        )
        {
            // Custom Controls Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showCustomControls = UFEEditorGUILayout.Foldout(showCustomControls, "Custom Controls", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(characterInfo, characterInfo.customControls,
                            delegate (CustomControls newElement)
                            {
                                characterInfo.customControls = newElement;
                            },
                            "character:customcontrols"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showCustomControls)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 200;

                        if (UFE.IsControlFreak2Installed)
                        {
                            customControls.overrideControlFreak = UFEEditorGUILayout.Toggle("Override Mobile Controls", customControls.overrideControlFreak, characterInfo);
                            if (customControls.overrideControlFreak)
                            {
                                customControls.controlFreak2Prefab = EditorGUILayout.ObjectField(new GUIContent("CF2 Prefab:",
                                    "Prefab of Control Freak 2 Input Rig with \'UFE Bridge\' component."),
                                    customControls.controlFreak2Prefab, typeof(InputTouchControllerBridge), false) as InputTouchControllerBridge;
                            }
                        }
#if !UFE_LITE && !UFE_BASIC
                        if (characterInfo.gameplayType == GameplayType._3DFighter)
                            customControls.zAxisMovement = UFEEditorGUILayout.Toggle("(3D) Allow Z Axis Movement", customControls.zAxisMovement, characterInfo);
#endif

                        customControls.disableJump = UFEEditorGUILayout.Toggle("Disable Jump", customControls.disableJump, characterInfo);
                        if (!customControls.disableJump)
                            customControls.jumpButton = (ButtonPress)UFEEditorGUILayout.EnumPopup("Override Jump Button:", customControls.jumpButton, characterInfo);

                        customControls.disableCrouch = UFEEditorGUILayout.Toggle("Disable Crouch", customControls.disableCrouch, characterInfo);
                        if (!customControls.disableCrouch)
                            customControls.crouchButton = (ButtonPress)UFEEditorGUILayout.EnumPopup("Override Crouch Button:", customControls.crouchButton, characterInfo);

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
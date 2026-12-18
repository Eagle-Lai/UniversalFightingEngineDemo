using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class GlobalInputOptionsUI
    {
        public static void Edit(
            ref bool showInputsOptions,
            ref bool player1InputOptions,
            ref bool player2InputOptions,
            ref bool cInputOptions,
            ref bool touchControllerOptions,
            GlobalInfo globalInfo
        )
        {
            // Inputs
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showInputsOptions = UFEEditorGUILayout.Foldout(showInputsOptions, "Input Options", null);
                    UFEGUILayout.PaneOptions("global:input");
                }
                EditorGUILayout.EndHorizontal();

                if (showInputsOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        string errorMsg = null;

                        globalInfo.inputOptions.inputManagerType = (InputManagerType)UFEEditorGUILayout.EnumPopup("Input Manager:", globalInfo.inputOptions.inputManagerType, globalInfo);
                        if (globalInfo.inputOptions.inputManagerType == InputManagerType.cInput && !UFE.IsCInputInstalled)
                        {
                            errorMsg = "You must have cInput installed\n in order to use this option.";
                        }
                        else if (globalInfo.inputOptions.inputManagerType == InputManagerType.ControlFreak && !UFE.IsControlFreakInstalled)
                        {
                            errorMsg = "You must have Control Freak installed\n in order to use this option.";
                        }
                        else if (globalInfo.inputOptions.inputManagerType == InputManagerType.Rewired && !UFE.IsRewiredInstalled)
                        {
                            errorMsg = "You must have Rewired installed\n in order to use this option.";
                        }

                        if (errorMsg != null)
                        {
                            GUILayout.BeginHorizontal("GroupBox");
                            GUILayout.Label(errorMsg, "CN EntryWarn");
                            GUILayout.EndHorizontal();
                        }
                        else
                        {
                            EditorGUILayout.Space();

                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                            {
                                EditorGUILayout.BeginHorizontal();
                                {
                                    player1InputOptions = UFEEditorGUILayout.Foldout(player1InputOptions, "Player 1 Inputs (" + globalInfo.player1_Inputs.Length + ")", null);

                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.player1_Inputs,
                                            delegate (InputReferences[] newElement)
                                            {
                                                globalInfo.player1_Inputs = newElement;
                                            }
                                        );
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                if (player1InputOptions) globalInfo.player1_Inputs = PlayerInputsBlock(globalInfo.player1_Inputs, globalInfo);
                            }
                            EditorGUILayout.EndVertical();

                            EditorGUILayout.Space();

                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                            {
                                EditorGUILayout.BeginHorizontal();
                                {
                                    player2InputOptions = UFEEditorGUILayout.Foldout(player2InputOptions, "Player 2 Inputs (" + globalInfo.player2_Inputs.Length + ")", null);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.player2_Inputs,
                                            delegate (InputReferences[] newElement)
                                            {
                                                globalInfo.player2_Inputs = newElement;
                                            }
                                        );
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                if (player2InputOptions) globalInfo.player2_Inputs = PlayerInputsBlock(globalInfo.player2_Inputs, globalInfo);
                            }
                            EditorGUILayout.EndVertical();

                            EditorGUILayout.Space();

                            if (globalInfo.inputOptions.inputManagerType == InputManagerType.cInput)
                            {
                                EditorGUILayout.Space();
                                cInputOptions = UFEEditorGUILayout.Foldout(cInputOptions, "cInput Preferences", null);
                                if (cInputOptions) CInputPreferences(globalInfo);
                            }
                            else if (globalInfo.inputOptions.inputManagerType == InputManagerType.ControlFreak)
                            {
                                EditorGUILayout.Space();
                                touchControllerOptions = UFEEditorGUILayout.Foldout(touchControllerOptions, "Control Freak Preferences", null);
                                if (touchControllerOptions) ControlFreakPreferences(globalInfo);
                            }
                            else if (globalInfo.inputOptions.inputManagerType == InputManagerType.NativeTouchControls)
                            {
                                EditorGUIUtility.labelWidth = 200;
                                globalInfo.inputOptions.nativeTouchControls = EditorGUILayout.ObjectField(new GUIContent("Touch Controls Prefab:",
                                "Prefab must contain a component that inherits AbstractInputController."),
                                globalInfo.inputOptions.nativeTouchControls, typeof(GameObject), false) as GameObject;
                                EditorGUIUtility.labelWidth = 150;
                            }
                        }

                        EditorGUILayout.Space();
                        EditorGUIUtility.labelWidth = 180;

                        globalInfo.inputOptions.forceDigitalInput = UFEEditorGUILayout.Toggle("Force Digital Input", globalInfo.inputOptions.forceDigitalInput, globalInfo);
                        globalInfo.inputOptions.confirmButton = (ButtonPress)UFEEditorGUILayout.EnumPopup("Confirm Button:", globalInfo.inputOptions.confirmButton, globalInfo);
                        globalInfo.inputOptions.cancelButton = (ButtonPress)UFEEditorGUILayout.EnumPopup("Cancel Button:", globalInfo.inputOptions.cancelButton, globalInfo);
                        EditorGUIUtility.labelWidth = 150;



                        EditorGUI.indentLevel -= 1;
                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }
        public static InputReferences[] PlayerInputsBlock(InputReferences[] inputReferences, GlobalInfo globalInfo)
        {
            bool controlFreakInstalled = UFE.IsControlFreakInstalled;
            bool cInputInstalled = UFE.IsCInputInstalled;

            EditorGUIUtility.labelWidth = 180;
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
            {
                for (int i = 0; i < inputReferences.Length; i++)
                {
                    EditorGUILayout.Space();
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUILayout.BeginHorizontal();
                        {
                            inputReferences[i].inputType = (InputType)UFEEditorGUILayout.EnumPopup("Input Type:", inputReferences[i].inputType, globalInfo);
                            if (GUILayout.Button("", "PaneOptions"))
                            {
                                if (inputReferences.Equals(globalInfo.player1_Inputs))
                                {
                                    UFEGUILayout.PaneOptions<InputReferences>(globalInfo, globalInfo.player1_Inputs, globalInfo.player1_Inputs[i], delegate (InputReferences[] newElement) { globalInfo.player1_Inputs = newElement; });
                                }
                                else
                                {
                                    UFEGUILayout.PaneOptions<InputReferences>(globalInfo, globalInfo.player2_Inputs, globalInfo.player2_Inputs[i], delegate (InputReferences[] newElement) { globalInfo.player2_Inputs = newElement; });
                                }
                                //PaneOptions<InputReferences>(inputReferences, inputReferences[i], delegate (InputReferences[] newElement) { inputReferences = newElement; });
                            }
                        }
                        EditorGUILayout.EndHorizontal();

                        if (inputReferences[i].inputType == InputType.Button)
                        {
                            inputReferences[i].engineRelatedButton = (ButtonPress)UFEEditorGUILayout.EnumPopup("UFE Button Reference:", inputReferences[i].engineRelatedButton, globalInfo);
                        }

                        if (cInputInstalled && globalInfo.inputOptions.inputManagerType == InputManagerType.cInput)
                        {
                            if (inputReferences[i].inputType == InputType.Button)
                            {
                                inputReferences[i].inputButtonName = UFEEditorGUILayout.TextField("cInput Button Name:", inputReferences[i].inputButtonName, globalInfo);
                                inputReferences[i].cInputPositiveDefaultKey = UFEEditorGUILayout.TextField("cInput Default Key:", inputReferences[i].cInputPositiveDefaultKey, globalInfo);
                                inputReferences[i].cInputPositiveAlternativeKey = UFEEditorGUILayout.TextField("cInput Alternative Key:", inputReferences[i].cInputPositiveAlternativeKey, globalInfo);
                            }
                            else
                            {
                                inputReferences[i].inputButtonName = UFEEditorGUILayout.TextField("cInput Axis Name:", inputReferences[i].inputButtonName, globalInfo);
                                EditorGUILayout.Space();
                                EditorGUILayout.LabelField("cInput:");

                                inputReferences[i].cInputPositiveKeyName = UFEEditorGUILayout.TextField("Positive Value -> Button:", inputReferences[i].cInputPositiveKeyName, globalInfo);
                                inputReferences[i].cInputPositiveDefaultKey = UFEEditorGUILayout.TextField("Positive Value -> Default Key:", inputReferences[i].cInputPositiveDefaultKey, globalInfo);
                                inputReferences[i].cInputPositiveAlternativeKey = UFEEditorGUILayout.TextField("Positive Value -> Alt Key:", inputReferences[i].cInputPositiveAlternativeKey, globalInfo);
                                EditorGUILayout.Space();
                                inputReferences[i].cInputNegativeKeyName = UFEEditorGUILayout.TextField("Negative Value -> Button:", inputReferences[i].cInputNegativeKeyName, globalInfo);
                                inputReferences[i].cInputNegativeDefaultKey = UFEEditorGUILayout.TextField("Negative Value -> Default Key:", inputReferences[i].cInputNegativeDefaultKey, globalInfo);
                                inputReferences[i].cInputNegativeAlternativeKey = UFEEditorGUILayout.TextField("Negative Value -> Alt Key:", inputReferences[i].cInputNegativeAlternativeKey, globalInfo);
                            }
                        }
                        else if (controlFreakInstalled && globalInfo.inputOptions.inputManagerType == InputManagerType.ControlFreak)
                        {
                            if (inputReferences[i].inputType == InputType.Button)
                            {
                                inputReferences[i].inputButtonName = UFEEditorGUILayout.TextField("CF Button Name:", inputReferences[i].inputButtonName, globalInfo);
                            }
                            else
                            {
                                inputReferences[i].inputButtonName = UFEEditorGUILayout.TextField("CF Axis Name:", inputReferences[i].inputButtonName, globalInfo);
                            }
                        }
                        else
                        {
                            if (inputReferences[i].inputType == InputType.Button)
                            {
                                inputReferences[i].inputButtonName = UFEEditorGUILayout.TextField("Input Manager Reference:", inputReferences[i].inputButtonName, globalInfo);
                            }
                            else
                            {
                                inputReferences[i].inputButtonName = UFEEditorGUILayout.TextField("Keyboard Axis Reference:", inputReferences[i].inputButtonName, globalInfo);
                                inputReferences[i].joystickAxisName = UFEEditorGUILayout.TextField("Joystick Axis Reference:", inputReferences[i].joystickAxisName, globalInfo);
                                inputReferences[i].joystickAxisNameAlt = UFEEditorGUILayout.TextField("Joystick Axis Reference Alt:", inputReferences[i].joystickAxisNameAlt, globalInfo);
                            }
                        }

                        if (inputReferences[i].engineRelatedButton != ButtonPress.Start)
                        {
                            string label1 = null;
                            string label2 = null;
                            string label3 = null;
                            string label4 = null;
                            string label5 = null;
                            string label6 = null;
                            if (inputReferences[i].inputType == InputType.Button)
                            {
                                label1 = "Button Icon:";
                            }
                            else if (inputReferences[i].inputType == InputType.HorizontalAxis)
                            {
                                label1 = "Axis Right Icon:";
                                label2 = "Axis Left Icon:";
                                label3 = "Axis Up-Right Icon:";
                                label4 = "Axis Up-Left Icon:";
                                label5 = "Axis Down-Right Icon:";
                                label6 = "Axis Down-Left Icon:";
                            }
                            else if (inputReferences[i].inputType == InputType.VerticalAxis)
                            {
                                label1 = "Axis Up Icon:";
                                label2 = "Axis Down Icon:";
                            }

                            EditorGUILayout.BeginHorizontal();
                            {
                                EditorGUILayout.LabelField(label1, GUILayout.Width(160));
                                inputReferences[i].inputViewerIcon1 = (Texture2D)UFEEditorGUILayout.ObjectField(inputReferences[i].inputViewerIcon1, typeof(Texture2D), globalInfo);
                            }
                            EditorGUILayout.EndHorizontal();

                            if (label2 != null)
                            {
                                EditorGUILayout.BeginHorizontal();
                                {
                                    EditorGUILayout.LabelField(label2, GUILayout.Width(160));
                                    inputReferences[i].inputViewerIcon2 = (Texture2D)UFEEditorGUILayout.ObjectField(inputReferences[i].inputViewerIcon2, typeof(Texture2D), globalInfo);
                                }
                                EditorGUILayout.EndHorizontal();
                            }
                            if (label3 != null)
                            {
                                EditorGUILayout.BeginHorizontal();
                                {
                                    EditorGUILayout.LabelField(label3, GUILayout.Width(160));
                                    inputReferences[i].inputViewerIcon3 = (Texture2D)UFEEditorGUILayout.ObjectField(inputReferences[i].inputViewerIcon3, typeof(Texture2D), globalInfo);
                                }
                                EditorGUILayout.EndHorizontal();
                            }
                            if (label4 != null)
                            {
                                EditorGUILayout.BeginHorizontal();
                                {
                                    EditorGUILayout.LabelField(label4, GUILayout.Width(160));
                                    inputReferences[i].inputViewerIcon4 = (Texture2D)UFEEditorGUILayout.ObjectField(inputReferences[i].inputViewerIcon4, typeof(Texture2D), globalInfo);
                                }
                                EditorGUILayout.EndHorizontal();
                            }
                            if (label5 != null)
                            {
                                EditorGUILayout.BeginHorizontal();
                                {
                                    EditorGUILayout.LabelField(label5, GUILayout.Width(160));
                                    inputReferences[i].inputViewerIcon5 = (Texture2D)UFEEditorGUILayout.ObjectField(inputReferences[i].inputViewerIcon5, typeof(Texture2D), globalInfo);
                                }
                                EditorGUILayout.EndHorizontal();
                            }
                            if (label6 != null)
                            {
                                EditorGUILayout.BeginHorizontal();
                                {
                                    EditorGUILayout.LabelField(label6, GUILayout.Width(160));
                                    inputReferences[i].inputViewerIcon6 = (Texture2D)UFEEditorGUILayout.ObjectField(inputReferences[i].inputViewerIcon6, typeof(Texture2D), globalInfo);
                                }
                                EditorGUILayout.EndHorizontal();
                            }
                        }

                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();
                }

                if (UFEGUILayout.StyledButton("New Input", globalInfo))
                    inputReferences = UFEGUILayout.AddElement<InputReferences>(inputReferences, new InputReferences());

            }
            EditorGUILayout.EndVertical();
            EditorGUILayout.Space();
            EditorGUIUtility.labelWidth = 150;

            return inputReferences;
        }

        public static void CInputPreferences(GlobalInfo globalInfo)
        {
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
            {
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                {
                    EditorGUI.indentLevel += 1;
                    EditorGUILayout.Space();
                    globalInfo.inputOptions.cInputAllowDuplicates = UFEEditorGUILayout.Toggle("Allow Duplicates:", globalInfo.inputOptions.cInputAllowDuplicates, globalInfo);
                    globalInfo.inputOptions.cInputGravity = (float)UFEEditorGUILayout.Fix64Field("Gravity:", globalInfo.inputOptions.cInputGravity, globalInfo);
                    globalInfo.inputOptions.cInputSensitivity = (float)UFEEditorGUILayout.Fix64Field("Sensibility:", globalInfo.inputOptions.cInputSensitivity, globalInfo);
                    globalInfo.inputOptions.cInputDeadZone = (float)UFEEditorGUILayout.Fix64Field("Dead Zone:", globalInfo.inputOptions.cInputDeadZone, globalInfo);
                    globalInfo.inputOptions.cInputSkin = UFEEditorGUILayout.ObjectField("Skin:", globalInfo.inputOptions.cInputSkin, typeof(GUISkin), globalInfo) as GUISkin;
                    EditorGUILayout.Space();
                    EditorGUI.indentLevel -= 1;
                }
                EditorGUILayout.EndVertical();
            }
            EditorGUILayout.EndVertical();
        }

        public static void ControlFreakPreferences(GlobalInfo globalInfo)
        {
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
            {
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                {
                    EditorGUI.indentLevel += 1;
                    EditorGUILayout.Space();

                    if (UFE.IsControlFreak2Installed)
                    {
                        globalInfo.inputOptions.controlFreak2Prefab = EditorGUILayout.ObjectField(new GUIContent("CF2 Prefab:",
                            "Prefab of Control Freak 2 Input Rig with \'UFE Bridge\' component."),
                            globalInfo.inputOptions.controlFreak2Prefab, typeof(InputTouchControllerBridge), false) as InputTouchControllerBridge;
                    }

                    if (UFE.IsControlFreak1Installed)
                    {
                        if (UFE.IsControlFreak2Installed && (globalInfo.inputOptions.controlFreakPrefab != null))
                            EditorGUILayout.HelpBox("Please, switch to Control Freak 2.", MessageType.Info);

                        globalInfo.inputOptions.controlFreakPrefab = UFEEditorGUILayout.ObjectField("CF1 Prefab:",
                            globalInfo.inputOptions.controlFreakPrefab, typeof(GameObject), globalInfo) as GameObject;

                        globalInfo.inputOptions.controlFreakDeadZone = (float)UFEEditorGUILayout.Fix64Field("Dead Zone:", globalInfo.inputOptions.controlFreakDeadZone, globalInfo);
                    }

                    EditorGUILayout.Space();
                    EditorGUI.indentLevel -= 1;
                }
                EditorGUILayout.EndVertical();
            }
            EditorGUILayout.EndVertical();
        }
    }
}
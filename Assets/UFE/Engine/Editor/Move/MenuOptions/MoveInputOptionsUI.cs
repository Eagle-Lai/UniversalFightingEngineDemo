using FPLibrary;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class MoveInputOptionsUI
    {
        public static void Edit(
            ref bool inputOptions,
            MoveInfo moveInfo
        )
        {
            // Input Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    inputOptions = UFEEditorGUILayout.Foldout(inputOptions, "Player Inputs", null);
                    UFEGUILayout.PaneOptions("move:input");
                }
                EditorGUILayout.EndHorizontal();

                if (inputOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                moveInfo.defaultInputs.editorToggle = UFEEditorGUILayout.Foldout(moveInfo.defaultInputs.editorToggle, "Default Inputs", moveInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(moveInfo, moveInfo.defaultInputs,
                                        delegate (MoveInputs newElement)
                                        {
                                            moveInfo.defaultInputs = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (moveInfo.defaultInputs.editorToggle)
                            {
                                InputsBlock(moveInfo.defaultInputs, moveInfo);
                            }
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                moveInfo.altInputs.editorToggle = UFEEditorGUILayout.Foldout(moveInfo.altInputs.editorToggle, "Alternative Inputs", moveInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(moveInfo, moveInfo.altInputs,
                                        delegate (MoveInputs newElement)
                                        {
                                            moveInfo.altInputs = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (moveInfo.altInputs.editorToggle)
                            {
                                InputsBlock(moveInfo.altInputs, moveInfo);
                            }
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUI.indentLevel -= 1;
                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();
                }

            }
            EditorGUILayout.EndVertical();
        }

        private static void InputsBlock(MoveInputs moveInputs, MoveInfo moveInfo)
        {
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
            {
                EditorGUILayout.Space();
                EditorGUI.indentLevel += 1;
                // Button Sequence
                moveInputs.buttonSequenceToggle = UFEEditorGUILayout.Foldout(moveInputs.buttonSequenceToggle, "Button Sequences (" + moveInputs.buttonSequence.Length + ")", moveInfo);
                if (moveInputs.buttonSequenceToggle)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 200;
                        moveInputs.chargeMove = UFEEditorGUILayout.Toggle("Charge Move", moveInputs.chargeMove, moveInfo);
                        if (moveInputs.chargeMove)
                        {
                            moveInputs._chargeTiming = UFEEditorGUILayout.Fix64Field("Charge Timing:", (float)FPMath.Max(moveInputs._chargeTiming, 0.2), moveInfo);
                        }

                        moveInputs.allowInputLeniency = UFEEditorGUILayout.Toggle("Allow Input Leniency", moveInputs.allowInputLeniency, moveInfo);
                        if (moveInputs.allowInputLeniency)
                        {
                            moveInputs.leniencyBuffer = UFEEditorGUILayout.IntSlider("Leniency Input Buffer:", moveInputs.leniencyBuffer, 1, 8, moveInfo);
                        }
                        moveInputs.allowNegativeEdge = UFEEditorGUILayout.Toggle("Allow Negative Edge", moveInputs.allowNegativeEdge, moveInfo);
                        moveInputs.forceAxisPrecision = UFEEditorGUILayout.Toggle("Force Axis Precision", moveInputs.forceAxisPrecision, moveInfo);
                        EditorGUIUtility.labelWidth = 150;

                        for (int i = 0; i < moveInputs.buttonSequence.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInputs.buttonSequence[i] = (ButtonPress)UFEEditorGUILayout.EnumPopup("Button:", moveInputs.buttonSequence[i], moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<ButtonPress>(moveInfo, moveInputs.buttonSequence, moveInputs.buttonSequence[i], delegate (ButtonPress[] newElement) { moveInputs.buttonSequence = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                        EditorGUILayout.Space();
                        if (UFEGUILayout.StyledButton("New Button Sequence", moveInfo))
                            moveInputs.buttonSequence = UFEGUILayout.AddElement<ButtonPress>(moveInputs.buttonSequence, ButtonPress.Forward);

                        EditorGUI.indentLevel -= 1;
                    }
                    EditorGUILayout.EndVertical();
                }

                // Button Execution
                moveInputs.buttonExecutionToggle = UFEEditorGUILayout.Foldout(moveInputs.buttonExecutionToggle, "Button Executions (" + moveInputs.buttonExecution.Length + ")", moveInfo);
                if (moveInputs.buttonExecutionToggle)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 200;

                        moveInputs.onPressExecution = UFEEditorGUILayout.Toggle("On Button Press", moveInputs.onPressExecution, moveInfo);
                        moveInputs.onReleaseExecution = UFEEditorGUILayout.Toggle("On Button Release", moveInputs.onReleaseExecution, moveInfo);
                        if (moveInputs.onReleaseExecution)
                            moveInputs.requireButtonPress = UFEEditorGUILayout.Toggle("- Requires Press First", moveInputs.requireButtonPress, moveInfo);

                        for (int i = 0; i < moveInputs.buttonExecution.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInputs.buttonExecution[i] = (ButtonPress)UFEEditorGUILayout.EnumPopup("Button:", moveInputs.buttonExecution[i], moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<ButtonPress>(moveInfo, moveInputs.buttonExecution, moveInputs.buttonExecution[i], delegate (ButtonPress[] newElement) { moveInputs.buttonExecution = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndHorizontal();
                        }
                        EditorGUILayout.Space();
                        if (UFEGUILayout.StyledButton("New Button Execution", moveInfo))
                            moveInputs.buttonExecution = UFEGUILayout.AddElement<ButtonPress>(moveInputs.buttonExecution, ButtonPress.Button1);

                        EditorGUI.indentLevel -= 1;
                        EditorGUIUtility.labelWidth = 150;

                    }
                    EditorGUILayout.EndVertical();
                }
                EditorGUI.indentLevel -= 1;
                EditorGUILayout.Space();

            }
            EditorGUILayout.EndVertical();
        }
    }
}
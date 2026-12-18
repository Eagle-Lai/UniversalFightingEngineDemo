using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class KnockDownOptionsUI
    {
        public static void Edit(
            ref bool showKnockDownOptions,
            GlobalInfo globalInfo,
            KnockDownOptions knockDownOptions
        )
        {
            // Knock Down Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showKnockDownOptions = UFEEditorGUILayout.Foldout(showKnockDownOptions, "Knock Down Options", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.knockDownOptions,
                            delegate (KnockDownOptions newElement)
                            {
                                globalInfo.knockDownOptions = newElement;
                            },
                            "global:knockdown"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showKnockDownOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        EditorGUIUtility.labelWidth = 180;
                        KnockdownOptionsBlock("Default Knockdown", knockDownOptions.air, globalInfo);
                        KnockdownOptionsBlock("High Knockdown", knockDownOptions.high, globalInfo);
                        KnockdownOptionsBlock("Mid Knockdown", knockDownOptions.highLow, globalInfo);
                        KnockdownOptionsBlock("Sweep Knockdown", knockDownOptions.sweep, globalInfo);
                        KnockdownOptionsBlock("Crumple Knockdown", knockDownOptions.crumple, globalInfo);
                        KnockdownOptionsBlock("Wall Bounce Knockdown", knockDownOptions.wallbounce, globalInfo);
                        EditorGUIUtility.labelWidth = 150;


                        EditorGUI.indentLevel -= 1;
                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }

        public static void KnockdownOptionsBlock(string label, SubKnockdownOptions option, GlobalInfo globalInfo)
        {
            option.editorToggle = UFEEditorGUILayout.Foldout(option.editorToggle, label, globalInfo);
            if (option.editorToggle)
            {
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                {
                    EditorGUILayout.Space();
                    EditorGUI.indentLevel += 1;
                    EditorGUIUtility.labelWidth = 200;

                    if (label == "Crumple Knockdown")
                    {
                        option._knockedOutTime = UFEEditorGUILayout.Fix64Field("Knockout Time:", (float)option._knockedOutTime, globalInfo);
                        option._standUpTime = UFEEditorGUILayout.Fix64Field("Stand Up Time:", (float)option._standUpTime, globalInfo);
                        option.hideHitBoxes = UFEEditorGUILayout.Toggle("Hide Hit Boxes", option.hideHitBoxes, globalInfo);
                    }
                    else
                    {
                        option._knockedOutTime = UFEEditorGUILayout.Fix64Field("Knockout Time:", (float)option._knockedOutTime, globalInfo);
                        option._standUpTime = UFEEditorGUILayout.Fix64Field("Stand Up Time:", (float)option._standUpTime, globalInfo);
                        option.hideHitBoxes = UFEEditorGUILayout.Toggle("Knockdown Hit Boxes", option.hideHitBoxes, globalInfo);

                        if (label != "Default Knockdown")
                        {
                            if (globalInfo.gameplayType == GameplayType._2DFighter)
                                option._predefinedPushForce = UFEEditorGUILayout.FPVector2Field("Predefined Push Force:", option._predefinedPushForce, globalInfo);
                            else
                                option._predefinedPushForce = UFEEditorGUILayout.FPVectorField("Predefined Push Force:", option._predefinedPushForce, globalInfo);
                        }
                    }

                    option.allowQuickStand = UFEEditorGUILayout.Toggle("Allow Quick Stand", option.allowQuickStand, globalInfo);
                    if (option.allowQuickStand)
                        KnockDownModifierOptionsBlock("Quick Stand Options", option.QuickStand, globalInfo);

                    option.allowDelayedStand = UFEEditorGUILayout.Toggle("Allow Delayed Stand", option.allowDelayedStand, globalInfo);
                    if (option.allowDelayedStand)
                        KnockDownModifierOptionsBlock("Delayed Stand Options", option.DelayedStand, globalInfo);

                    EditorGUIUtility.labelWidth = 150;
                    EditorGUI.indentLevel -= 1;
                    EditorGUILayout.Space();

                }
                EditorGUILayout.EndVertical();
            }
        }

        public static void KnockDownModifierOptionsBlock(string label, KnockDownModifier modifier, GlobalInfo globalInfo)
        {
            modifier.editorToggle = UFEEditorGUILayout.Foldout(modifier.editorToggle, label, globalInfo);
            if (modifier.editorToggle)
            {
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                {
                    EditorGUILayout.Space();
                    EditorGUI.indentLevel += 1;
                    EditorGUIUtility.labelWidth = 220;

                    string subLabel = "";
                    if (label == "Quick Stand Options")
                    {
                        subLabel = "Stun Time Deducted";
                    }
                    else
                    {
                        modifier.stayDownOnButtonHeld = UFEEditorGUILayout.Toggle("Stay Down On Button Held", modifier.stayDownOnButtonHeld, globalInfo);

                        if (modifier.stayDownOnButtonHeld)
                        {
                            subLabel = "Stun Time Set";
                        }
                        else
                        {
                            subLabel = "Stun Time Added";
                        }
                    }

                    modifier.knockDownTimeModifier = UFEEditorGUILayout.Fix64Field(subLabel, (float)modifier.knockDownTimeModifier, globalInfo);

                    EditorGUILayout.LabelField("Button Execution");
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        for (int i = 0; i < modifier.triggerButtons.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    modifier.triggerButtons[i] = (ButtonPress)UFEEditorGUILayout.EnumPopup("Button:", modifier.triggerButtons[i], globalInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<ButtonPress>(globalInfo, modifier.triggerButtons, modifier.triggerButtons[i], delegate (ButtonPress[] newElement) { modifier.triggerButtons = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                        EditorGUILayout.Space();
                        if (UFEGUILayout.StyledButton("New Button", globalInfo))
                            modifier.triggerButtons = UFEGUILayout.AddElement<ButtonPress>(modifier.triggerButtons, ButtonPress.Button1);

                        EditorGUI.indentLevel -= 1;
                    }
                    EditorGUILayout.EndVertical();

                    EditorGUIUtility.labelWidth = 200;
                    EditorGUI.indentLevel -= 1;
                    EditorGUILayout.Space();
                }
                EditorGUILayout.EndVertical();
            }
        }
    }
}
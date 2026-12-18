using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class ComboOptionsUI
    {
        public static void Edit(
            ref bool showComboOptions,
            GlobalInfo globalInfo,
            ComboOptions comboOptions
        )
        {
            // Combo Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showComboOptions = UFEEditorGUILayout.Foldout(showComboOptions, "Combo Options", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.comboOptions,
                            delegate (ComboOptions newElement)
                            {
                                globalInfo.comboOptions = newElement;
                            },
                            "global:combo"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showComboOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        UFEGUILayout.SubGroupTitle("General");
                        EditorGUIUtility.labelWidth = 220;
                        comboOptions.comboDisplayMode = (ComboDisplayMode)UFEEditorGUILayout.EnumPopup("Display Mode:", comboOptions.comboDisplayMode, globalInfo);
                        comboOptions.maxCombo = UFEEditorGUILayout.IntField("Maximum Hits:", comboOptions.maxCombo, globalInfo);

                        comboOptions.hitStunDeterioration = (Sizes)UFEEditorGUILayout.EnumPopup("Hit Stun Deterioration:", comboOptions.hitStunDeterioration, globalInfo);
                        EditorGUI.BeginDisabledGroup(comboOptions.hitStunDeterioration == Sizes.None);
                        {
                            comboOptions._minHitStun = UFEEditorGUILayout.IntField("Minimum Hit Stun (frames):", comboOptions._minHitStun, globalInfo);
                        }
                        EditorGUI.EndDisabledGroup();

                        comboOptions.damageDeterioration = (Sizes)UFEEditorGUILayout.EnumPopup("Damage Deterioration:", comboOptions.damageDeterioration, globalInfo);

                        comboOptions.maxConsecutiveCrumple = UFEEditorGUILayout.IntField("Max Crumple Hits:", comboOptions.maxConsecutiveCrumple, globalInfo);

                        EditorGUILayout.Space();

                        UFEGUILayout.SubGroupTitle("Air Combos");
                        comboOptions.airJuggleDeterioration = (Sizes)UFEEditorGUILayout.EnumPopup("Air-Juggle Deterioration:", comboOptions.airJuggleDeterioration, globalInfo);
                        comboOptions.airJuggleDeteriorationType = (AirJuggleDeteriorationType)UFEEditorGUILayout.EnumPopup("Air-Juggle Deterioration Type:", comboOptions.airJuggleDeteriorationType, globalInfo);
                        EditorGUI.BeginDisabledGroup(comboOptions.airJuggleDeterioration == Sizes.None);
                        {
                            comboOptions._minPushForce = UFEEditorGUILayout.Fix64Field("Minimum Juggle Force (Y):", (float)comboOptions._minPushForce, globalInfo);
                        }
                        EditorGUI.EndDisabledGroup();

                        comboOptions._knockBackMinForce = UFEEditorGUILayout.Fix64Field("Mininum Knock Back Force (X):", (float)comboOptions._knockBackMinForce, globalInfo);
                        comboOptions.airRecoveryType = (AirRecoveryType)UFEEditorGUILayout.EnumPopup("Air Recovery Type:", comboOptions.airRecoveryType, globalInfo);
                        comboOptions.resetFallingForceOnHit = UFEEditorGUILayout.Toggle("Reset Falling Force On Hit", comboOptions.resetFallingForceOnHit, globalInfo);
                        comboOptions.neverCornerPush = UFEEditorGUILayout.Toggle("Never Corner Push", comboOptions.neverCornerPush, globalInfo);

                        //comboOptions.neverAirRecover = UFEEditorGUILayout.Toggle("Never Air-Recover", comboOptions.neverAirRecover, globalInfo);

                        comboOptions.fixJuggleWeight = UFEEditorGUILayout.Toggle("Fixed Juggle Weight", comboOptions.fixJuggleWeight, globalInfo);
                        comboOptions._juggleWeight = UFEEditorGUILayout.Fix64Field("Juggle Weight:", (float)comboOptions._juggleWeight, globalInfo);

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
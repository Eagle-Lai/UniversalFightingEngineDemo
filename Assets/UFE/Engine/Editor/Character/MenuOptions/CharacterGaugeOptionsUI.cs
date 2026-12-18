using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class CharacterGaugeOptionsUI
    {
        public static void Edit(
            ref bool showGaugeDisplayOptions,
            CharacterInfo characterInfo
        )
        {
            // Gauge Display Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showGaugeDisplayOptions = UFEEditorGUILayout.Foldout(showGaugeDisplayOptions, "Gauge Options (" + characterInfo.gaugeOptions.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(characterInfo, characterInfo.gaugeOptions,
                            delegate (GaugeInfo[] newElement)
                            {
                                characterInfo.gaugeOptions = newElement;
                            },
                            "character:gaugedisplay"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showGaugeDisplayOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUIUtility.labelWidth = 180;
                        EditorGUI.indentLevel += 1;

                        for (int i = 0; i < characterInfo.gaugeOptions.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            EditorGUILayout.Space();

                            EditorGUILayout.BeginHorizontal();
                            characterInfo.gaugeOptions[i].gaugeId = (GaugeId)UFEEditorGUILayout.EnumPopup("Gauge Id:", characterInfo.gaugeOptions[i].gaugeId, characterInfo);
                            if (GUILayout.Button("", "PaneOptions"))
                            {
                                UFEGUILayout.PaneOptions<GaugeInfo>(characterInfo, characterInfo.gaugeOptions, characterInfo.gaugeOptions[i], delegate (GaugeInfo[] newElement) { characterInfo.gaugeOptions = newElement; });
                            }
                            EditorGUILayout.EndHorizontal();

                            characterInfo.gaugeOptions[i].description = UFEEditorGUILayout.TextField("Description:", characterInfo.gaugeOptions[i].description, characterInfo);
                            characterInfo.gaugeOptions[i].initialValue = UFEEditorGUILayout.Fix64Field("Initial Value:", characterInfo.gaugeOptions[i].initialValue, characterInfo);
                            characterInfo.gaugeOptions[i].maxValue = UFEEditorGUILayout.Fix64Field("Max Value:", characterInfo.gaugeOptions[i].maxValue, characterInfo);
                            characterInfo.gaugeOptions[i].resetEveryRound = UFEEditorGUILayout.Toggle("Reset every round", characterInfo.gaugeOptions[i].resetEveryRound, characterInfo);

                            EditorGUI.BeginDisabledGroup(!characterInfo.gaugeOptions[i].resetEveryRound);
                            EditorGUI.indentLevel += 1;
                            characterInfo.gaugeOptions[i].resetOnlyIfActiveGOT = UFEEditorGUILayout.Toggle("Only if active GOT", characterInfo.gaugeOptions[i].resetOnlyIfActiveGOT, characterInfo);
                            EditorGUI.indentLevel -= 1;
                            EditorGUI.EndDisabledGroup();

                            characterInfo.gaugeOptions[i] = UFEEditorUtilities.MeterSettings(characterInfo.gaugeOptions[i], "Gauge", characterInfo) as GaugeInfo;
                            characterInfo.gaugeOptions[i].visible = UFEEditorGUILayout.Toggle("Visible", characterInfo.gaugeOptions[i].visible, characterInfo);

                            EditorGUILayout.Space();
                            EditorGUILayout.EndVertical();
                        }

                        if (UFEGUILayout.StyledButton("New Gauge", characterInfo))
                            characterInfo.gaugeOptions = UFEGUILayout.AddElement<GaugeInfo>(characterInfo.gaugeOptions, new GaugeInfo());

                        EditorGUI.indentLevel -= 1;
                        EditorGUIUtility.labelWidth = 150;
                        EditorGUILayout.Space();

                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}
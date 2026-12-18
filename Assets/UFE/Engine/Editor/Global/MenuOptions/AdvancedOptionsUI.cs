using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class AdvancedOptionsUI
    {
        public static void Edit(
            ref bool showAdvancedOptions,
            GlobalInfo globalInfo
        )
        {
            // Advanced Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showAdvancedOptions = UFEEditorGUILayout.Foldout(showAdvancedOptions, "Advanced Options", null);
                    UFEGUILayout.PaneOptions("global:advanced");
                }
                EditorGUILayout.EndHorizontal();

                if (showAdvancedOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 220;

                        EditorGUILayout.Space();
                        globalInfo.fps = UFEEditorGUILayout.IntField("Frames Per Second:", globalInfo.fps, globalInfo);
                        globalInfo.executionBufferType = (ExecutionBufferType)UFEEditorGUILayout.EnumPopup("Execution Buffer Type:", globalInfo.executionBufferType, globalInfo);
                        EditorGUI.BeginDisabledGroup(globalInfo.executionBufferType == ExecutionBufferType.NoBuffer);
                        {
                            globalInfo.executionBufferTime = UFEEditorGUILayout.IntField("Execution Buffer (frames):", Mathf.Clamp(globalInfo.executionBufferTime, 1, int.MaxValue), globalInfo);
                        }
                        EditorGUI.EndDisabledGroup();
                        globalInfo.plinkingDelay = UFEEditorGUILayout.IntField("Plinking Delay (frames):", Mathf.Clamp(globalInfo.plinkingDelay, 1, int.MaxValue), globalInfo);
                        globalInfo._gameSpeed = UFEEditorGUILayout.Slider("Game Speed:", (float)globalInfo._gameSpeed, .01f, 2, globalInfo);
                        globalInfo._gravity = UFEEditorGUILayout.Fix64Field("Global Gravity:", (float)globalInfo._gravity, globalInfo);
                        globalInfo.detect3D_Hits = UFEEditorGUILayout.Toggle("3D Hit Detection", globalInfo.detect3D_Hits, globalInfo);
                        globalInfo.lockZAxis = UFEEditorGUILayout.Toggle("Lock Z Axis", globalInfo.lockZAxis, globalInfo);
                        globalInfo.runInBackground = UFEEditorGUILayout.Toggle("Run in Background", globalInfo.runInBackground, globalInfo);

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
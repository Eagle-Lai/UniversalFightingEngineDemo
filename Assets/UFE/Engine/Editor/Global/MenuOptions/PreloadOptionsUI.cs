using UnityEditor;

namespace UFE3D
{
    public static class PreloadOptionsUI
    {
        public static void Edit(
            ref bool showPreloadOptions,
            GlobalInfo globalInfo
        )
        {
            // Preload Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showPreloadOptions = UFEEditorGUILayout.Foldout(showPreloadOptions, "Preload Options", null);
                    UFEGUILayout.PaneOptions("global:preload");
                }
                EditorGUILayout.EndHorizontal();

                if (showPreloadOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 200;
                        globalInfo._preloadingTime = UFEEditorGUILayout.Fix64Field("Preloading Time:", (float)globalInfo._preloadingTime, globalInfo);
                        globalInfo.preloadHitEffects = UFEEditorGUILayout.Toggle("Hit Effects", globalInfo.preloadHitEffects, globalInfo);
                        globalInfo.preloadStage = UFEEditorGUILayout.Toggle("Stage", globalInfo.preloadStage, globalInfo);
                        globalInfo.warmAllShaders = UFEEditorGUILayout.Toggle("Warm All Shaders", globalInfo.warmAllShaders, globalInfo);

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
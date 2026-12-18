using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class BounceOptionsUI
    {
        public static void Edit(
            ref bool showBounceOptions,
            GlobalInfo globalInfo
        )
        {
            // Bounce Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showBounceOptions = UFEEditorGUILayout.Foldout(showBounceOptions, "Bounce Options", null);
                    UFEGUILayout.PaneOptions("global:bounce");
                }
                EditorGUILayout.EndHorizontal();

                if (showBounceOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        EditorGUIUtility.labelWidth = 210;

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                globalInfo.groundBounceOptions.editorToggle = UFEEditorGUILayout.Foldout(globalInfo.groundBounceOptions.editorToggle, "Ground Bounce", globalInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(globalInfo, globalInfo.groundBounceOptions,
                                        delegate (BounceOptions newElement)
                                        {
                                            globalInfo.groundBounceOptions = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (globalInfo.groundBounceOptions.editorToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                EditorGUILayout.Space();
                                EditorGUI.indentLevel += 1;

                                globalInfo.groundBounceOptions.bounceForce = (Sizes)UFEEditorGUILayout.EnumPopup("Bounce Back Force:", globalInfo.groundBounceOptions.bounceForce, globalInfo);
                                EditorGUI.BeginDisabledGroup(globalInfo.groundBounceOptions.bounceForce == Sizes.None);
                                {
                                    globalInfo.groundBounceOptions.bouncePrefab = (GameObject)UFEEditorGUILayout.ObjectField("Bounce Effect:", globalInfo.groundBounceOptions.bouncePrefab, typeof(GameObject), globalInfo);
                                    globalInfo.groundBounceOptions.sticky = UFEEditorGUILayout.Toggle("Stick to Character", globalInfo.groundBounceOptions.sticky, globalInfo);
                                    globalInfo.groundBounceOptions.bounceKillTime = (float)UFEEditorGUILayout.Fix64Field("Effect Duration:", globalInfo.groundBounceOptions.bounceKillTime, globalInfo);
                                    globalInfo.groundBounceOptions.bounceSound = (AudioClip)UFEEditorGUILayout.ObjectField("Bounce Sound:", globalInfo.groundBounceOptions.bounceSound, typeof(AudioClip), globalInfo);
                                    globalInfo.groundBounceOptions._minimumBounceForce = UFEEditorGUILayout.Fix64Field("Minimum Bounce Force:", (float)globalInfo.groundBounceOptions._minimumBounceForce, globalInfo);
                                    globalInfo.groundBounceOptions._maximumBounces = UFEEditorGUILayout.IntField("Maximum Bounces:", globalInfo.groundBounceOptions._maximumBounces, globalInfo);
                                    globalInfo.groundBounceOptions.shakeCamOnBounce = UFEEditorGUILayout.Toggle("Shake Camera On Bounce", globalInfo.groundBounceOptions.shakeCamOnBounce, globalInfo);
                                    if (globalInfo.groundBounceOptions.shakeCamOnBounce)
                                    {
                                        globalInfo.groundBounceOptions._shakeDensity = UFEEditorGUILayout.Fix64Field("Shake Density:", (float)globalInfo.groundBounceOptions._shakeDensity, globalInfo);
                                    }
                                }
                                EditorGUI.EndDisabledGroup();

                                EditorGUI.indentLevel -= 1;
                                EditorGUILayout.Space();
                                EditorGUILayout.EndVertical();
                            }
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                globalInfo.wallBounceOptions.editorToggle = UFEEditorGUILayout.Foldout(globalInfo.wallBounceOptions.editorToggle, "Wall Bounce", globalInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(globalInfo, globalInfo.wallBounceOptions,
                                        delegate (BounceOptions newElement)
                                        {
                                            globalInfo.wallBounceOptions = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (globalInfo.wallBounceOptions.editorToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                EditorGUILayout.Space();
                                EditorGUI.indentLevel += 1;

                                globalInfo.wallBounceOptions.bounceForce = (Sizes)UFEEditorGUILayout.EnumPopup("Bounce Back Force:", globalInfo.wallBounceOptions.bounceForce, globalInfo);
                                EditorGUI.BeginDisabledGroup(globalInfo.wallBounceOptions.bounceForce == Sizes.None);
                                {
                                    globalInfo.wallBounceOptions.bouncePrefab = (GameObject)UFEEditorGUILayout.ObjectField("Bounce Effect:", globalInfo.wallBounceOptions.bouncePrefab, typeof(GameObject), globalInfo);
                                    globalInfo.wallBounceOptions.sticky = UFEEditorGUILayout.Toggle("Stick to Character", globalInfo.wallBounceOptions.sticky, globalInfo);
                                    globalInfo.wallBounceOptions.bounceKillTime = (float)UFEEditorGUILayout.Fix64Field("Effect Duration:", globalInfo.wallBounceOptions.bounceKillTime, globalInfo);
                                    globalInfo.wallBounceOptions.bounceSound = (AudioClip)UFEEditorGUILayout.ObjectField("Bounce Sound:", globalInfo.wallBounceOptions.bounceSound, typeof(AudioClip), globalInfo);
                                    globalInfo.wallBounceOptions._minimumBounceForce = UFEEditorGUILayout.Fix64Field("Minimum Bounce Force:", (float)globalInfo.wallBounceOptions._minimumBounceForce, globalInfo);
                                    globalInfo.wallBounceOptions._maximumBounces = UFEEditorGUILayout.IntField("Maximum Bounces:", globalInfo.wallBounceOptions._maximumBounces, globalInfo);
                                    globalInfo.wallBounceOptions.shakeCamOnBounce = UFEEditorGUILayout.Toggle("Shake Camera On Bounce", globalInfo.wallBounceOptions.shakeCamOnBounce, globalInfo);
                                    if (globalInfo.wallBounceOptions.shakeCamOnBounce)
                                    {
                                        globalInfo.wallBounceOptions._shakeDensity = UFEEditorGUILayout.Fix64Field("Shake Density:", (float)globalInfo.wallBounceOptions._shakeDensity, globalInfo);
                                    }
                                }
                                EditorGUI.EndDisabledGroup();

                                EditorGUI.indentLevel -= 1;
                                EditorGUILayout.Space();
                                EditorGUILayout.EndVertical();
                            }
                        }
                        EditorGUILayout.EndVertical();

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
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class StagesOptionsUI
    {
        public static void Edit(
            ref bool showStageOptions,
            GlobalInfo globalInfo
        )
        {
            // Stages
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showStageOptions = UFEEditorGUILayout.Foldout(showStageOptions, "Stages (" + globalInfo.stages.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.stages,
                            delegate (StageOptions[] newElement)
                            {
                                globalInfo.stages = newElement;
                            },
                            "global:stages"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showStageOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;

                        for (int i = 0; i < globalInfo.stages.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    globalInfo.stages[i].stageName = UFEEditorGUILayout.TextField("Name:", globalInfo.stages[i].stageName, globalInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<StageOptions>(
                                            globalInfo,
                                            globalInfo.stages,
                                            globalInfo.stages[i],
                                            delegate (StageOptions[] newElement)
                                            {
                                                globalInfo.stages = newElement;
                                                globalInfo.ValidateStoryModeInformation();
                                            }
                                        );
                                    }
                                }
                                EditorGUILayout.EndHorizontal();

                                // Stage File Loading Method
                                PrefabStorageType stageLoadingMethod = (PrefabStorageType)UFEEditorGUILayout.EnumPopup("Loading Method:", globalInfo.stages[i].stageLoadingMethod, globalInfo);
                                if (stageLoadingMethod != globalInfo.stages[i].stageLoadingMethod)
                                {
                                    globalInfo.stages[i].stageLoadingMethod = stageLoadingMethod;
                                    globalInfo.stages[i].prefab = null;
                                }

                                if (stageLoadingMethod == PrefabStorageType.ResourcesFolder)
                                {
                                    globalInfo.stages[i].stagePath = UFEEditorGUILayout.TextField("Stage Path:", globalInfo.stages[i].stagePath, globalInfo);
                                }
                                else if (stageLoadingMethod == PrefabStorageType.SceneFile)
                                {
                                    globalInfo.stages[i].stagePath = UFEEditorGUILayout.TextField("Scene Path:", globalInfo.stages[i].stagePath, globalInfo);
                                }
                                else if (stageLoadingMethod == PrefabStorageType.PrefabReference)
                                {
                                    globalInfo.stages[i].prefab = (GameObject)UFEEditorGUILayout.ObjectField("Stage Prefab:", globalInfo.stages[i].prefab, typeof(UnityEngine.GameObject), globalInfo);
                                }

                                globalInfo.stages[i].music = (AudioClip)UFEEditorGUILayout.ObjectField("Music File:", globalInfo.stages[i].music, typeof(UnityEngine.AudioClip), globalInfo);

                                if (globalInfo.gameplayType != GameplayType._2DFighter)
                                {
                                    globalInfo.stages[i].rightBoundary = UFEEditorGUILayout.Fix64Field("Radius:", (float)globalInfo.stages[i].rightBoundary, globalInfo);
                                }
                                else
                                {
                                    globalInfo.stages[i].leftBoundary = UFEEditorGUILayout.Fix64Field("Left Boundary:", (float)globalInfo.stages[i].leftBoundary, globalInfo);
                                    globalInfo.stages[i].rightBoundary = UFEEditorGUILayout.Fix64Field("Right Boundary:", (float)globalInfo.stages[i].rightBoundary, globalInfo);
                                }
                                globalInfo.stages[i].groundFriction = UFEEditorGUILayout.Fix64Field("Ground Friction:", (float)globalInfo.stages[i].groundFriction, globalInfo);
                                globalInfo.stages[i].position = UFEEditorGUILayout.FPVectorField("Position:", globalInfo.stages[i].position, globalInfo);
                                if (stageLoadingMethod == PrefabStorageType.PrefabReference || stageLoadingMethod == PrefabStorageType.ResourcesFolder)
                                {
                                    globalInfo.stages[i].rotation = UFEEditorGUILayout.FPVectorField("Rotation:", globalInfo.stages[i].rotation, globalInfo);
                                    globalInfo.stages[i].scale = UFEEditorGUILayout.FPVectorField("Scale:", globalInfo.stages[i].scale, globalInfo);
                                }
                                EditorGUILayout.LabelField("Screenshot:");
                                globalInfo.stages[i].screenshot = (Texture2D)UFEEditorGUILayout.ObjectField(globalInfo.stages[i].screenshot, typeof(Texture2D), globalInfo);

                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                            EditorGUILayout.Space();
                        }
                        EditorGUI.indentLevel -= 1;

                        if (UFEGUILayout.StyledButton("New Stage", globalInfo))
                        {
                            globalInfo.stages = UFEGUILayout.AddElement<StageOptions>(globalInfo.stages, new StageOptions());
                            globalInfo.ValidateStoryModeInformation();
                        }

                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}
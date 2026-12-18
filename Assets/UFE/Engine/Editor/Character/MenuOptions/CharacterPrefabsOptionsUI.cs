using System;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class CharacterPrefabsOptionsUI
    {
        public static void Edit(
            ref bool showPrefabsOption,
            ref bool altCostumesToggle,
            ref bool characterWarning,
            ref string errorMsg,
            CharacterInfo characterInfo,
            Action<GameObject, bool> ValidatePrefab
        )
        {
            // Character Prefabs
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showPrefabsOption = UFEEditorGUILayout.Foldout(showPrefabsOption, "Character Prefabs", null);
                    UFEGUILayout.PaneOptions("character:prefabs");
                }
                EditorGUILayout.EndHorizontal();


                if (showPrefabsOption)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;


                        PrefabStorageType newPrefabPrefabStorage = (PrefabStorageType)UFEEditorGUILayout.EnumPopup("Loading Method:", characterInfo.characterPrefabStorage, characterInfo);
                        if (newPrefabPrefabStorage == PrefabStorageType.SceneFile) newPrefabPrefabStorage = PrefabStorageType.ResourcesFolder;
                        if (characterInfo.characterPrefabStorage != newPrefabPrefabStorage)
                        {
                            characterInfo.characterPrefabStorage = newPrefabPrefabStorage;
                            characterInfo.characterPrefab = null;
                        }

                        if (characterInfo.characterPrefabStorage == PrefabStorageType.PrefabReference)
                        {
                            characterInfo.characterPrefab = (GameObject)UFEEditorGUILayout.ObjectField("Default Prefab:", characterInfo.characterPrefab, typeof(GameObject), characterInfo);
                        }
                        else
                        {
                            characterInfo.prefabResourcePath = UFEEditorGUILayout.TextField("Default Prefab Path:", characterInfo.prefabResourcePath, characterInfo);
                        }

                        ValidatePrefab(characterInfo.characterPrefab, false);
                        if (characterWarning)
                        {
                            GUILayout.BeginHorizontal("GroupBox");
                            GUILayout.Label(errorMsg, "CN EntryWarn");
                            GUILayout.EndHorizontal();
                        }

                        altCostumesToggle = UFEEditorGUILayout.Foldout(altCostumesToggle, "Alternative Costumes (" + characterInfo.alternativeCostumes.Length + ")", characterInfo);
                        if (altCostumesToggle)
                        {
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUI.indentLevel += 1;

                                for (int i = 0; i < characterInfo.alternativeCostumes.Length; i++)
                                {
                                    EditorGUILayout.Space();
                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                                    {
                                        EditorGUILayout.Space();
                                        EditorGUILayout.BeginHorizontal();
                                        {
                                            characterInfo.alternativeCostumes[i].name = UFEEditorGUILayout.TextField("Name:", characterInfo.alternativeCostumes[i].name, characterInfo);
                                            if (GUILayout.Button("", "PaneOptions"))
                                            {
                                                UFEGUILayout.PaneOptions<AltCostume>(characterInfo, characterInfo.alternativeCostumes, characterInfo.alternativeCostumes[i], delegate (AltCostume[] newElement) { characterInfo.alternativeCostumes = newElement; });
                                            }
                                        }
                                        EditorGUILayout.EndHorizontal();

                                        PrefabStorageType newAltPrefabStorage = (PrefabStorageType)UFEEditorGUILayout.EnumPopup("Loading Method:", characterInfo.alternativeCostumes[i].characterPrefabStorage, characterInfo);
                                        if (characterInfo.alternativeCostumes[i].characterPrefabStorage != newAltPrefabStorage)
                                        {
                                            characterInfo.alternativeCostumes[i].characterPrefabStorage = newAltPrefabStorage;
                                            characterInfo.alternativeCostumes[i].prefab = null;
                                        }

                                        if (characterInfo.alternativeCostumes[i].characterPrefabStorage == PrefabStorageType.PrefabReference)
                                        {
                                            characterInfo.alternativeCostumes[i].prefab = (GameObject)UFEEditorGUILayout.ObjectField("Alternative Prefab:", characterInfo.alternativeCostumes[i].prefab, typeof(UnityEngine.GameObject), characterInfo);
                                        }
                                        else
                                        {
                                            characterInfo.alternativeCostumes[i].prefabResourcePath = UFEEditorGUILayout.TextField("Prefab Path:", characterInfo.alternativeCostumes[i].prefabResourcePath, characterInfo);
                                        }
                                        ValidatePrefab(characterInfo.alternativeCostumes[i].prefab, true);

                                        characterInfo.alternativeCostumes[i].enableColorMask = UFEEditorGUILayout.Toggle("Enable Color Mask", characterInfo.alternativeCostumes[i].enableColorMask, characterInfo);
                                        if (characterInfo.alternativeCostumes[i].enableColorMask) characterInfo.alternativeCostumes[i].colorMask = UFEEditorGUILayout.ColorField("Color Mask:", characterInfo.alternativeCostumes[i].colorMask, characterInfo);

                                        if (characterWarning)
                                        {
                                            GUILayout.BeginHorizontal("GroupBox");
                                            GUILayout.Label(errorMsg, "CN EntryWarn");
                                            GUILayout.EndHorizontal();
                                        }

                                        EditorGUILayout.Space();
                                    }
                                    EditorGUILayout.EndVertical();
                                }

                                if (UFEGUILayout.StyledButton("New Prefab", characterInfo))
                                    characterInfo.alternativeCostumes = UFEGUILayout.AddElement<AltCostume>(characterInfo.alternativeCostumes, new AltCostume());

                                EditorGUILayout.Space();
                                EditorGUI.indentLevel -= 1;

                            }
                            EditorGUILayout.EndVertical();
                        }

                        EditorGUILayout.Space();
                        EditorGUI.indentLevel -= 1;
                    }
                    EditorGUILayout.EndVertical();

                }

            }
            EditorGUILayout.EndVertical();
        }
    }
}
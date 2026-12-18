using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class MoveSetsOptionsUI
    {
        public static void Edit(
            ref bool showMoveSetOption,
            CharacterInfo characterInfo
        )
        {
            // Move Sets
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showMoveSetOption = UFEEditorGUILayout.Foldout(showMoveSetOption, "Move Sets (" + characterInfo.moveSetReferences.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(characterInfo, characterInfo.moveSetReferences,
                            delegate (MoveSetEntry[] newElement)
                            {
                                characterInfo.moveSetReferences = newElement;
                            },
                            "character:movesets"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showMoveSetOption)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;

                        for (int i = 0; i < characterInfo.moveSetReferences.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            EditorGUILayout.Space();
                            {
                                EditorGUILayout.BeginHorizontal();
                                {
                                    characterInfo.moveSetReferences[i].storageType = (MoveSetStorageType)UFEEditorGUILayout.EnumPopup("Loading Method:", characterInfo.moveSetReferences[i].storageType, characterInfo);

                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<MoveSetEntry>(characterInfo, characterInfo.moveSetReferences, characterInfo.moveSetReferences[i], delegate (MoveSetEntry[] newElement) { characterInfo.moveSetReferences = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();

                                EditorGUILayout.Space();

                                if (characterInfo.moveSetReferences[i].storageType == MoveSetStorageType.ResourcesFolder)
                                {
                                    characterInfo.moveSetReferences[i].resourcePath = UFEEditorGUILayout.TextField("XLSX path key:", characterInfo.moveSetReferences[i].resourcePath, characterInfo);
                                    characterInfo.moveSetReferences[i].reference = null;
                                }
                                else
                                {
                                    characterInfo.moveSetReferences[i].reference = (MoveSetInfo)UFEEditorGUILayout.ObjectField("Reference:", characterInfo.moveSetReferences[i].reference, typeof(MoveSetInfo), characterInfo);
                                }

                                EditorGUILayout.Space();

                                if (GUILayout.Button("Open Move Set Editor"))
                                {
                                    if (characterInfo.moveSetReferences[i].storageType == MoveSetStorageType.FileReference)
                                        MoveSetEditorWindow.sentMoveSetInfo = characterInfo.moveSetReferences[i].reference;
                                    else
                                        MoveSetEditorWindow.sentMoveSetInfo = ExcelConfig.Store.MoveSet(characterInfo.moveSetReferences[i].resourcePath);

                                    if (MoveSetEditorWindow.sentMoveSetInfo != null)
                                        MoveSetEditorWindow.Initialize(false);
                                    else
                                        Debug.LogError("Move Set Not Found.\nIf you are using the Resources option, make sure to use the correct folder path: https://docs.unity3d.com/ScriptReference/Resources.Load.html");
                                }

                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }

                        EditorGUILayout.Space();
                        EditorGUILayout.Space();
                        EditorGUILayout.BeginHorizontal();
                        if (UFEGUILayout.StyledButton("New Move Set Entry", characterInfo))
                        {
                            characterInfo.moveSetReferences = UFEGUILayout.AddElement<MoveSetEntry>(characterInfo.moveSetReferences, new MoveSetEntry());
                        }

                        if (UFEGUILayout.StyledButton("New Move Set File"))
                        {
                            ExcelConfig.Create<MoveSetInfo>();
                        }

                        EditorGUILayout.EndHorizontal();

                        EditorGUILayout.Space();


                        EditorGUILayout.Space();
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

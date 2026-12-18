using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class AIInstructionsOptionsUI
    {
        public static void Edit(
            ref bool showAiInstructionsOption,
            CharacterInfo characterInfo
        )
        {
            EditorGUI.BeginDisabledGroup(!UFE.IsAiAddonInstalled);
            {
                // AI Instructions Options
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
                {
                    EditorGUILayout.BeginHorizontal();
                    {
                        showAiInstructionsOption = UFEEditorGUILayout.Foldout(showAiInstructionsOption, "AI Instructions (" + characterInfo.aiInstructionsSet.Length + ")", null);

                        if (GUILayout.Button("", "PaneOptions"))
                        {
                            UFEGUILayout.PaneOptions(characterInfo, characterInfo.aiInstructionsSet,
                                delegate (AIInstructionsSet[] newElement)
                                {
                                    characterInfo.aiInstructionsSet = newElement;
                                },
                                "character:aiinstructions"
                            );
                        }
                    }
                    EditorGUILayout.EndHorizontal();

                    if (showAiInstructionsOption)
                    {
                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                        {
                            EditorGUILayout.Space();
                            EditorGUI.indentLevel += 1;

                            for (int i = 0; i < characterInfo.aiInstructionsSet.Length; i++)
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                                {
                                    EditorGUILayout.Space();
                                    EditorGUILayout.BeginHorizontal();
                                    {
                                        characterInfo.aiInstructionsSet[i].behavior = (AIBehavior)UFEEditorGUILayout.EnumPopup("Behavior:", characterInfo.aiInstructionsSet[i].behavior, characterInfo);
                                        if (GUILayout.Button("", "PaneOptions"))
                                        {
                                            UFEGUILayout.PaneOptions<AIInstructionsSet>(characterInfo, characterInfo.aiInstructionsSet, characterInfo.aiInstructionsSet[i], delegate (AIInstructionsSet[] newElement) { characterInfo.aiInstructionsSet = newElement; });
                                        }
                                    }
                                    EditorGUILayout.EndHorizontal();
#if !UFE_LITE
                                    characterInfo.aiInstructionsSet[i].aiInfo = (AIInfo)UFEEditorGUILayout.ObjectField("Instructions File:", characterInfo.aiInstructionsSet[i].aiInfo, typeof(AIInfo), characterInfo);
#endif
                                    EditorGUILayout.Space();
                                }
                                EditorGUILayout.EndVertical();
                            }

                            EditorGUI.indentLevel -= 1;

                            if (UFEGUILayout.StyledButton("New Instruction", characterInfo))
                                characterInfo.aiInstructionsSet = UFEGUILayout.AddElement<AIInstructionsSet>(characterInfo.aiInstructionsSet, new AIInstructionsSet());

                        }
                        EditorGUILayout.EndVertical();
                    }
                }
                EditorGUILayout.EndVertical();
            }
            EditorGUI.EndDisabledGroup();
        }
    }
}
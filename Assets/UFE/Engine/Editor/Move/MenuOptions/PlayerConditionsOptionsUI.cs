using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class PlayerConditionsOptionsUI
    {
        public static void Edit(
            ref bool playerConditions,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Player Conditions
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                int totalConditions =
                    moveInfo.selfConditions.basicMoveLimitation.Length +
                    moveInfo.selfConditions.possibleMoveStates.Length +
                    moveInfo.selfConditions.meterRequirements.Length +
                    moveInfo.opponentConditions.basicMoveLimitation.Length +
                    moveInfo.opponentConditions.possibleMoveStates.Length +
                    moveInfo.opponentConditions.meterRequirements.Length;
                int totalSelfConditions = moveInfo.selfConditions.basicMoveLimitation.Length + moveInfo.selfConditions.possibleMoveStates.Length + moveInfo.selfConditions.meterRequirements.Length;
                int totalOpponentConditions = moveInfo.opponentConditions.basicMoveLimitation.Length + moveInfo.opponentConditions.possibleMoveStates.Length + moveInfo.opponentConditions.meterRequirements.Length;

                EditorGUILayout.BeginHorizontal();
                {
                    playerConditions = UFEEditorGUILayout.Foldout(playerConditions, "Player Conditions (" + totalConditions + ")", null);
                    UFEGUILayout.PaneOptions("move:playerconditions");
                }
                EditorGUILayout.EndHorizontal();

                if (playerConditions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                moveInfo.selfConditions.editorToggle = UFEEditorGUILayout.Foldout(moveInfo.selfConditions.editorToggle, "Self (" + totalSelfConditions + ")", moveInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(moveInfo, moveInfo.selfConditions,
                                        delegate (PlayerConditions newElement)
                                        {
                                            moveInfo.selfConditions = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (moveInfo.selfConditions.editorToggle)
                            {
                                EditorGUI.indentLevel += 1;
                                EditorGUIUtility.labelWidth = 200;
                                EditorGUILayout.Space();
                                UFEEditorUtilities.PlayerConditionsGroup(moveInfo.selfConditions, moveInfo, position);
                                EditorGUILayout.Space();
                                EditorGUIUtility.labelWidth = 150;
                                EditorGUI.indentLevel -= 1;
                            }
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                moveInfo.opponentConditions.editorToggle = UFEEditorGUILayout.Foldout(moveInfo.opponentConditions.editorToggle, "Opponent (" + totalOpponentConditions + ")", moveInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(moveInfo, moveInfo.opponentConditions,
                                        delegate (PlayerConditions newElement)
                                        {
                                            moveInfo.opponentConditions = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (moveInfo.opponentConditions.editorToggle)
                            {
                                EditorGUI.indentLevel += 1;
                                EditorGUIUtility.labelWidth = 200;
                                EditorGUILayout.Space();
                                UFEEditorUtilities.PlayerConditionsGroup(moveInfo.opponentConditions, moveInfo, position);
                                EditorGUILayout.Space();
                                EditorGUIUtility.labelWidth = 150;
                                EditorGUI.indentLevel -= 1;
                            }
                        }
                        EditorGUILayout.EndVertical();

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
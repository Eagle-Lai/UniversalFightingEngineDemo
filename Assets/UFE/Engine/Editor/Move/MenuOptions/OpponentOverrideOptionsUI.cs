using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class OpponentOverrideOptionsUI
    {
        public static void Edit(
            ref bool opOverrideOptions,
            ref bool characterWarning,
            ref string errorMsg,
            ref bool smoothPreview,
            ref int totalFramesGlobal,
            ref float animFrame,
            int maxCastingFrame,
            bool cameraOptions,
            Rect position,
            MoveInfo moveInfo,
            ref GameObject opCharacterPrefab,
            ref GameObject characterPrefab,
            Action<GameObject, AnimationClip, int, bool, bool, bool, bool> AnimationSampler,
            Action<bool, bool, bool, bool> Clear
        )
        {
            // Opponent Override Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    opOverrideOptions = UFEEditorGUILayout.Foldout(opOverrideOptions, "Opponent Override (" + moveInfo.opponentOverride.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.opponentOverride,
                            delegate (OpponentOverride[] newElement)
                            {
                                moveInfo.opponentOverride = newElement;
                            },
                            "move:opponentoverride"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (opOverrideOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (OpponentOverride opponentOverride in moveInfo.opponentOverride)
                            castingValues.Add(opponentOverride.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.opponentOverride.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                UFEGUILayout.SubGroupTitle("Casting Options");
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.opponentOverride[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.opponentOverride[i].castingFrame, 0, maxCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<OpponentOverride>(moveInfo, moveInfo.opponentOverride, moveInfo.opponentOverride[i], delegate (OpponentOverride[] newElement) { moveInfo.opponentOverride = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();

                                EditorGUIUtility.labelWidth = 180;

                                EditorGUILayout.Space();
                                moveInfo.opponentOverride[i].moveToPosition = UFEEditorGUILayout.Toggle("Move To Relative Position", moveInfo.opponentOverride[i].moveToPosition, moveInfo);
                                if (moveInfo.opponentOverride[i].moveToPosition)
                                {
                                    moveInfo.opponentOverride[i]._position = UFEEditorGUILayout.FPVectorField("Relative Position", moveInfo.opponentOverride[i]._position, moveInfo);
                                }
                                moveInfo.opponentOverride[i].overrideHitAnimations = UFEEditorGUILayout.Toggle("Override Hit Animations", moveInfo.opponentOverride[i].overrideHitAnimations, moveInfo);
                                moveInfo.opponentOverride[i].resetAppliedForces = UFEEditorGUILayout.Toggle("Reset All Applied Forces", moveInfo.opponentOverride[i].resetAppliedForces, moveInfo);
                                moveInfo.opponentOverride[i].forceGrounded = UFEEditorGUILayout.Toggle("Force Grounded", moveInfo.opponentOverride[i].forceGrounded, moveInfo);
                                moveInfo.opponentOverride[i].stun = UFEEditorGUILayout.Toggle("Stun", moveInfo.opponentOverride[i].stun, moveInfo);
                                if (moveInfo.opponentOverride[i].stun)
                                {
                                    moveInfo.opponentOverride[i]._stunTime = UFEEditorGUILayout.Fix64Field("Stun time (frames)", (float)moveInfo.opponentOverride[i]._stunTime, moveInfo);
                                    moveInfo.opponentOverride[i].standUpOptions = (StandUpOptions)UFEEditorGUILayout.EnumPopup("Stand Up Animation: ", moveInfo.opponentOverride[i].standUpOptions, moveInfo);
                                }

                                EditorGUILayout.Space();
                                UFEGUILayout.SubGroupTitle("Move Override");
                                EditorGUILayout.Space();

                                moveInfo.opponentOverride[i].move = (MoveInfo)UFEEditorGUILayout.ObjectField("Default Move:", moveInfo.opponentOverride[i].move, typeof(MoveInfo), moveInfo);

                                moveInfo.opponentOverride[i].movesToggle = UFEEditorGUILayout.Foldout(moveInfo.opponentOverride[i].movesToggle, "Character Specific Move (" + moveInfo.opponentOverride[i].characterSpecificMoves.Length + ")", moveInfo);
                                if (moveInfo.opponentOverride[i].movesToggle)
                                {
                                    EditorGUI.indentLevel += 1;
                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                    {
                                        EditorGUIUtility.labelWidth = 180;
                                        for (int k = 0; k < moveInfo.opponentOverride[i].characterSpecificMoves.Length; k++)
                                        {
                                            EditorGUILayout.Space();
                                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                            {
                                                EditorGUILayout.Space();
                                                EditorGUILayout.BeginHorizontal();
                                                {
                                                    moveInfo.opponentOverride[i].characterSpecificMoves[k].characterName = UFEEditorGUILayout.TextField("Character Name:", moveInfo.opponentOverride[i].characterSpecificMoves[k].characterName, moveInfo);
                                                    if (GUILayout.Button("", "PaneOptions"))
                                                    {
                                                        UFEGUILayout.PaneOptions<CharacterSpecificMoves>(moveInfo, moveInfo.opponentOverride[i].characterSpecificMoves, moveInfo.opponentOverride[i].characterSpecificMoves[k], delegate (CharacterSpecificMoves[] newElement) { moveInfo.opponentOverride[i].characterSpecificMoves = newElement; });
                                                    }
                                                }
                                                EditorGUILayout.EndHorizontal();
                                                moveInfo.opponentOverride[i].characterSpecificMoves[k].move = (MoveInfo)UFEEditorGUILayout.ObjectField("Move:", moveInfo.opponentOverride[i].characterSpecificMoves[k].move, typeof(MoveInfo), moveInfo);
                                                EditorGUILayout.Space();
                                            }
                                            EditorGUILayout.EndVertical();
                                        }
                                        EditorGUILayout.Space();

                                        if (UFEGUILayout.StyledButton("New Character Specific Move", moveInfo))
                                            moveInfo.opponentOverride[i].characterSpecificMoves = UFEGUILayout.AddElement<CharacterSpecificMoves>(moveInfo.opponentOverride[i].characterSpecificMoves, new CharacterSpecificMoves());

                                        EditorGUILayout.Space();

                                    }
                                    EditorGUILayout.EndVertical();

                                    EditorGUI.indentLevel -= 1;
                                    EditorGUILayout.Space();
                                }

                                EditorGUILayout.Space();
                                UFEGUILayout.SubGroupTitle("Orientation");
                                EditorGUILayout.Space();

                                EditorGUIUtility.labelWidth = 200;
                                if (moveInfo.opponentOverride[i].move != null)
                                {
                                    moveInfo.opponentOverride[i].move.forceMirrorLeft = UFEEditorGUILayout.Toggle("Mirror Animation (Left)", moveInfo.opponentOverride[i].move.forceMirrorLeft, moveInfo);
                                    moveInfo.opponentOverride[i].move.invertRotationLeft = UFEEditorGUILayout.Toggle("Rotate Character (Left)", moveInfo.opponentOverride[i].move.invertRotationLeft, moveInfo);

                                    EditorGUILayout.Space();
                                    moveInfo.opponentOverride[i].move.forceMirrorRight = UFEEditorGUILayout.Toggle("Mirror Animation (Right)", moveInfo.opponentOverride[i].move.forceMirrorRight, moveInfo);
                                    moveInfo.opponentOverride[i].move.invertRotationRight = UFEEditorGUILayout.Toggle("Rotate Character (Right)", moveInfo.opponentOverride[i].move.invertRotationRight, moveInfo);
                                    EditorGUILayout.Space();
                                }
                                else
                                {
                                    EditorGUI.BeginDisabledGroup(true);
                                    {
                                        UFEEditorGUILayout.Toggle("Mirror Animation (Left)", false, null);
                                        UFEEditorGUILayout.Toggle("Rotate Character (Left)", false, null);

                                        EditorGUILayout.Space();
                                        UFEEditorGUILayout.Toggle("Mirror Animation (Right)", false, null);
                                        UFEEditorGUILayout.Toggle("Rotate Character (Right)", false, null);
                                        EditorGUILayout.Space();
                                    }
                                    EditorGUI.EndDisabledGroup();
                                }

                                UFEGUILayout.SubGroupTitle("Preview");
                                EditorGUI.BeginDisabledGroup(moveInfo.opponentOverride[i].move == null);
                                if (opCharacterPrefab == null)
                                {
                                    if (UFEGUILayout.StyledButton("Animation Preview"))
                                    {
                                        EditorWindow.FocusWindowIfItsOpen<SceneView>();

                                        opCharacterPrefab = null;
                                        if (moveInfo.opponentOverride[i].move.characterPrefabStorage == PrefabStorageType.ResourcesFolder)
                                        {
                                            opCharacterPrefab = Resources.Load<GameObject>(moveInfo.opponentOverride[i].move.prefabResourcePath);
                                        }
                                        else
                                        {
                                            opCharacterPrefab = moveInfo.opponentOverride[i].move.characterPrefab;
                                        }

                                        if (opCharacterPrefab == null)
                                        {
                                            characterWarning = true;
                                            errorMsg = "'Character Prefab' Preview for this move not found.";
                                        }
                                        else if (EditorApplication.isPlayingOrWillChangePlaymode)
                                        {
                                            characterWarning = true;
                                            errorMsg = "You can't preview animations while in play mode.";
                                            //}else if (moveInfo.animData.clip.isAnimatorMotion){
                                            //	characterWarning = true;
                                            //	errorMsg = "This animation must be marked as\n'Legacy' in order to be previewed.";
                                        }
                                        else
                                        {
                                            characterWarning = false;
                                            UFEGUILayout.ResetSceneView();

                                            foreach (OpponentOverride opOverride in moveInfo.opponentOverride)
                                                opOverride.animationPreview = false;

                                            moveInfo.opponentOverride[i].animationPreview = true;

                                            opCharacterPrefab = (GameObject)PrefabUtility.InstantiatePrefab(opCharacterPrefab);
                                        }
                                    }

                                    if (characterWarning)
                                    {
                                        GUILayout.BeginHorizontal("GroupBox");
                                        GUILayout.FlexibleSpace();
                                        GUILayout.Label(errorMsg, "CN EntryWarn");
                                        GUILayout.FlexibleSpace();
                                        GUILayout.EndHorizontal();
                                    }
                                }
                                else if (opCharacterPrefab != null && moveInfo.opponentOverride[i].animationPreview)
                                {

                                    if (moveInfo.opponentOverride[i].move.totalFrames > totalFramesGlobal)
                                        totalFramesGlobal = moveInfo.opponentOverride[i].move.totalFrames;


                                    UFEEditorUtilities.AnimationSlider(ref smoothPreview, ref animFrame, 0, maxCastingFrame);

                                    if (cameraOptions)
                                    {
                                        GUILayout.BeginHorizontal("GroupBox");
                                        GUILayout.Label("You must close 'Camera Preview' first.", "CN EntryError");
                                        GUILayout.EndHorizontal();
                                    }

                                    EditorGUIUtility.labelWidth = 200;
                                    smoothPreview = UFEEditorGUILayout.Toggle("Smooth Preview", smoothPreview, moveInfo);

                                    opCharacterPrefab.transform.position = moveInfo.opponentOverride[i]._position.ToVector();
                                    AnimationSampler(opCharacterPrefab,
                                                     moveInfo.opponentOverride[i].move.animData.clip,
                                                     moveInfo.opponentOverride[i].castingFrame, true, false,
                                                     moveInfo.opponentOverride[i].move.forceMirrorLeft,
                                                     moveInfo.opponentOverride[i].move.invertRotationLeft);

                                    EditorGUILayout.Space();

                                    EditorGUILayout.BeginHorizontal();
                                    {
                                        if (UFEGUILayout.StyledButton("Reset Scene View"))
                                        {
                                            UFEGUILayout.ResetSceneView();
                                        }
                                        if (UFEGUILayout.StyledButton("Close Preview")) Clear(true, true, false, true);
                                    }
                                    EditorGUILayout.EndHorizontal();

                                    EditorGUILayout.Space();
                                }
                                EditorGUI.EndDisabledGroup();

                                EditorGUIUtility.labelWidth = 150;
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                        if (UFEGUILayout.StyledButton("New Override", moveInfo))
                            moveInfo.opponentOverride = UFEGUILayout.AddElement<OpponentOverride>(moveInfo.opponentOverride, new OpponentOverride());

                        EditorGUI.indentLevel -= 1;

                    }
                    EditorGUILayout.EndVertical();

                }
                else if (characterPrefab != null && !cameraOptions)
                {
                    Clear(true, false, false, true);
                }

            }
            EditorGUILayout.EndVertical();
        }
    }
}
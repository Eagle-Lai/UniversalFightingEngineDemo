using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class MoveLinkOptionsUI
    {
        public static void Edit(
            ref bool moveLinksOptions,
            ref bool previousMovesToggle,
            ref bool nextMovesToggle,
            int maxCastingFrame,
            Rect position,
            MoveInfo moveInfo
        )
        {
            // Begin Move Link Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    int totalLinks = moveInfo.previousMoves.Length + moveInfo.frameLinks.Length;
                    moveLinksOptions = UFEEditorGUILayout.Foldout(moveLinksOptions, "Link Moves (" + totalLinks + ")", null);
                    UFEGUILayout.PaneOptions("move:chainmoves");
                }
                EditorGUILayout.EndHorizontal();

                if (moveLinksOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        // Previous Moves
                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                previousMovesToggle = UFEEditorGUILayout.Foldout(previousMovesToggle, "Required Moves (" + moveInfo.previousMoves.Length + ")", null);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(moveInfo, moveInfo.previousMoves,
                                        delegate (MoveInfo[] newElement)
                                        {
                                            moveInfo.previousMoves = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (previousMovesToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                {
                                    EditorGUI.indentLevel += 1;
                                    for (int i = 0; i < moveInfo.previousMoves.Length; i++)
                                    {
                                        EditorGUILayout.Space();
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                                        {
                                            EditorGUILayout.Space();
                                            EditorGUILayout.BeginHorizontal();
                                            {
                                                moveInfo.previousMoves[i] = (MoveInfo)UFEEditorGUILayout.ObjectField("Move:", moveInfo.previousMoves[i], typeof(MoveInfo), moveInfo);
                                                if (GUILayout.Button("", "PaneOptions"))
                                                {
                                                    UFEGUILayout.PaneOptions<MoveInfo>(moveInfo, moveInfo.previousMoves, moveInfo.previousMoves[i], delegate (MoveInfo[] newElement) { moveInfo.previousMoves = newElement; });
                                                }
                                            }
                                            EditorGUILayout.EndHorizontal();
                                            EditorGUILayout.Space();
                                        }
                                        EditorGUILayout.EndHorizontal();
                                    }
                                    EditorGUILayout.Space();
                                    if (UFEGUILayout.StyledButton("New Required Move", moveInfo))
                                        moveInfo.previousMoves = UFEGUILayout.AddElement<MoveInfo>(moveInfo.previousMoves, null);

                                    EditorGUILayout.Space();
                                    EditorGUI.indentLevel -= 1;

                                }
                                EditorGUILayout.EndVertical();
                            }
                        }
                        EditorGUILayout.EndVertical();

                        EditorGUILayout.Space();

                        // Move Links
                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.BeginHorizontal();
                            {
                                nextMovesToggle = UFEEditorGUILayout.Foldout(nextMovesToggle, "Move Links (" + moveInfo.frameLinks.Length + ")", null);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions(moveInfo, moveInfo.frameLinks,
                                        delegate (FrameLink[] newElement)
                                        {
                                            moveInfo.frameLinks = newElement;
                                        }
                                    );
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            if (nextMovesToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                {
                                    EditorGUI.indentLevel += 1;

                                    for (int i = 0; i < moveInfo.frameLinks.Length; i++)
                                    {

                                        EditorGUILayout.Space();
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                                        {
                                            EditorGUILayout.Space();
                                            EditorGUILayout.BeginHorizontal();
                                            {
                                                UFEGUILayout.StyledMinMaxSlider("Frame Links", ref moveInfo.frameLinks[i].activeFramesBegins, ref moveInfo.frameLinks[i].activeFramesEnds, 0, maxCastingFrame, EditorGUI.indentLevel, position);
                                                if (GUILayout.Button("", "PaneOptions"))
                                                {
                                                    UFEGUILayout.PaneOptions<FrameLink>(moveInfo, moveInfo.frameLinks, moveInfo.frameLinks[i], delegate (FrameLink[] newElement) { moveInfo.frameLinks = newElement; });
                                                }
                                            }
                                            EditorGUILayout.EndHorizontal();
                                            EditorGUILayout.Space();
                                            EditorGUILayout.Space();


                                            moveInfo.frameLinks[i].linkType = (LinkType)UFEEditorGUILayout.EnumPopup("Link Conditions:", moveInfo.frameLinks[i].linkType, moveInfo);

                                            if (moveInfo.frameLinks[i].linkType == LinkType.HitConfirm)
                                            {
                                                moveInfo.frameLinks[i].hitConfirmToggle = UFEEditorGUILayout.Foldout(moveInfo.frameLinks[i].hitConfirmToggle, "Hit Confirm Options", moveInfo);
                                                if (moveInfo.frameLinks[i].hitConfirmToggle)
                                                {
                                                    EditorGUI.indentLevel += 1;

                                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                                    {
                                                        EditorGUIUtility.labelWidth = 180;
                                                        moveInfo.frameLinks[i].onStrike = UFEEditorGUILayout.Toggle("On Strike", moveInfo.frameLinks[i].onStrike, moveInfo);
                                                        moveInfo.frameLinks[i].onBlock = UFEEditorGUILayout.Toggle("On Block", moveInfo.frameLinks[i].onBlock, moveInfo);
                                                        moveInfo.frameLinks[i].onParry = UFEEditorGUILayout.Toggle("On Parry", moveInfo.frameLinks[i].onParry, moveInfo);
                                                        EditorGUIUtility.labelWidth = 150;

                                                    }
                                                    EditorGUILayout.EndVertical();
                                                    EditorGUI.indentLevel -= 1;
                                                }
                                            }
                                            else if (moveInfo.frameLinks[i].linkType == LinkType.CounterMove)
                                            {
                                                moveInfo.frameLinks[i].counterMoveToggle = UFEEditorGUILayout.Foldout(moveInfo.frameLinks[i].counterMoveToggle, "Counter Move Options", moveInfo);
                                                if (moveInfo.frameLinks[i].counterMoveToggle)
                                                {
                                                    EditorGUI.indentLevel += 1;
                                                    EditorGUIUtility.labelWidth = 180;
                                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                                    {
                                                        moveInfo.frameLinks[i].counterMoveType = (CounterMoveType)UFEEditorGUILayout.EnumPopup("Filter Type:", moveInfo.frameLinks[i].counterMoveType, moveInfo);

                                                        if (moveInfo.frameLinks[i].counterMoveType == CounterMoveType.MoveFilter)
                                                        {
                                                            moveInfo.frameLinks[i].anyHitStrength = UFEEditorGUILayout.Toggle("Any Hit Strength", moveInfo.frameLinks[i].anyHitStrength, moveInfo);
                                                            EditorGUI.BeginDisabledGroup(moveInfo.frameLinks[i].anyHitStrength);
                                                            {
                                                                moveInfo.frameLinks[i].hitStrength = (HitStrengh)UFEEditorGUILayout.EnumPopup("Hit Strength:", moveInfo.frameLinks[i].hitStrength, moveInfo);
                                                            }
                                                            EditorGUI.EndDisabledGroup();

                                                            moveInfo.frameLinks[i].anyStrokeHitBox = UFEEditorGUILayout.Toggle("Any Stroke Hit Box", moveInfo.frameLinks[i].anyStrokeHitBox, moveInfo);
                                                            EditorGUI.BeginDisabledGroup(moveInfo.frameLinks[i].anyStrokeHitBox);
                                                            {
                                                                moveInfo.frameLinks[i].hitBoxType = (HitBoxType)UFEEditorGUILayout.EnumPopup("Stroke Hit Box:", moveInfo.frameLinks[i].hitBoxType, moveInfo);
                                                            }
                                                            EditorGUI.EndDisabledGroup();

                                                            moveInfo.frameLinks[i].anyHitType = UFEEditorGUILayout.Toggle("Any Hit Type", moveInfo.frameLinks[i].anyHitType, moveInfo);
                                                            EditorGUI.BeginDisabledGroup(moveInfo.frameLinks[i].anyHitType);
                                                            {
                                                                moveInfo.frameLinks[i].hitType = (HitType)UFEEditorGUILayout.EnumPopup("Hit Type:", moveInfo.frameLinks[i].hitType, moveInfo);
                                                            }
                                                            EditorGUI.EndDisabledGroup();
                                                        }
                                                        else
                                                        {
                                                            moveInfo.frameLinks[i].counterMoveFilter = (MoveInfo)UFEEditorGUILayout.ObjectField("Move:", moveInfo.frameLinks[i].counterMoveFilter, typeof(MoveInfo), moveInfo);
                                                        }

                                                        moveInfo.frameLinks[i].disableHitImpact = UFEEditorGUILayout.Toggle("Disable Hit Impact", moveInfo.frameLinks[i].disableHitImpact, moveInfo);
                                                    }
                                                    EditorGUILayout.EndVertical();

                                                    EditorGUIUtility.labelWidth = 150;
                                                    EditorGUI.indentLevel -= 1;
                                                }
                                            }

                                            moveInfo.frameLinks[i].linkableMovesToggle = UFEEditorGUILayout.Foldout(moveInfo.frameLinks[i].linkableMovesToggle, "Linked Moves (" + moveInfo.frameLinks[i].linkableMoves.Length + ")", moveInfo);
                                            if (moveInfo.frameLinks[i].linkableMovesToggle)
                                            {
                                                EditorGUI.indentLevel += 1;
                                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                                {
                                                    EditorGUIUtility.labelWidth = 150;
                                                    moveInfo.frameLinks[i].nextMoveStartupFrame = Mathf.Max(0, UFEEditorGUILayout.IntField("Startup Frame:", moveInfo.frameLinks[i].nextMoveStartupFrame, moveInfo));

                                                    EditorGUIUtility.labelWidth = 250;
                                                    moveInfo.frameLinks[i].ignoreInputs = UFEEditorGUILayout.Toggle("Ignore Inputs (Auto Execution)", moveInfo.frameLinks[i].ignoreInputs, moveInfo);
                                                    moveInfo.frameLinks[i].ignorePlayerConditions = UFEEditorGUILayout.Toggle("Ignore Player Conditions", moveInfo.frameLinks[i].ignorePlayerConditions, moveInfo);
                                                    moveInfo.frameLinks[i].ignoreGauge = UFEEditorGUILayout.Toggle("Ignore Gauge Requirements", moveInfo.frameLinks[i].ignoreGauge, moveInfo);

                                                    EditorGUI.BeginDisabledGroup(moveInfo.frameLinks[i].ignoreInputs);
                                                    {
                                                        moveInfo.frameLinks[i].allowBuffer = UFEEditorGUILayout.Toggle("Allow Buffer", moveInfo.frameLinks[i].allowBuffer, moveInfo);
                                                    moveInfo.frameLinks[i].airLink = (AirLinkMode)UFEEditorGUILayout.EnumPopup("Air Link", moveInfo.frameLinks[i].airLink, moveInfo);
                                                    }
                                                    EditorGUI.EndDisabledGroup();

                                                    moveInfo.frameLinks[i].useCharacterMoves = UFEEditorGUILayout.Toggle("Cast Character Specific Move", moveInfo.frameLinks[i].useCharacterMoves, moveInfo);

                                                    EditorGUIUtility.labelWidth = 180;
                                                    if (moveInfo.frameLinks[i].useCharacterMoves)
                                                    {
                                                        EditorGUI.indentLevel += 1;
                                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                                        {
                                                            for (int k = 0; k < moveInfo.frameLinks[i].characterSpecificMoves.Length; k++)
                                                            {
                                                                EditorGUILayout.Space();
                                                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                                                {
                                                                    EditorGUILayout.Space();
                                                                    EditorGUILayout.BeginHorizontal();
                                                                    {
                                                                        moveInfo.frameLinks[i].characterSpecificMoves[k].characterName = UFEEditorGUILayout.TextField("Character Name:", moveInfo.frameLinks[i].characterSpecificMoves[k].characterName, moveInfo);
                                                                        if (GUILayout.Button("", "PaneOptions"))
                                                                        {
                                                                            UFEGUILayout.PaneOptions<CharacterSpecificMoves>(moveInfo, moveInfo.frameLinks[i].characterSpecificMoves, moveInfo.frameLinks[i].characterSpecificMoves[k], delegate (CharacterSpecificMoves[] newElement) { moveInfo.frameLinks[i].characterSpecificMoves = newElement; });
                                                                        }
                                                                    }
                                                                    EditorGUILayout.EndHorizontal();
                                                                    moveInfo.frameLinks[i].characterSpecificMoves[k].move = (MoveInfo)UFEEditorGUILayout.ObjectField("Move:", moveInfo.frameLinks[i].characterSpecificMoves[k].move, typeof(MoveInfo), moveInfo);
                                                                    EditorGUILayout.Space();
                                                                }
                                                                EditorGUILayout.EndVertical();
                                                            }
                                                            EditorGUILayout.Space();

                                                            if (UFEGUILayout.StyledButton("New Character Specific Move", moveInfo))
                                                                moveInfo.frameLinks[i].characterSpecificMoves = UFEGUILayout.AddElement<CharacterSpecificMoves>(moveInfo.frameLinks[i].characterSpecificMoves, new CharacterSpecificMoves());

                                                            EditorGUILayout.Space();

                                                        }
                                                        EditorGUILayout.EndVertical();
                                                        EditorGUI.indentLevel -= 1;
                                                    }
                                                    else
                                                    {
                                                        EditorGUI.indentLevel += 1;
                                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                                        {
                                                            for (int k = 0; k < moveInfo.frameLinks[i].linkableMoves.Length; k++)
                                                            {
                                                                EditorGUILayout.Space();
                                                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                                                {
                                                                    EditorGUILayout.Space();
                                                                    EditorGUILayout.BeginHorizontal();
                                                                    {
                                                                        moveInfo.frameLinks[i].linkableMoves[k] = (MoveInfo)UFEEditorGUILayout.ObjectField("Move:", moveInfo.frameLinks[i].linkableMoves[k], typeof(MoveInfo), moveInfo);
                                                                        if (GUILayout.Button("", "PaneOptions"))
                                                                        {
                                                                            UFEGUILayout.PaneOptions<MoveInfo>(moveInfo, moveInfo.frameLinks[i].linkableMoves, moveInfo.frameLinks[i].linkableMoves[k], delegate (MoveInfo[] newElement) { moveInfo.frameLinks[i].linkableMoves = newElement; });
                                                                        }
                                                                    }
                                                                    EditorGUILayout.EndHorizontal();
                                                                    EditorGUILayout.Space();
                                                                }
                                                                EditorGUILayout.EndVertical();
                                                            }
                                                            EditorGUILayout.Space();

                                                            if (UFEGUILayout.StyledButton("New Move", moveInfo))
                                                                moveInfo.frameLinks[i].linkableMoves = UFEGUILayout.AddElement<MoveInfo>(moveInfo.frameLinks[i].linkableMoves, null);

                                                            EditorGUILayout.Space();
                                                        }
                                                        EditorGUILayout.EndVertical();
                                                        EditorGUI.indentLevel -= 1;
                                                    }
                                                }
                                                EditorGUILayout.EndVertical();
                                                EditorGUI.indentLevel -= 1;

                                                EditorGUILayout.Space();
                                            }
                                        }
                                        EditorGUILayout.EndVertical();
                                    }
                                    EditorGUILayout.Space();

                                    if (UFEGUILayout.StyledButton("New Link", moveInfo))
                                        moveInfo.frameLinks = UFEGUILayout.AddElement<FrameLink>(moveInfo.frameLinks, new FrameLink());

                                    EditorGUILayout.Space();
                                    EditorGUI.indentLevel -= 1;

                                }
                                EditorGUILayout.EndVertical();
                            }
                        }
                        EditorGUILayout.EndVertical();


                        EditorGUI.indentLevel -= 1;
                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();
                }
                //GUILayout.Box("", "TimeScrubber", new GUILayoutOption[]{GUILayout.ExpandWidth(true), GUILayout.Height(1)});
                // End Move Link Options


            }
            EditorGUILayout.EndVertical();
        }
    }
}
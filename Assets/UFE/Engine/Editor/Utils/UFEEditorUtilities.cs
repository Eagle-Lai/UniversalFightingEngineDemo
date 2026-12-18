using FPLibrary;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class UFEEditorUtilities
    {
        public static void AnimationSlider(ref bool smoothPreview, ref float animFrame, float leftValue, float rightValue)
        {
            EditorGUILayout.BeginHorizontal();
            {
                if (smoothPreview)
                {
                    animFrame = EditorGUILayout.Slider("Animation Frame:", animFrame, leftValue, rightValue, GUILayout.ExpandWidth(true));
                }
                else
                {
                    animFrame = EditorGUILayout.IntSlider("Animation Frame:", (int)animFrame, (int)leftValue, (int)rightValue, GUILayout.ExpandWidth(true));
                }


                EditorGUILayout.BeginHorizontal(GUILayout.Width(42));
                if (GUILayout.Button("<", UFEEditorUIStyle.AddButtonStyle, GUILayout.Width(20)))
                {
                    animFrame -= 1;
                }
                EditorGUILayout.Space();
                if (GUILayout.Button(">", UFEEditorUIStyle.AddButtonStyle, GUILayout.Width(20)))
                {
                    animFrame += 1;
                }

                EditorGUILayout.EndHorizontal();
            }
            EditorGUILayout.EndHorizontal();

            SceneView.RepaintAll();
        }

        public static void PlayerConditionsGroup(PlayerConditions playerConditions, MoveInfo moveInfo, Rect position)
        {
            playerConditions.basicMovesToggle = UFEEditorGUILayout.Foldout(playerConditions.basicMovesToggle, "Possible Basic Moves (" + playerConditions.basicMoveLimitation.Length + ")", moveInfo);
            if (playerConditions.basicMovesToggle)
            {
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                {
                    EditorGUILayout.Space();
                    EditorGUI.indentLevel += 1;
                    if (playerConditions.basicMoveLimitation != null)
                    {
                        for (int y = 0; y < playerConditions.basicMoveLimitation.Length; y++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                            {
                                EditorGUILayout.BeginHorizontal();
                                {
                                    playerConditions.basicMoveLimitation[y] = (BasicMoveReference)UFEEditorGUILayout.EnumPopup("Basic Move:", playerConditions.basicMoveLimitation[y], moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<BasicMoveReference>(moveInfo, playerConditions.basicMoveLimitation, playerConditions.basicMoveLimitation[y], delegate (BasicMoveReference[] newElement) { playerConditions.basicMoveLimitation = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                    }
                    if (UFEGUILayout.StyledButton("New Basic Move", moveInfo))
                        playerConditions.basicMoveLimitation = UFEGUILayout.AddElement<BasicMoveReference>(playerConditions.basicMoveLimitation, BasicMoveReference.Idle);

                }
                EditorGUILayout.EndVertical();

                EditorGUI.indentLevel -= 1;
            }


            playerConditions.statesToggle = UFEEditorGUILayout.Foldout(playerConditions.statesToggle, "Possible Character States (" + playerConditions.possibleMoveStates.Length + ")", moveInfo);
            if (playerConditions.statesToggle)
            {
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                {
                    EditorGUI.indentLevel += 1;
                    for (int i = 0; i < playerConditions.possibleMoveStates.Length; i++)
                    {
                        EditorGUILayout.Space();
                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginHorizontal();
                            {
                                playerConditions.possibleMoveStates[i].possibleState = (PossibleStates)UFEEditorGUILayout.EnumPopup("Possible State:", playerConditions.possibleMoveStates[i].possibleState, moveInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions<PlayerStateCondition>(moveInfo, playerConditions.possibleMoveStates, playerConditions.possibleMoveStates[i], delegate (PlayerStateCondition[] newElement) { playerConditions.possibleMoveStates = newElement; });
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            EditorGUILayout.Space();

                            playerConditions.possibleMoveStates[i].opponentDistance = (CharacterDistance)UFEEditorGUILayout.EnumPopup("Opponent Distance:", playerConditions.possibleMoveStates[i].opponentDistance, moveInfo);
                            if (playerConditions.possibleMoveStates[i].opponentDistance == CharacterDistance.Any)
                            {
                                playerConditions.possibleMoveStates[i].proximityRangeBegins = 0;
                                playerConditions.possibleMoveStates[i].proximityRangeEnds = 100;
                            }
                            else if (playerConditions.possibleMoveStates[i].opponentDistance == CharacterDistance.VeryClose)
                            {
                                playerConditions.possibleMoveStates[i].proximityRangeBegins = 0;
                                playerConditions.possibleMoveStates[i].proximityRangeEnds = 25;
                            }
                            else if (playerConditions.possibleMoveStates[i].opponentDistance == CharacterDistance.Close)
                            {
                                playerConditions.possibleMoveStates[i].proximityRangeBegins = 0;
                                playerConditions.possibleMoveStates[i].proximityRangeEnds = 50;
                            }
                            else if (playerConditions.possibleMoveStates[i].opponentDistance == CharacterDistance.Mid)
                            {
                                playerConditions.possibleMoveStates[i].proximityRangeBegins = 40;
                                playerConditions.possibleMoveStates[i].proximityRangeEnds = 60;
                            }
                            else if (playerConditions.possibleMoveStates[i].opponentDistance == CharacterDistance.Far)
                            {
                                playerConditions.possibleMoveStates[i].proximityRangeBegins = 50;
                                playerConditions.possibleMoveStates[i].proximityRangeEnds = 100;
                            }
                            else if (playerConditions.possibleMoveStates[i].opponentDistance == CharacterDistance.VeryFar)
                            {
                                playerConditions.possibleMoveStates[i].proximityRangeBegins = 75;
                                playerConditions.possibleMoveStates[i].proximityRangeEnds = 100;
                            }

                            int pArcBeginsTemp = playerConditions.possibleMoveStates[i].proximityRangeBegins;
                            int pArcEndsTemp = playerConditions.possibleMoveStates[i].proximityRangeEnds;
                            EditorGUI.indentLevel += 2;
                            UFEGUILayout.StyledMinMaxSlider("Proximity", ref playerConditions.possibleMoveStates[i].proximityRangeBegins, ref playerConditions.possibleMoveStates[i].proximityRangeEnds, 0, 100, EditorGUI.indentLevel, position);
                            EditorGUI.indentLevel -= 2;
                            if (playerConditions.possibleMoveStates[i].proximityRangeBegins != pArcBeginsTemp ||
                                playerConditions.possibleMoveStates[i].proximityRangeEnds != pArcEndsTemp)
                            {
                                playerConditions.possibleMoveStates[i].opponentDistance = CharacterDistance.Other;
                            }

                            EditorGUILayout.Space();

                            if (playerConditions.possibleMoveStates[i].possibleState == PossibleStates.NeutralJump ||
                                playerConditions.possibleMoveStates[i].possibleState == PossibleStates.ForwardJump ||
                                playerConditions.possibleMoveStates[i].possibleState == PossibleStates.BackJump)
                            {
                                playerConditions.possibleMoveStates[i].jumpArc = (JumpArc)UFEEditorGUILayout.EnumPopup("Jump Arc:", playerConditions.possibleMoveStates[i].jumpArc, moveInfo);
                                if (playerConditions.possibleMoveStates[i].jumpArc == JumpArc.Any)
                                {
                                    playerConditions.possibleMoveStates[i].jumpArcBegins = 0;
                                    playerConditions.possibleMoveStates[i].jumpArcEnds = 100;
                                }
                                else if (playerConditions.possibleMoveStates[i].jumpArc == JumpArc.TakeOff)
                                {
                                    playerConditions.possibleMoveStates[i].jumpArcBegins = 0;
                                    playerConditions.possibleMoveStates[i].jumpArcEnds = 35;
                                }
                                else if (playerConditions.possibleMoveStates[i].jumpArc == JumpArc.Jumping)
                                {
                                    playerConditions.possibleMoveStates[i].jumpArcBegins = 0;
                                    playerConditions.possibleMoveStates[i].jumpArcEnds = 60;
                                }
                                else if (playerConditions.possibleMoveStates[i].jumpArc == JumpArc.Top)
                                {
                                    playerConditions.possibleMoveStates[i].jumpArcBegins = 30;
                                    playerConditions.possibleMoveStates[i].jumpArcEnds = 70;
                                }
                                else if (playerConditions.possibleMoveStates[i].jumpArc == JumpArc.Falling)
                                {
                                    playerConditions.possibleMoveStates[i].jumpArcBegins = 50;
                                    playerConditions.possibleMoveStates[i].jumpArcEnds = 100;
                                }
                                else if (playerConditions.possibleMoveStates[i].jumpArc == JumpArc.Landing)
                                {
                                    playerConditions.possibleMoveStates[i].jumpArcBegins = 65;
                                    playerConditions.possibleMoveStates[i].jumpArcEnds = 100;
                                }

                                int arcBeginsTemp = playerConditions.possibleMoveStates[i].jumpArcBegins;
                                int arcEndsTemp = playerConditions.possibleMoveStates[i].jumpArcEnds;
                                EditorGUI.indentLevel += 2;
                                UFEGUILayout.StyledMinMaxSlider("Jump Arc (%)", ref playerConditions.possibleMoveStates[i].jumpArcBegins, ref playerConditions.possibleMoveStates[i].jumpArcEnds, 0, 100, EditorGUI.indentLevel, position);
                                EditorGUI.indentLevel -= 2;
                                if (playerConditions.possibleMoveStates[i].jumpArcBegins != arcBeginsTemp ||
                                    playerConditions.possibleMoveStates[i].jumpArcEnds != arcEndsTemp)
                                {
                                    playerConditions.possibleMoveStates[i].jumpArc = JumpArc.Other;
                                }

                            }
                            else if (playerConditions.possibleMoveStates[i].possibleState == PossibleStates.Stand)
                            {
                                playerConditions.possibleMoveStates[i].standBy = UFEEditorGUILayout.Toggle("Idle", playerConditions.possibleMoveStates[i].standBy, moveInfo);
                                playerConditions.possibleMoveStates[i].movingForward = UFEEditorGUILayout.Toggle("Moving Forward", playerConditions.possibleMoveStates[i].movingForward, moveInfo);
                                playerConditions.possibleMoveStates[i].movingBack = UFEEditorGUILayout.Toggle("Moving Back", playerConditions.possibleMoveStates[i].movingBack, moveInfo);
                            }


                            if (playerConditions.possibleMoveStates[i].possibleState != PossibleStates.Down)
                            {
                                playerConditions.possibleMoveStates[i].blocking = UFEEditorGUILayout.Toggle("Blocking", playerConditions.possibleMoveStates[i].blocking, moveInfo);
                                playerConditions.possibleMoveStates[i].blockStunned = UFEEditorGUILayout.Toggle("Block Stunned", playerConditions.possibleMoveStates[i].blockStunned, moveInfo);
                                playerConditions.possibleMoveStates[i].stunned = UFEEditorGUILayout.Toggle("Stunned", playerConditions.possibleMoveStates[i].stunned, moveInfo);
                                playerConditions.possibleMoveStates[i].dizzy = UFEEditorGUILayout.Toggle("Dizzy", playerConditions.possibleMoveStates[i].dizzy, moveInfo);
                            }

                            if (playerConditions.possibleMoveStates[i].stunned || playerConditions.possibleMoveStates[i].blockStunned || playerConditions.possibleMoveStates[i].possibleState == PossibleStates.Down)
                                playerConditions.possibleMoveStates[i].resetStunValue = UFEEditorGUILayout.Toggle("Reset Stun Value", playerConditions.possibleMoveStates[i].resetStunValue, moveInfo);

                        }

                        EditorGUILayout.Space();
                        EditorGUILayout.EndVertical();
                    }
                    if (UFEGUILayout.StyledButton("New Possible State", moveInfo))
                        playerConditions.possibleMoveStates = UFEGUILayout.AddElement<PlayerStateCondition>(playerConditions.possibleMoveStates, new PlayerStateCondition());

                    EditorGUI.indentLevel -= 1;
                }
                EditorGUILayout.EndVertical();
            }

            playerConditions.meterToggle = UFEEditorGUILayout.Foldout(playerConditions.meterToggle, "Meter Requirements (" + playerConditions.meterRequirements.Length + ")", moveInfo);
            if (playerConditions.meterToggle)
            {
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                {
                    EditorGUI.indentLevel += 1;
                    for (int i = 0; i < playerConditions.meterRequirements.Length; i++)
                    {
                        EditorGUILayout.Space();
                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginHorizontal();
                            {
                                playerConditions.meterRequirements[i].targetValueType = (TargetPlayerMeterCondition)UFEEditorGUILayout.EnumPopup("Target Value:", playerConditions.meterRequirements[i].targetValueType, moveInfo);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions<PlayerMeterCondition>(moveInfo, playerConditions.meterRequirements, playerConditions.meterRequirements[i], delegate (PlayerMeterCondition[] newElement) { playerConditions.meterRequirements = newElement; });
                                }
                            }
                            EditorGUILayout.EndHorizontal();
                            EditorGUILayout.Space();

                            switch (playerConditions.meterRequirements[i].targetValueType)
                            {
                                case TargetPlayerMeterCondition.ComboHits:
                                case TargetPlayerMeterCondition.ComboDamage:
                                    playerConditions.meterRequirements[i].requirementCondition = (RequirementCondition)UFEEditorGUILayout.EnumPopup("Requirement Condition:", playerConditions.meterRequirements[i].requirementCondition, moveInfo);
                                    if (playerConditions.meterRequirements[i].targetValueType == TargetPlayerMeterCondition.ComboHits)
                                        playerConditions.meterRequirements[i].valueRequired = FPMath.Max(0, UFEEditorGUILayout.IntField("Value Required:", (int)playerConditions.meterRequirements[i].valueRequired, moveInfo));
                                    else
                                        playerConditions.meterRequirements[i].valueRequired = FPMath.Max(0, UFEEditorGUILayout.Fix64Field("Value Required:", playerConditions.meterRequirements[i].valueRequired, moveInfo));
                                    break;
                                case TargetPlayerMeterCondition.GaugePoints:
                                case TargetPlayerMeterCondition.LifePoints:
                                    if (playerConditions.meterRequirements[i].targetValueType == TargetPlayerMeterCondition.GaugePoints)
                                        playerConditions.meterRequirements[i].targetGauge = (GaugeId)UFEEditorGUILayout.EnumPopup("Gauge Id:", playerConditions.meterRequirements[i].targetGauge, moveInfo);
                                    playerConditions.meterRequirements[i].requirementCondition = (RequirementCondition)UFEEditorGUILayout.EnumPopup("Requirement Condition:", playerConditions.meterRequirements[i].requirementCondition, moveInfo);
                                    playerConditions.meterRequirements[i].deltaValueType = (DeltaValueType)UFEEditorGUILayout.EnumPopup("Delta Value Type:", playerConditions.meterRequirements[i].deltaValueType, moveInfo);
                                    if (playerConditions.meterRequirements[i].deltaValueType == DeltaValueType.Percentage)
                                        playerConditions.meterRequirements[i].valueRequired = UFEEditorGUILayout.Slider("Value Required:", (float)playerConditions.meterRequirements[i].valueRequired, 0, 100, moveInfo);
                                    else
                                        playerConditions.meterRequirements[i].valueRequired = FPMath.Max(0, UFEEditorGUILayout.Fix64Field("Value Required:", playerConditions.meterRequirements[i].valueRequired, moveInfo));
                                    break;
                            }
                        }
                        EditorGUILayout.Space();
                        EditorGUILayout.EndVertical();
                    }
                    if (UFEGUILayout.StyledButton("New Meter Requirement", moveInfo))
                        playerConditions.meterRequirements = UFEGUILayout.AddElement<PlayerMeterCondition>(playerConditions.meterRequirements, new PlayerMeterCondition());

                    EditorGUI.indentLevel -= 1;
                }
                EditorGUILayout.EndVertical();
            }
        }

        public static void HitEffectOptions(string label, HitTypeOptions hit, MoveInfo moveInfo)
        {
            EditorGUIUtility.labelWidth = 220;

            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
            {
                EditorGUILayout.Space();
                EditorGUI.indentLevel += 1;

                hit.hitParticle = (GameObject)UFEEditorGUILayout.ObjectField("Particle Effect:", hit.hitParticle, typeof(UnityEngine.GameObject), moveInfo);
                hit.killTime = (float)UFEEditorGUILayout.Fix64Field("Effect Duration:", hit.killTime, moveInfo);
                hit.hitSound = (AudioClip)UFEEditorGUILayout.ObjectField("Sound Effect:", hit.hitSound, typeof(UnityEngine.AudioClip), moveInfo);
                hit._freezingTime = UFEEditorGUILayout.Fix64Field("Freezing Time:", hit._freezingTime, moveInfo);
                hit._animationSpeed = UFEEditorGUILayout.Fix64Field("Animation Speed (%):", hit._animationSpeed, moveInfo);
                hit.mirrorOn2PSide = UFEEditorGUILayout.Toggle("Mirror on Right Side", hit.mirrorOn2PSide, moveInfo);
                hit.shakeCharacterOnHit = UFEEditorGUILayout.Toggle("Shake Character On Hit", hit.shakeCharacterOnHit, moveInfo);
                if (hit.shakeCharacterOnHit) hit._shakeDensity = UFEEditorGUILayout.Fix64Field("- Shake Density:", hit._shakeDensity, moveInfo);
                hit.shakeCameraOnHit = UFEEditorGUILayout.Toggle("Shake Camera On Hit", hit.shakeCameraOnHit, moveInfo);
                if (hit.shakeCameraOnHit) hit._shakeCameraDensity = UFEEditorGUILayout.Fix64Field("- Shake Density:", hit._shakeCameraDensity, moveInfo);

                EditorGUI.indentLevel -= 1;
                EditorGUILayout.Space();

            }
            EditorGUILayout.EndVertical();

            EditorGUIUtility.labelWidth = 180;
        }

        public static void GaugeAdjustment(MeterAdjustment meterAdjustment, object parentObj)
        {
            meterAdjustment.targetGauge = (GaugeId)UFEEditorGUILayout.EnumPopup("Gauge Id:", meterAdjustment.targetGauge, parentObj);
            meterAdjustment.targetCharacter = (TargetCharacter)UFEEditorGUILayout.EnumPopup("Target Character:", meterAdjustment.targetCharacter, parentObj);
            meterAdjustment.deltaValueType = (DeltaValueType)UFEEditorGUILayout.EnumPopup("Delta Value Type:", meterAdjustment.deltaValueType, parentObj);
            meterAdjustment.deltaAdjustment = UFEEditorGUILayout.Fix64Field("Gain/Loss Value:", meterAdjustment.deltaAdjustment, parentObj);

            meterAdjustment.meterStatus.meterFlowDirection = (MeterFlowDirection)UFEEditorGUILayout.EnumPopup("Gauge Over Time (GOT):", meterAdjustment.meterStatus.meterFlowDirection, parentObj);

            // Conditions for Fill and Drain
            if (meterAdjustment.meterStatus.meterFlowDirection == MeterFlowDirection.Fill ||
                meterAdjustment.meterStatus.meterFlowDirection == MeterFlowDirection.Drain)
            {
                meterAdjustment.meterStatus.actionDelay = FPMath.Max(0, UFEEditorGUILayout.Fix64Field("- " + meterAdjustment.meterStatus.meterFlowDirection.ToString() + " Delay:", meterAdjustment.meterStatus.actionDelay, parentObj));
                meterAdjustment.meterStatus.totalFlow = FPMath.Max(0, UFEEditorGUILayout.Fix64Field("- Total " + meterAdjustment.meterStatus.meterFlowDirection.ToString() + ":", meterAdjustment.meterStatus.totalFlow, parentObj));
                meterAdjustment.meterStatus.flowDuration = FPMath.Max(0, UFEEditorGUILayout.Fix64Field("- Duration (seconds):", meterAdjustment.meterStatus.flowDuration, parentObj));
                meterAdjustment.meterStatus.inhibitUpdate = UFEEditorGUILayout.Toggle("- Inhibit Other Sources", meterAdjustment.meterStatus.inhibitUpdate, parentObj);
                meterAdjustment.meterStatus.stack = UFEEditorGUILayout.Toggle("- Stack GOT", meterAdjustment.meterStatus.stack, parentObj);

                EditorGUILayout.LabelField("- On Completion:");
                EditorGUI.indentLevel += 1;
                meterAdjustment.meterStatus.castMoveOnCompletion = (MoveInfo)UFEEditorGUILayout.ObjectField("- Cast Move:", meterAdjustment.meterStatus.castMoveOnCompletion, typeof(MoveInfo), parentObj);
                meterAdjustment.meterStatus.castStanceOnCompletion = UFEEditorGUILayout.Toggle("- Change Stance", meterAdjustment.meterStatus.castStanceOnCompletion, parentObj);
                if (meterAdjustment.meterStatus.castStanceOnCompletion)
                    meterAdjustment.meterStatus.newStanceOnCompletion = (CombatStances)UFEEditorGUILayout.EnumPopup("- New Stance:", meterAdjustment.meterStatus.newStanceOnCompletion, parentObj);
                EditorGUI.indentLevel -= 1;
            }

            meterAdjustment.clearPreviousStatuses = UFEEditorGUILayout.Toggle("Clear Previous GOT", meterAdjustment.clearPreviousStatuses, parentObj);
        }

        public static void HitOptions(Hit hit, MoveInfo moveInfo, Rect position, int maxCastingFrame = -1, int totalFramesGlobal = -1)
        {
            if (maxCastingFrame >= 0)
            {
                EditorGUILayout.Space();
                UFEGUILayout.StyledMinMaxSlider("Active Frames", ref hit.activeFramesBegin, ref hit.activeFramesEnds, 0, maxCastingFrame, EditorGUI.indentLevel, position);
                hit.hitConfirmType = (HitConfirmType)UFEEditorGUILayout.EnumPopup("Hit Confirm Type:", hit.hitConfirmType, moveInfo);
            }
            else
            {
                hit.hitConfirmType = HitConfirmType.Hit;
            }


            // Hurt Boxes Toggle
            int amount = hit.hurtBoxes != null ? hit.hurtBoxes.Length : 0;
            hit.hurtBoxesToggle = UFEEditorGUILayout.Foldout(hit.hurtBoxesToggle, "Hurt Boxes (" + amount + ")", moveInfo);
            if (hit.hurtBoxesToggle)
            {
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                {
                    EditorGUI.indentLevel += 1;
                    if (amount > 0)
                    {
                        for (int y = 0; y < hit.hurtBoxes.Length; y++)
                        {
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                            {
                                if (maxCastingFrame >= 0)
                                {
                                    EditorGUILayout.BeginHorizontal();
                                    {
                                        if (moveInfo.animData.hitBoxDefinitionType == HitBoxDefinitionType.Custom && moveInfo.animData.customHitBoxDefinition != null)
                                        {
                                            string[] definitionsSelection = new string[moveInfo.animData.customHitBoxDefinition.customHitBoxes.Length];
                                            for (int k = 0; k < definitionsSelection.Length; k++)
                                            {
                                                definitionsSelection[k] = moveInfo.animData.customHitBoxDefinition.customHitBoxes[k].name;
                                            }
                                            hit.hurtBoxes[y].hitBoxDefinitionIndex = EditorGUILayout.Popup("Hitbox Reference:", hit.hurtBoxes[y].hitBoxDefinitionIndex, definitionsSelection);

                                            CustomHitBox selectedHitBoxDef = moveInfo.animData.customHitBoxDefinition.customHitBoxes[hit.hurtBoxes[y].hitBoxDefinitionIndex];
                                            int firstActive = totalFramesGlobal;
                                            int lastActive = -1;
                                            for (int e = 0; e < selectedHitBoxDef.activeFrames.Length; e++)
                                            {
                                                if (selectedHitBoxDef.activeFrames[e].active && e < firstActive) firstActive = e;
                                                if (selectedHitBoxDef.activeFrames[e].active && e > lastActive) lastActive = e;
                                            }
                                            hit.activeFramesBegin = firstActive;
                                            hit.activeFramesEnds = lastActive;
                                        }
                                        else
                                        {
                                            hit.hurtBoxes[y].bodyPart = (BodyPart)UFEEditorGUILayout.EnumPopup("Body Part:", hit.hurtBoxes[y].bodyPart, moveInfo);
                                        }
                                        if (GUILayout.Button("", "PaneOptions"))
                                        {
                                            UFEGUILayout.PaneOptions<HurtBox>(moveInfo, hit.hurtBoxes, hit.hurtBoxes[y], delegate (HurtBox[] newElement) { hit.hurtBoxes = newElement; });
                                        }
                                    }
                                    EditorGUILayout.EndHorizontal();

                                    hit.hurtBoxes[y].type = (HurtBoxType)UFEEditorGUILayout.EnumPopup("Type:", hit.hurtBoxes[y].type, moveInfo);
                                }
                                else
                                {
                                    EditorGUILayout.BeginHorizontal();
                                    {
                                        hit.hurtBoxes[y].shape = (HitBoxShape)UFEEditorGUILayout.EnumPopup("Shape:", hit.hurtBoxes[y].shape, moveInfo);
                                        if (GUILayout.Button("", "PaneOptions"))
                                        {
                                            UFEGUILayout.PaneOptions<HurtBox>(moveInfo, hit.hurtBoxes, hit.hurtBoxes[y], delegate (HurtBox[] newElement) { hit.hurtBoxes = newElement; });
                                        }
                                    }
                                    EditorGUILayout.EndHorizontal();
                                    hit.hurtBoxes[y].type = HurtBoxType.projectile;
                                }

                                if (maxCastingFrame == -1 || moveInfo.animData.hitBoxDefinitionType == HitBoxDefinitionType.AutoMap)
                                {
                                    if (maxCastingFrame >= 0)
                                        hit.hurtBoxes[y].shape = (HitBoxShape)UFEEditorGUILayout.EnumPopup("Shape:", hit.hurtBoxes[y].shape, moveInfo);

                                    if (moveInfo.gameplayType != GameplayType._2DFighter)
                                        hit.hurtBoxes[y].shape = HitBoxShape.circle;

                                    if (hit.hurtBoxes[y].shape == HitBoxShape.circle)
                                    {
                                        hit.hurtBoxes[y]._radius = UFEEditorGUILayout.Fix64Field("Radius:", (float)hit.hurtBoxes[y]._radius, moveInfo);

                                        if (moveInfo.gameplayType == GameplayType._2DFighter)
                                        {
                                            hit.hurtBoxes[y]._offSet = UFEEditorGUILayout.FPVector2Field("Off Set:", hit.hurtBoxes[y]._offSet, moveInfo);
                                            EditorGUI.indentLevel += 1;
                                            hit.hurtBoxes[y].invertOffSetRightSide = UFEEditorGUILayout.Toggle("Invert On Right Side", hit.hurtBoxes[y].invertOffSetRightSide, moveInfo);
                                            EditorGUI.indentLevel -= 1;
                                        }
                                        else
                                        {
                                            hit.hurtBoxes[y]._offSet = UFEEditorGUILayout.FPVectorField("Off Set:", hit.hurtBoxes[y]._offSet, moveInfo);
                                        }
                                    }
                                    else
                                    {
                                        hit.hurtBoxes[y]._rect = UFEEditorGUILayout.FPRectField("Rectangle:", hit.hurtBoxes[y]._rect, moveInfo);

                                        EditorGUI.indentLevel += 1;
                                        hit.hurtBoxes[y].useRenderBounds = UFEEditorGUILayout.Toggle("Use Render Bounds", hit.hurtBoxes[y].useRenderBounds, moveInfo);
                                        EditorGUI.indentLevel -= 1;
                                    }
                                }

                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                    }
                    if (UFEGUILayout.StyledButton("New Hurt Box", moveInfo))
                        hit.hurtBoxes = UFEGUILayout.AddElement<HurtBox>(hit.hurtBoxes, new HurtBox());

                    EditorGUI.indentLevel -= 1;
                }
                EditorGUILayout.EndVertical();
            }

            // Hit Conditions Toggle
            hit.hitConditionsToggle = UFEEditorGUILayout.Foldout(hit.hitConditionsToggle, "Opponent Collision Filters", moveInfo);
            if (hit.hitConditionsToggle)
            {
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                {
                    EditorGUIUtility.labelWidth = 240;
                    EditorGUI.indentLevel += 1;

                    UFEGUILayout.SubGroupTitle("Basic Filters");
                    hit.groundHit = UFEEditorGUILayout.Toggle("Standing", hit.groundHit, moveInfo);
                    hit.crouchingHit = UFEEditorGUILayout.Toggle("Crouching", hit.crouchingHit, moveInfo);
                    hit.airHit = UFEEditorGUILayout.Toggle("In the Air", hit.airHit, moveInfo);
                    hit.stunHit = UFEEditorGUILayout.Toggle("Stunned", hit.stunHit, moveInfo);
                    hit.downHit = UFEEditorGUILayout.Toggle("Down", hit.downHit, moveInfo);
                    if (maxCastingFrame == -1) hit.projectileHit = UFEEditorGUILayout.Toggle("Projectile", hit.projectileHit, moveInfo);

                    UFEGUILayout.SubGroupTitle("Advanced Filters");
                    PlayerConditionsGroup(hit.opponentConditions, moveInfo, position);

                    EditorGUI.indentLevel -= 1;
                    EditorGUIUtility.labelWidth = 180;

                    EditorGUILayout.Space();
                }
                EditorGUILayout.EndVertical();
            }

            EditorGUILayout.Space();

            if (hit.hitConfirmType == HitConfirmType.Hit)
            {
                hit.hitType = (HitType)UFEEditorGUILayout.EnumPopup("Hit Type:", hit.hitType, moveInfo);
                hit.hitStrength = (HitStrengh)UFEEditorGUILayout.EnumPopup("Hit Strength:", hit.hitStrength, moveInfo);
                hit.staggerHit = UFEEditorGUILayout.Toggle("Stagger Opponent", hit.staggerHit, moveInfo);
                hit.resetHitAnimations = UFEEditorGUILayout.Toggle("Reset Hit Animation", hit.resetHitAnimations, moveInfo);
                hit.armorBreaker = UFEEditorGUILayout.Toggle("Armor Breaker", hit.armorBreaker, moveInfo);
                hit.unblockable = UFEEditorGUILayout.Toggle("Unblockable", hit.unblockable, moveInfo);
                hit.forceStand = UFEEditorGUILayout.Toggle("Force Stand", hit.forceStand, moveInfo);
                hit.forceGrounded = UFEEditorGUILayout.Toggle("Force Grounded", hit.forceGrounded, moveInfo);
                hit.fixRotation = UFEEditorGUILayout.Toggle("Fix Rotation", hit.fixRotation, moveInfo);
                hit.allowMultiHit = UFEEditorGUILayout.Toggle("Allow Multi-Hit", hit.allowMultiHit, moveInfo);
                hit.continuousHit = UFEEditorGUILayout.Toggle("Continuous Hit", hit.continuousHit, moveInfo);
                if (hit.continuousHit)
                {
                    hit.spaceBetweenHits = (Sizes)UFEEditorGUILayout.EnumPopup("- Space Between Hits:", hit.spaceBetweenHits, moveInfo);
                    hit.totalHits = UFEEditorGUILayout.IntField("- Total Hits:", hit.totalHits, moveInfo);
                }

                EditorGUILayout.Space();

                // Meter Adjustments Toggle
                int totalAdjustments =
                    hit.meterAdjustmentsOnHit.Length +
                    hit.meterAdjustmentsOnBlock.Length +
                    hit.meterAdjustmentsOnParry.Length +
                    hit.meterAdjustmentsOnArmoredHit.Length;
                hit.meterAdjustmentsToggle = UFEEditorGUILayout.Foldout(hit.meterAdjustmentsToggle, "Meter Adjustments (" + totalAdjustments + ")", moveInfo);
                if (hit.meterAdjustmentsToggle)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    EditorGUI.indentLevel += 1;

                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                    {
                        EditorGUILayout.BeginHorizontal();
                        {
                            hit.onHitToggle = UFEEditorGUILayout.Foldout(hit.onHitToggle, "On Hit (" + hit.meterAdjustmentsOnHit.Length + ")", moveInfo);
                            if (GUILayout.Button("", "PaneOptions"))
                            {
                                UFEGUILayout.PaneOptions(moveInfo, hit.meterAdjustmentsOnHit,
                                    delegate (MeterAdjustment[] newElement)
                                    {
                                        hit.meterAdjustmentsOnHit = newElement;
                                    }
                                );
                            }
                        }
                        EditorGUILayout.EndHorizontal();
                        if (hit.onHitToggle)
                        {
                            EditorGUI.indentLevel += 1;
                            hit.meterAdjustmentsOnHit = MeterAdjustments(hit.meterAdjustmentsOnHit, hit, 0, moveInfo);
                            EditorGUI.indentLevel -= 1;
                        }
                    }
                    EditorGUILayout.EndVertical();

                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                    {
                        EditorGUILayout.BeginHorizontal();
                        {
                            hit.onBlockToggle = UFEEditorGUILayout.Foldout(hit.onBlockToggle, "On Block (" + hit.meterAdjustmentsOnBlock.Length + ")", moveInfo);
                            if (GUILayout.Button("", "PaneOptions"))
                            {
                                UFEGUILayout.PaneOptions(moveInfo, hit.meterAdjustmentsOnBlock,
                                    delegate (MeterAdjustment[] newElement)
                                    {
                                        hit.meterAdjustmentsOnBlock = newElement;
                                    }
                                );
                            }
                        }
                        EditorGUILayout.EndHorizontal();
                        if (hit.onBlockToggle)
                        {
                            EditorGUI.indentLevel += 1;
                            hit.meterAdjustmentsOnBlock = MeterAdjustments(hit.meterAdjustmentsOnBlock, hit, 1, moveInfo);
                            EditorGUI.indentLevel -= 1;
                        }
                    }
                    EditorGUILayout.EndVertical();

                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                    {
                        EditorGUILayout.BeginHorizontal();
                        {
                            hit.onParryToggle = UFEEditorGUILayout.Foldout(hit.onParryToggle, "On Parry (" + hit.meterAdjustmentsOnParry.Length + ")", moveInfo);
                            if (GUILayout.Button("", "PaneOptions"))
                            {
                                UFEGUILayout.PaneOptions(moveInfo, hit.meterAdjustmentsOnParry,
                                    delegate (MeterAdjustment[] newElement)
                                    {
                                        hit.meterAdjustmentsOnParry = newElement;
                                    }
                                );
                            }
                        }
                        EditorGUILayout.EndHorizontal();
                        if (hit.onParryToggle)
                        {
                            EditorGUI.indentLevel += 1;
                            hit.meterAdjustmentsOnParry = MeterAdjustments(hit.meterAdjustmentsOnParry, hit, 2, moveInfo);
                            EditorGUI.indentLevel -= 1;
                        }
                    }
                    EditorGUILayout.EndVertical();

                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                    {
                        EditorGUILayout.BeginHorizontal();
                        {
                            hit.onArmoredHitToggle = UFEEditorGUILayout.Foldout(hit.onArmoredHitToggle, "On Armored Hit (" + hit.meterAdjustmentsOnArmoredHit.Length + ")", moveInfo);
                            if (GUILayout.Button("", "PaneOptions"))
                            {
                                UFEGUILayout.PaneOptions(moveInfo, hit.meterAdjustmentsOnArmoredHit,
                                    delegate (MeterAdjustment[] newElement)
                                    {
                                        hit.meterAdjustmentsOnArmoredHit = newElement;
                                    }
                                );
                            }
                        }
                        EditorGUILayout.EndHorizontal();
                        if (hit.onArmoredHitToggle)
                        {
                            EditorGUI.indentLevel += 1;
                            hit.meterAdjustmentsOnArmoredHit = MeterAdjustments(hit.meterAdjustmentsOnArmoredHit, hit, 3, moveInfo);
                            EditorGUI.indentLevel -= 1;
                        }
                    }
                    EditorGUILayout.EndVertical();

                    EditorGUI.indentLevel -= 1;
                    EditorGUILayout.EndVertical();
                }

                // Hit Stun Toggle
                hit.hitStunOptionsToggle = UFEEditorGUILayout.Foldout(hit.hitStunOptionsToggle, "Hit Stun Options", moveInfo);
                if (hit.hitStunOptionsToggle)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;

                        hit.hitStunType = (HitStunType)UFEEditorGUILayout.EnumPopup("Hit Stun Type:", hit.hitStunType, moveInfo);
                        hit.resetPreviousHitStun = UFEEditorGUILayout.Toggle("Reset Hit Stun", hit.resetPreviousHitStun, moveInfo);
                        hit.resetCrumples = UFEEditorGUILayout.Toggle("Reset Crumples", hit.resetCrumples, moveInfo);

                        bool preSetValues = hit.hitType == HitType.MidKnockdown || hit.hitType == HitType.HighKnockdown || hit.hitType == HitType.Sweep;
                        if (preSetValues) hit.customStunValues = UFEEditorGUILayout.Toggle("Custom Stun Values", hit.customStunValues, moveInfo);
                        EditorGUI.BeginDisabledGroup(preSetValues && !hit.customStunValues);
                        {
                            if (hit.hitStunType == HitStunType.FrameAdvantage)
                            {
                                EditorGUILayout.LabelField("Frame Advantage on Hit:");
                                hit.frameAdvantageOnHit = UFEEditorGUILayout.IntSlider("", hit.frameAdvantageOnHit, -40, 120, moveInfo);
                            }
                            else
                            {
                                hit.hitStunOnHit = UFEEditorGUILayout.Fix64Field("Hit Stun on Hit:", (float)hit.hitStunOnHit, moveInfo);
                                if (hit.hitStunType == HitStunType.Frames) hit.hitStunOnHit = FPMath.Ceiling(hit.hitStunOnHit);
                            }
                        }
                        EditorGUI.EndDisabledGroup();

                        if (hit.hitStunType == HitStunType.FrameAdvantage)
                        {
                            EditorGUILayout.LabelField("Frame Advantage on Block:");
                            hit.frameAdvantageOnBlock = UFEEditorGUILayout.IntSlider("", hit.frameAdvantageOnBlock, -40, 120, moveInfo);
                        }
                        else
                        {
                            hit.hitStunOnBlock = UFEEditorGUILayout.Fix64Field("Hit Stun on Block:", (float)hit.hitStunOnBlock, moveInfo);
                            if (hit.hitStunType == HitStunType.Frames) hit.hitStunOnBlock = FPMath.Ceiling(hit.hitStunOnBlock);
                        }

                        EditorGUI.indentLevel -= 1;

                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();
                }

                // Force Toggle
                hit.forceOptionsToggle = UFEEditorGUILayout.Foldout(hit.forceOptionsToggle, "Force Options", moveInfo);
                if (hit.forceOptionsToggle)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 240;
                        hit.opponentForceToggle = UFEEditorGUILayout.Foldout(hit.opponentForceToggle, "Opponent", moveInfo);
                        if (hit.opponentForceToggle)
                        {
                            EditorGUI.indentLevel += 1;
                            EditorGUI.BeginDisabledGroup(hit.hitType == HitType.MidKnockdown || hit.hitType == HitType.HighKnockdown || hit.hitType == HitType.Sweep);
                            {
                                hit.resetPreviousHorizontalPush = UFEEditorGUILayout.Toggle("Reset X Forces", hit.resetPreviousHorizontalPush, moveInfo);
                                hit.resetPreviousVerticalPush = UFEEditorGUILayout.Toggle("Reset Y Forces", hit.resetPreviousVerticalPush, moveInfo);

                                if (moveInfo.gameplayType == GameplayType._2DFighter)
                                {
                                    hit.pushForce = UFEEditorGUILayout.FPVectorField("Applied Force", hit.pushForce, moveInfo);
                                }
                                else
                                {
                                    hit.resetPreviousSidewaysPush = UFEEditorGUILayout.Toggle("Reset Z Forces", hit.resetPreviousSidewaysPush, moveInfo);
                                    hit.pushForce = UFEEditorGUILayout.FPVectorField("Applied Force", hit.pushForce, moveInfo);
                                }

                                hit.applyDifferentAirForce = UFEEditorGUILayout.Toggle("Apply Different Air Force", hit.applyDifferentAirForce, moveInfo);
                                if (hit.applyDifferentAirForce)
                                {
                                    if (moveInfo.gameplayType == GameplayType._2DFighter)
                                    {
                                        hit.pushForceAir = UFEEditorGUILayout.FPVector2Field("Applied Force (Air)", hit.pushForceAir, moveInfo);
                                    }
                                    else
                                    {
                                        hit.pushForceAir = UFEEditorGUILayout.FPVectorField("Applied Force (Air)", hit.pushForceAir, moveInfo);
                                    }
                                }
                                hit.applyDifferentBlockForce = UFEEditorGUILayout.Toggle("Apply Different Block Force", hit.applyDifferentBlockForce, moveInfo);
                                if (hit.applyDifferentBlockForce)
                                {
                                    if (moveInfo.gameplayType == GameplayType._2DFighter)
                                    {
                                        hit.pushForceBlock = UFEEditorGUILayout.FPVector2Field("Applied Force (Block)", hit.pushForceBlock, moveInfo);
                                    }
                                    else
                                    {
                                        hit.pushForceBlock = UFEEditorGUILayout.FPVectorField("Applied Force (Block)", hit.pushForceBlock, moveInfo);
                                    }
                                }

                            }
                            EditorGUI.EndDisabledGroup();
                            EditorGUI.indentLevel -= 1;
                        }
                        hit.selfForceToggle = UFEEditorGUILayout.Foldout(hit.selfForceToggle, "Self", moveInfo);
                        if (hit.selfForceToggle)
                        {
                            EditorGUI.indentLevel += 1;
                            hit.resetPreviousHorizontal = UFEEditorGUILayout.Toggle("Reset X Forces", hit.resetPreviousHorizontal, moveInfo);
                            hit.resetPreviousVertical = UFEEditorGUILayout.Toggle("Reset Y Forces", hit.resetPreviousVertical, moveInfo);
                            if (moveInfo.gameplayType == GameplayType._2DFighter)
                            {
                                hit.appliedForce = UFEEditorGUILayout.FPVector2Field("Applied Force", hit.appliedForce, moveInfo);
                            }
                            else
                            {
                                hit.resetPreviousSideways = UFEEditorGUILayout.Toggle("Reset Z Forces", hit.resetPreviousSideways, moveInfo);
                                hit.appliedForce = UFEEditorGUILayout.FPVectorField("Applied Force", hit.appliedForce, moveInfo);
                            }

                            hit.applyDifferentSelfAirForce = UFEEditorGUILayout.Toggle("Apply Different Air Force", hit.applyDifferentSelfAirForce, moveInfo);
                            if (hit.applyDifferentSelfAirForce)
                            {
                                if (moveInfo.gameplayType == GameplayType._2DFighter)
                                {
                                    hit.appliedForceAir = UFEEditorGUILayout.FPVector2Field("Applied Force (Air)", hit.appliedForceAir, moveInfo);
                                }
                                else
                                {
                                    hit.appliedForceAir = UFEEditorGUILayout.FPVectorField("Applied Force (Air)", hit.appliedForceAir, moveInfo);
                                }
                            }
                            hit.applyDifferentSelfBlockForce = UFEEditorGUILayout.Toggle("Apply Different Block Force", hit.applyDifferentSelfBlockForce, moveInfo);
                            if (hit.applyDifferentSelfBlockForce)
                            {
                                if (moveInfo.gameplayType == GameplayType._2DFighter)
                                {
                                    hit.appliedForceBlock = UFEEditorGUILayout.FPVector2Field("Applied Force (Block)", hit.appliedForceBlock, moveInfo);
                                }
                                else
                                {
                                    hit.appliedForceBlock = UFEEditorGUILayout.FPVectorField("Applied Force (Block)", hit.appliedForceBlock, moveInfo);
                                }
                            }

                            EditorGUI.indentLevel -= 1;
                        }

                        EditorGUIUtility.labelWidth = 180;
                        EditorGUI.indentLevel -= 1;

                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();
                }

                // Stage Reactions
                hit.stageReactionsToggle = UFEEditorGUILayout.Foldout(hit.stageReactionsToggle, "Stage Reactions", moveInfo);
                if (hit.stageReactionsToggle)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 220;
                        hit.cornerPush = UFEEditorGUILayout.Toggle("Corner Push", hit.cornerPush, moveInfo);
                        hit.groundBounce = UFEEditorGUILayout.Toggle("Ground Bounce", hit.groundBounce, moveInfo);
                        if (hit.groundBounce)
                        {
                            hit.groundBounceToggle = UFEEditorGUILayout.Foldout(hit.groundBounceToggle, "Ground Bounce Options", moveInfo);
                            if (hit.groundBounceToggle)
                            {
                                EditorGUI.indentLevel += 1;
                                EditorGUIUtility.labelWidth = 240;
                                hit.groundBounceAddHitStun = UFEEditorGUILayout.Fix64Field("Additional Hit Stun:", (float)hit.groundBounceAddHitStun, moveInfo);
                                hit.overrideForcesOnGroundBounce = UFEEditorGUILayout.Toggle("Override Bounce Forces", hit.overrideForcesOnGroundBounce, moveInfo);
                                EditorGUI.BeginDisabledGroup(!hit.overrideForcesOnGroundBounce);
                                {
                                    hit.resetGroundBounceHorizontalPush = UFEEditorGUILayout.Toggle("Reset X Force", hit.resetGroundBounceHorizontalPush, moveInfo);
                                    hit.resetGroundBounceVerticalPush = UFEEditorGUILayout.Toggle("Reset Y Force", hit.resetGroundBounceVerticalPush, moveInfo);
                                    if (moveInfo.gameplayType == GameplayType._2DFighter)
                                    {
                                        hit.groundBouncePushForce = UFEEditorGUILayout.FPVector2Field("Applied Force", hit.groundBouncePushForce, moveInfo);
                                    }
                                    else
                                    {
                                        hit.groundBouncePushForce = UFEEditorGUILayout.FPVectorField("Applied Force", hit.groundBouncePushForce, moveInfo);
                                    }
                                }
                                EditorGUI.EndDisabledGroup();
                                EditorGUI.indentLevel -= 1;
                            }
                        }

                        hit.wallBounce = UFEEditorGUILayout.Toggle("Wall Bounce", hit.wallBounce, moveInfo);
                        if (hit.wallBounce)
                        {
                            hit.wallBounceToggle = UFEEditorGUILayout.Foldout(hit.wallBounceToggle, "Wall Bounce Options", moveInfo);
                            if (hit.wallBounceToggle)
                            {
                                EditorGUI.indentLevel += 1;
                                EditorGUIUtility.labelWidth = 240;
                                hit.wallBounceAddHitStun = UFEEditorGUILayout.Fix64Field("Additional Hit Stun:", (float)hit.wallBounceAddHitStun, moveInfo);
                                hit.wallBounceGroundedOnly = UFEEditorGUILayout.Toggle("Grounded Opponents Only", hit.wallBounceGroundedOnly, moveInfo);
                                hit.knockOutOnWallBounce = UFEEditorGUILayout.Toggle("Knockdown", hit.knockOutOnWallBounce, moveInfo);
                                hit.bounceOnCameraEdge = UFEEditorGUILayout.Toggle("Bounce on Camera Edge", hit.bounceOnCameraEdge, moveInfo);
                                hit.cameraEdgeOffSet = UFEEditorGUILayout.Fix64Field("Camera Edge Offset:", (float)hit.cameraEdgeOffSet, moveInfo);
                                hit.overrideForcesOnWallBounce = UFEEditorGUILayout.Toggle("Override Bounce Forces", hit.overrideForcesOnWallBounce, moveInfo);
                                EditorGUI.BeginDisabledGroup(!hit.overrideForcesOnWallBounce);
                                {
                                    hit.resetWallBounceHorizontalPush = UFEEditorGUILayout.Toggle("Reset X Force", hit.resetWallBounceHorizontalPush, moveInfo);
                                    hit.resetWallBounceVerticalPush = UFEEditorGUILayout.Toggle("Reset Y Force", hit.resetWallBounceVerticalPush, moveInfo);
                                    if (moveInfo.gameplayType == GameplayType._2DFighter)
                                    {
                                        hit.wallBouncePushForce = UFEEditorGUILayout.FPVector2Field("Applied Force", hit.wallBouncePushForce, moveInfo);
                                    }
                                    else
                                    {
                                        hit.wallBouncePushForce = UFEEditorGUILayout.FPVectorField("Applied Force", hit.wallBouncePushForce, moveInfo);
                                    }
                                }
                                EditorGUI.EndDisabledGroup();
                                EditorGUI.indentLevel -= 1;
                            }
                        };

                        EditorGUIUtility.labelWidth = 180;
                        EditorGUI.indentLevel -= 1;

                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();
                }

                // Pull In Toggle
                hit.pullInToggle = UFEEditorGUILayout.Foldout(hit.pullInToggle, "Pull In Options", moveInfo);
                if (hit.pullInToggle)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        UFEGUILayout.SubGroupTitle("Opponent Towards Self");
                        hit.pullEnemyIn.position = UFEEditorGUILayout.FPVectorField("Relative Position", hit.pullEnemyIn.position, moveInfo);
                        EditorGUI.BeginDisabledGroup(hit.pullEnemyIn.position == FPVector.zero);
                        {
                            hit.pullEnemyIn.speed = UFEEditorGUILayout.IntSlider("Moving Speed", hit.pullEnemyIn.speed, 1, 100, moveInfo);
                        }
                        EditorGUI.EndDisabledGroup();
                        EditorGUILayout.Space();

                        UFEGUILayout.SubGroupTitle("Self Towards Opponent");
                        hit.pullSelfIn.position = UFEEditorGUILayout.FPVectorField("Relative Position", hit.pullSelfIn.position, moveInfo);
                        EditorGUI.BeginDisabledGroup(hit.pullSelfIn.position == FPVector.zero);
                        {
                            hit.pullSelfIn.speed = UFEEditorGUILayout.IntSlider("Moving Speed", hit.pullSelfIn.speed, 1, 100, moveInfo);
                        }
                        EditorGUI.EndDisabledGroup();

                        EditorGUI.indentLevel -= 1;

                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();

                }

                // Override Events Toggle
                hit.overrideEventsToggle = UFEEditorGUILayout.Foldout(hit.overrideEventsToggle, "Override Events (On Hit)", moveInfo);
                if (hit.overrideEventsToggle)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 240;
                        hit.overrideHitEffects = UFEEditorGUILayout.Toggle("Override Hit Effects (Hit)", hit.overrideHitEffects, moveInfo);
                        EditorGUIUtility.labelWidth = 210;
                        if (hit.overrideHitEffects)
                        {
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                            {
                                EditorGUILayout.BeginHorizontal();
                                {
                                    hit.hitEffects.editorToggle = UFEEditorGUILayout.Foldout(hit.hitEffects.editorToggle, "Hit Effects", moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions(moveInfo, hit.hitEffects,
                                            delegate (HitTypeOptions newElement)
                                            {
                                                hit.hitEffects = newElement;
                                            }
                                        );
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                if (hit.hitEffects.editorToggle) HitEffectOptions("Hit Effects", hit.hitEffects, moveInfo);
                            }
                            EditorGUILayout.EndVertical();
                        }

                        EditorGUIUtility.labelWidth = 240;
                        hit.overrideHitEffectsBlock = UFEEditorGUILayout.Toggle("Override Hit Effects (Block)", hit.overrideHitEffectsBlock, moveInfo);
                        EditorGUIUtility.labelWidth = 210;
                        if (hit.overrideHitEffectsBlock)
                        {
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                            {
                                EditorGUILayout.BeginHorizontal();
                                {
                                    hit.hitEffectsBlock.editorToggle = UFEEditorGUILayout.Foldout(hit.hitEffectsBlock.editorToggle, "Hit Effects", moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions(moveInfo, hit.hitEffectsBlock,
                                            delegate (HitTypeOptions newElement)
                                            {
                                                hit.hitEffectsBlock = newElement;
                                            }
                                        );
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                if (hit.hitEffectsBlock.editorToggle) HitEffectOptions("Hit Effects", hit.hitEffectsBlock, moveInfo);
                            }
                            EditorGUILayout.EndVertical();
                        }

                        EditorGUIUtility.labelWidth = 240;
                        hit.overrideHitAnimation = UFEEditorGUILayout.Toggle("Override Hit Animation", hit.overrideHitAnimation, moveInfo);
                        EditorGUIUtility.labelWidth = 210;
                        if (hit.overrideHitAnimation)
                        {
                            hit.newHitAnimation = (BasicMoveReference)UFEEditorGUILayout.EnumPopup("- Hit Animation:", hit.newHitAnimation, moveInfo);
                            hit.onlyWhenGrounded = UFEEditorGUILayout.Toggle("- Only when grounded", hit.onlyWhenGrounded, moveInfo);
                            hit.forceKnockdown = UFEEditorGUILayout.Toggle("- Force Knockdown", hit.forceKnockdown, moveInfo);
                        }

                        EditorGUIUtility.labelWidth = 240;
                        hit.overrideEffectSpawnPoint = UFEEditorGUILayout.Toggle("Override Effect Spawn Point", hit.overrideEffectSpawnPoint, moveInfo);
                        EditorGUIUtility.labelWidth = 210;
                        if (hit.overrideEffectSpawnPoint) hit.spawnPoint = (HitEffectSpawnPoint)UFEEditorGUILayout.EnumPopup("- Spawn Point:", hit.spawnPoint, moveInfo);

                        EditorGUIUtility.labelWidth = 240;
                        hit.overrideHitAnimationBlend = UFEEditorGUILayout.Toggle("Override Hit Animation Blend-in", hit.overrideHitAnimationBlend, moveInfo);
                        EditorGUIUtility.labelWidth = 210;
                        if (hit.overrideHitAnimationBlend)
                            hit.newHitBlendingIn = UFEEditorGUILayout.Fix64Field("- Blending In:", (float)hit.newHitBlendingIn, moveInfo);

                        EditorGUIUtility.labelWidth = 240;
                        hit.overrideJuggleWeight = UFEEditorGUILayout.Toggle("Override Juggle Weight", hit.overrideJuggleWeight, moveInfo);
                        EditorGUIUtility.labelWidth = 210;
                        if (hit.overrideJuggleWeight)
                            hit.newJuggleWeight = UFEEditorGUILayout.Fix64Field("- New Weight:", (float)hit.newJuggleWeight, moveInfo);

                        EditorGUIUtility.labelWidth = 240;
                        hit.overrideBlockCondition = UFEEditorGUILayout.Toggle("Override Block Condition", hit.overrideBlockCondition, moveInfo);
                        EditorGUIUtility.labelWidth = 210;
                        if (hit.overrideBlockCondition)
                            hit.newBlockCondition = (BlockStateCondition)UFEEditorGUILayout.EnumPopup("- New Block Condition:", hit.newBlockCondition, moveInfo);

                        EditorGUIUtility.labelWidth = 240;
                        hit.overrideAirRecoveryType = UFEEditorGUILayout.Toggle("Override Air Recovery Type", hit.overrideAirRecoveryType, moveInfo);
                        EditorGUIUtility.labelWidth = 210;
                        if (hit.overrideAirRecoveryType)
                        {
                            hit.newAirRecoveryType = (AirRecoveryType)UFEEditorGUILayout.EnumPopup("- New Air Recovery Type:", hit.newAirRecoveryType, moveInfo);
                            if (hit.newAirRecoveryType == AirRecoveryType.CantMove)
                            {
                                hit.instantAirRecovery = UFEEditorGUILayout.Toggle("- Instant Air Recovery", hit.instantAirRecovery, moveInfo);
                            }
                        }

                        EditorGUIUtility.labelWidth = 240;
                        hit.overrideCameraSpeed = UFEEditorGUILayout.Toggle("Override Camera Speed", hit.overrideCameraSpeed, moveInfo);
                        EditorGUIUtility.labelWidth = 210;
                        if (hit.overrideCameraSpeed)
                        {
                            hit.newMovementSpeed = UFEEditorGUILayout.Fix64Field("- New Movement Speed:", (float)hit.newMovementSpeed, moveInfo);
                            hit.newRotationSpeed = UFEEditorGUILayout.Fix64Field("- New Rotation Speed:", (float)hit.newRotationSpeed, moveInfo);
                            hit.cameraSpeedDuration = UFEEditorGUILayout.Fix64Field("- Override Duration:", (float)hit.cameraSpeedDuration, moveInfo);
                        };

                        EditorGUIUtility.labelWidth = 240;
                        hit.showTextAlert = UFEEditorGUILayout.Toggle("Display Text Alert (Hit)", hit.showTextAlert, moveInfo);
                        EditorGUIUtility.labelWidth = 210;
                        if (hit.showTextAlert)
                        {
                            hit.newTextAlert = UFEEditorGUILayout.TextField("- Text Alert:", hit.newTextAlert, moveInfo);
                            hit.inhibitInCombos = UFEEditorGUILayout.Toggle("- Inhibit during combos", hit.inhibitInCombos, moveInfo);
                        }

                        EditorGUIUtility.labelWidth = 180;
                        EditorGUI.indentLevel -= 1;

                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();
                }

            }
            else if (hit.hitConfirmType == HitConfirmType.Throw)
            {
                hit.throwMove = (MoveInfo)UFEEditorGUILayout.ObjectField("Throw Move Confirm:", hit.throwMove, typeof(MoveInfo), moveInfo);
                EditorGUILayout.BeginHorizontal();
                {
                    EditorGUILayout.Space();
                    if (GUILayout.Button("Open Move", new GUILayoutOption[] { GUILayout.ExpandWidth(true), GUILayout.Width(250) }))
                    {
                        MoveEditorWindow.sentMoveInfo = hit.throwMove;
                        MoveEditorWindow.Initialize();
                    }
                    EditorGUILayout.Space();
                }
                EditorGUILayout.EndHorizontal();

                EditorGUILayout.Space();

                hit.techable = UFEEditorGUILayout.Toggle("Techable", hit.techable, moveInfo);
                if (hit.techable)
                {
                    hit.techMove = (MoveInfo)UFEEditorGUILayout.ObjectField("Tech Move:", hit.techMove, typeof(MoveInfo), moveInfo);
                    EditorGUILayout.BeginHorizontal();
                    {
                        EditorGUILayout.Space();
                        if (GUILayout.Button("Open Move", new GUILayoutOption[] { GUILayout.ExpandWidth(true), GUILayout.Width(250) }))
                        {
                            MoveEditorWindow.sentMoveInfo = hit.techMove;
                            MoveEditorWindow.Initialize();
                        }
                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndHorizontal();
                }
            }
        }

        public static void LifeAdjustment(MeterAdjustment meterAdjustment, bool isDamage, bool isHit, object parentObj)
        {
            string label = isDamage ? "Damage" : "Heal";
            string otAcron = isDamage ? "DOT" : "HOT";

            meterAdjustment.targetCharacter = (TargetCharacter)UFEEditorGUILayout.EnumPopup("Target Character:", meterAdjustment.targetCharacter, parentObj);
            meterAdjustment.deltaValueType = (DeltaValueType)UFEEditorGUILayout.EnumPopup("Delta Value Type:", meterAdjustment.deltaValueType, parentObj);

            if (!isHit)
            {
                meterAdjustment.deltaAdjustment = FPMath.Max(0, UFEEditorGUILayout.Fix64Field(label + " Value:", meterAdjustment.deltaAdjustment, parentObj));
            }
            else
            {
                meterAdjustment.deltaAdjustment = FPMath.Max(0, UFEEditorGUILayout.Fix64Field(label + " On Impact:", meterAdjustment.deltaAdjustment, parentObj));
            }

            if (isDamage)
            {
                bool drainLife = meterAdjustment.meterStatus.meterFlowDirection == MeterFlowDirection.Drain;
                drainLife = UFEEditorGUILayout.Toggle("Damage Over Time (DOT)", drainLife, parentObj);
                if (drainLife)
                    meterAdjustment.meterStatus.meterFlowDirection = MeterFlowDirection.Drain;
                else
                    meterAdjustment.meterStatus.meterFlowDirection = MeterFlowDirection.None;

            }
            else
            {
                bool fillLife = meterAdjustment.meterStatus.meterFlowDirection == MeterFlowDirection.Fill;
                fillLife = UFEEditorGUILayout.Toggle("Heal Over Time (HOT)", fillLife, parentObj);
                if (fillLife)
                    meterAdjustment.meterStatus.meterFlowDirection = MeterFlowDirection.Fill;
                else
                    meterAdjustment.meterStatus.meterFlowDirection = MeterFlowDirection.None;
            }

            // Conditions for Fill and Drain
            if (meterAdjustment.meterStatus.meterFlowDirection == MeterFlowDirection.Fill ||
                meterAdjustment.meterStatus.meterFlowDirection == MeterFlowDirection.Drain)
            {
                meterAdjustment.meterStatus.actionDelay = FPMath.Max(0, UFEEditorGUILayout.Fix64Field("- " + meterAdjustment.meterStatus.meterFlowDirection.ToString() + " Delay:", meterAdjustment.meterStatus.actionDelay, parentObj));
                meterAdjustment.meterStatus.totalFlow = FPMath.Max(0, UFEEditorGUILayout.Fix64Field("- Total " + meterAdjustment.meterStatus.meterFlowDirection.ToString() + ":", meterAdjustment.meterStatus.totalFlow, parentObj));
                meterAdjustment.meterStatus.flowDuration = FPMath.Max(0, UFEEditorGUILayout.Fix64Field("- Duration (seconds):", meterAdjustment.meterStatus.flowDuration, parentObj));
                meterAdjustment.meterStatus.inhibitUpdate = UFEEditorGUILayout.Toggle("- Inhibit Other Sources", meterAdjustment.meterStatus.inhibitUpdate, parentObj);
                meterAdjustment.meterStatus.stack = UFEEditorGUILayout.Toggle("- Stack " + otAcron, meterAdjustment.meterStatus.stack, parentObj);

                EditorGUILayout.LabelField("- On Completion:");
                EditorGUI.indentLevel += 1;
                meterAdjustment.meterStatus.castMoveOnCompletion = (MoveInfo)UFEEditorGUILayout.ObjectField("- Cast Move:", meterAdjustment.meterStatus.castMoveOnCompletion, typeof(MoveInfo), parentObj);
                meterAdjustment.meterStatus.castStanceOnCompletion = UFEEditorGUILayout.Toggle("- Change Stance", meterAdjustment.meterStatus.castStanceOnCompletion, parentObj);
                if (meterAdjustment.meterStatus.castStanceOnCompletion)
                    meterAdjustment.meterStatus.newStanceOnCompletion = (CombatStances)UFEEditorGUILayout.EnumPopup("- New Stance:", meterAdjustment.meterStatus.newStanceOnCompletion, parentObj);
                EditorGUI.indentLevel -= 1;
            }

            meterAdjustment.clearPreviousStatuses = UFEEditorGUILayout.Toggle("Clear Previous " + otAcron, meterAdjustment.clearPreviousStatuses, parentObj);

            if (isDamage)
            {
                string damageLabel = !isHit ? "Damage" : "Hit";
                meterAdjustment.doesntKill = UFEEditorGUILayout.Toggle(damageLabel + " Doesn't Kill", meterAdjustment.doesntKill, parentObj);

                if (isHit)
                {
                    meterAdjustment.damageScaling = UFEEditorGUILayout.Toggle("Damage Scaling", meterAdjustment.damageScaling, parentObj);
                    if (meterAdjustment.damageScaling)
                        meterAdjustment.minDamage = UFEEditorGUILayout.Fix64Field("- Min. Scaled Damage:", meterAdjustment.minDamage, parentObj);
                }
            }
        }

        public static void MeterAdjustment(MeterAdjustment meterAdjustment, bool isHit, object parentObj)
        {
            if (meterAdjustment.targetMeter == TargetMeter.Gauge)
            {
                GaugeAdjustment(meterAdjustment, parentObj);
            }
            else
            {
                meterAdjustment.lifeAdjustmentType = (LifeAdjustmentType)UFEEditorGUILayout.EnumPopup("Life Adjustment Type:", meterAdjustment.lifeAdjustmentType, parentObj);

                if (meterAdjustment.lifeAdjustmentType == LifeAdjustmentType.Damage)
                    LifeAdjustment(meterAdjustment, true, isHit, parentObj);
                else if (meterAdjustment.lifeAdjustmentType == LifeAdjustmentType.Heal)
                    LifeAdjustment(meterAdjustment, false, isHit, parentObj);
            }
        }

        public static MeterAdjustment[] MeterAdjustments(MeterAdjustment[] meterAdjustments, Hit hit, int meterType, MoveInfo moveInfo)
        {
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
            for (int i = 0; i < meterAdjustments.Length; i++)
            {
                EditorGUILayout.Space();
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                {
                    EditorGUILayout.Space();

                    EditorGUIUtility.labelWidth = 240;

                    EditorGUILayout.BeginHorizontal();
                    {
                        meterAdjustments[i].targetMeter = (TargetMeter)UFEEditorGUILayout.EnumPopup("Target Meter:", meterAdjustments[i].targetMeter, moveInfo);
                        if (GUILayout.Button("", "PaneOptions"))
                        {
                            UFEGUILayout.PaneOptions<MeterAdjustment>(moveInfo, meterAdjustments, meterAdjustments[i], delegate (MeterAdjustment[] newElement)
                            {
                                if (meterType == 0) hit.meterAdjustmentsOnHit = newElement;
                                else if (meterType == 1) hit.meterAdjustmentsOnBlock = newElement;
                                else if (meterType == 2) hit.meterAdjustmentsOnParry = newElement;
                                else if (meterType == 3) hit.meterAdjustmentsOnArmoredHit = newElement;
                            });
                        }
                    }
                    EditorGUILayout.EndHorizontal();
                    EditorGUILayout.Space();

                    MeterAdjustment(meterAdjustments[i], true, moveInfo);

                    EditorGUILayout.Space();
                    EditorGUIUtility.labelWidth = 180;
                }
                EditorGUILayout.EndVertical();
            }
            if (UFEGUILayout.StyledButton("New Meter Adjustment", moveInfo))
                meterAdjustments = UFEGUILayout.AddElement<MeterAdjustment>(meterAdjustments, new MeterAdjustment());

            EditorGUILayout.Space();
            EditorGUILayout.EndVertical();

            return meterAdjustments;
        }

        public static MeterInfo MeterSettings(MeterInfo meterSettings, string meterType, object parentObj)
        {
            meterSettings.meterState = (MeterStates)UFEEditorGUILayout.EnumPopup(meterType + " Default Status:", meterSettings.meterState, parentObj);

            // Combine conditions for Refill, Fill, and Drain
            if (meterSettings.meterState == MeterStates.Refill ||
                meterSettings.meterState == MeterStates.Fill ||
                meterSettings.meterState == MeterStates.Drain)
            {
                meterSettings.actionDelay = FPMath.Max(0, UFEEditorGUILayout.Fix64Field(meterSettings.meterState.ToString() + " Delay (seconds)", meterSettings.actionDelay, parentObj));

                // Conditions for Fill and Drain
                if (meterSettings.meterState == MeterStates.Fill ||
                    meterSettings.meterState == MeterStates.Drain)
                {
                    meterSettings.flowSpeed = FPMath.Max(0, UFEEditorGUILayout.Fix64Field(meterSettings.meterState.ToString() + " Per Second", (float)meterSettings.flowSpeed, parentObj));
                }
            }

            // Condition for non-Infinite states
            if (meterSettings.meterState != MeterStates.Infinite)
            {
                meterSettings.minPercentage = UFEEditorGUILayout.Slider(meterType + " Min Value (%):", (float)meterSettings.minPercentage, 0, 100, parentObj);
                meterSettings.maxPercentage = UFEEditorGUILayout.Slider(meterType + " Max Value (%):", (float)meterSettings.maxPercentage, 0, 100, parentObj);
            }
            else
            {
                meterSettings.actionDelay = 0;
            }

            return meterSettings;
        }
    }
}
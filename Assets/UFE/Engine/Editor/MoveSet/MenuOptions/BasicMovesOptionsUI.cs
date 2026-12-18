using System;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class BasicMovesOptionsUI
    {
        public static void Edit(
            ref bool basicMovesToggle,
            ref bool enabledBasicMovesToggle,
            MoveSetInfo moveSetInfo
        )
        {
            // Basic Moves Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    basicMovesToggle = UFEEditorGUILayout.Foldout(basicMovesToggle, "Basic Moves", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveSetInfo, moveSetInfo.basicMoves,
                            delegate (BasicMoves newElement)
                            {
                                moveSetInfo.basicMoves = newElement;
                            },
                            "moveset:basicmoves"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();
                if (basicMovesToggle)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        EditorGUILayout.Space();

                        enabledBasicMovesToggle = UFEEditorGUILayout.Foldout(enabledBasicMovesToggle, "Enabled Moves", null);
                        if (enabledBasicMovesToggle)
                        {
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                            {
                                EditorGUIUtility.labelWidth = 180;
                                EditorGUI.indentLevel += 1;
                                EditorGUILayout.Space();
                                moveSetInfo.basicMoves.moveEnabled = UFEEditorGUILayout.Toggle("Move", moveSetInfo.basicMoves.moveEnabled, moveSetInfo);
                                moveSetInfo.basicMoves.jumpEnabled = UFEEditorGUILayout.Toggle("Jump", moveSetInfo.basicMoves.jumpEnabled, moveSetInfo);
                                moveSetInfo.basicMoves.crouchEnabled = UFEEditorGUILayout.Toggle("Crouch", moveSetInfo.basicMoves.crouchEnabled, moveSetInfo);
                                moveSetInfo.basicMoves.blockEnabled = UFEEditorGUILayout.Toggle("Block", moveSetInfo.basicMoves.blockEnabled, moveSetInfo);
                                moveSetInfo.basicMoves.parryEnabled = UFEEditorGUILayout.Toggle("Parry", moveSetInfo.basicMoves.parryEnabled, moveSetInfo);
                                EditorGUILayout.Space();
                                EditorGUI.indentLevel -= 1;
                                EditorGUIUtility.labelWidth = 150;
                            }
                            EditorGUILayout.EndVertical();
                        }
                        EditorGUILayout.Space();

                        UFEGUILayout.SubGroupTitle("Standard Animations");
                        BasicMoveBlock("Idle (*)", moveSetInfo.basicMoves.idle, WrapMode.Loop, false, true, false, false, false, moveSetInfo);
                        EditorGUI.BeginDisabledGroup(!moveSetInfo.basicMoves.moveEnabled);
                        {
                            BasicMoveBlock("Move Forward (*)", moveSetInfo.basicMoves.moveForward, WrapMode.Loop, false, true, false, false, false, moveSetInfo);
                            BasicMoveBlock("Move Back (*)", moveSetInfo.basicMoves.moveBack, WrapMode.Loop, false, true, false, false, false, moveSetInfo);
#if !UFE_LITE && !UFE_BASIC
                            if (moveSetInfo.gameplayType == GameplayType._3DFighter)
                                BasicMoveBlock("(3D) Move Sideways (*)", moveSetInfo.basicMoves.moveSideways, WrapMode.Loop, false, true, false, false, false, moveSetInfo);
#endif
                        }
                        EditorGUI.EndDisabledGroup();
                        EditorGUI.BeginDisabledGroup(!moveSetInfo.basicMoves.crouchEnabled);
                        {
                            BasicMoveBlock("Crouching (*)", moveSetInfo.basicMoves.crouching, WrapMode.Loop, false, true, false, false, false, moveSetInfo);
                        }
                        EditorGUI.EndDisabledGroup();
                        EditorGUILayout.Space();

                        if (moveSetInfo.basicMoves.jumpEnabled)
                        {
                            UFEGUILayout.SubGroupTitle("Jump Animations");
                            BasicMoveBlock("Take Off", moveSetInfo.basicMoves.takeOff, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                            BasicMoveBlock("Jump Straight (*)", moveSetInfo.basicMoves.jumpStraight, WrapMode.ClampForever, true, true, false, false, false, moveSetInfo);
                            BasicMoveBlock("Jump Back", moveSetInfo.basicMoves.jumpBack, WrapMode.ClampForever, true, true, false, false, false, moveSetInfo);
                            BasicMoveBlock("Jump Forward", moveSetInfo.basicMoves.jumpForward, WrapMode.ClampForever, true, true, false, false, false, moveSetInfo);
                            EditorGUILayout.Space();

                            UFEGUILayout.SubGroupTitle("Fall Animations");
                            BasicMoveBlock("Fall Straight (*)", moveSetInfo.basicMoves.fallStraight, WrapMode.ClampForever, true, true, false, false, false, moveSetInfo);
                            BasicMoveBlock("Fall Back", moveSetInfo.basicMoves.fallBack, WrapMode.ClampForever, true, true, false, false, false, moveSetInfo);
                            BasicMoveBlock("Fall Forward", moveSetInfo.basicMoves.fallForward, WrapMode.ClampForever, true, true, false, false, false, moveSetInfo);
                            BasicMoveBlock("Landing", moveSetInfo.basicMoves.landing, WrapMode.Once, true, true, false, false, false, moveSetInfo);
                            EditorGUILayout.Space();
                        };

                        if (moveSetInfo.basicMoves.blockEnabled)
                        {
                            UFEGUILayout.SubGroupTitle("Block Animations");
                            BasicMoveBlock("Standing Pose", moveSetInfo.basicMoves.blockingHighPose, WrapMode.ClampForever, false, true, false, false, false, moveSetInfo);
                            BasicMoveBlock("Standing High Hit", moveSetInfo.basicMoves.blockingHighHit, WrapMode.Once, true, true, true, false, false, moveSetInfo);
                            BasicMoveBlock("Standing Low Hit", moveSetInfo.basicMoves.blockingLowHit, WrapMode.Once, true, true, true, false, false, moveSetInfo);
                            BasicMoveBlock("Crouching Pose", moveSetInfo.basicMoves.blockingCrouchingPose, WrapMode.ClampForever, false, true, false, false, false, moveSetInfo);
                            BasicMoveBlock("Crouching Hit", moveSetInfo.basicMoves.blockingCrouchingHit, WrapMode.Once, true, true, true, false, false, moveSetInfo);
                            BasicMoveBlock("Air Pose", moveSetInfo.basicMoves.blockingAirPose, WrapMode.ClampForever, false, true, false, false, false, moveSetInfo);
                            BasicMoveBlock("Air Hit", moveSetInfo.basicMoves.blockingAirHit, WrapMode.Once, true, true, true, false, false, moveSetInfo);
                            EditorGUILayout.Space();
                        };

                        if (moveSetInfo.basicMoves.parryEnabled)
                        {
                            UFEGUILayout.SubGroupTitle("Parry Animations");
                            BasicMoveBlock("Standing High Hit", moveSetInfo.basicMoves.parryHigh, WrapMode.Once, true, true, false, false, false, moveSetInfo);
                            BasicMoveBlock("Standing Low Hit", moveSetInfo.basicMoves.parryLow, WrapMode.Once, true, true, false, false, false, moveSetInfo);
                            BasicMoveBlock("Crouching Hit", moveSetInfo.basicMoves.parryCrouching, WrapMode.Once, true, true, false, false, false, moveSetInfo);
                            BasicMoveBlock("Air Hit", moveSetInfo.basicMoves.parryAir, WrapMode.Once, true, true, false, false, false, moveSetInfo);
                            EditorGUILayout.Space();
                        };

                        UFEGUILayout.SubGroupTitle("Hit Reactions");
                        BasicMoveBlock("Standing High Hit (*)", moveSetInfo.basicMoves.getHitHigh, WrapMode.Once, true, true, true, true, false, moveSetInfo);
                        BasicMoveBlock("Standing Low Hit", moveSetInfo.basicMoves.getHitLow, WrapMode.Once, true, true, true, true, false, moveSetInfo);
                        BasicMoveBlock("Standing Right Hit", moveSetInfo.basicMoves.getHitStandingRight, WrapMode.Once, true, true, true, true, false, moveSetInfo);
                        BasicMoveBlock("Standing Left Hit", moveSetInfo.basicMoves.getHitStandingLeft, WrapMode.Once, true, true, true, true, false, moveSetInfo);
                        EditorGUI.BeginDisabledGroup(!moveSetInfo.basicMoves.crouchEnabled);
                        {
                            BasicMoveBlock("Crouching Hit (*)", moveSetInfo.basicMoves.getHitCrouching, WrapMode.Once, true, true, true, true, false, moveSetInfo);
                        }
                        EditorGUI.EndDisabledGroup();
                        BasicMoveBlock("Air Juggle [Launcher]", moveSetInfo.basicMoves.getHitAir, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("Knock Back [Knockdown]", moveSetInfo.basicMoves.getHitKnockBack, WrapMode.ClampForever, true, true, false, true, true, moveSetInfo);
                        BasicMoveBlock("Standing High Hit [Knockdown]", moveSetInfo.basicMoves.getHitHighKnockdown, WrapMode.ClampForever, false, true, false, true, true, moveSetInfo);
                        BasicMoveBlock("Standing Mid Hit [Knockdown]", moveSetInfo.basicMoves.getHitMidKnockdown, WrapMode.ClampForever, false, true, false, true, true, moveSetInfo);
                        BasicMoveBlock("Sweep [Knockdown]", moveSetInfo.basicMoves.getHitSweep, WrapMode.ClampForever, false, true, false, true, true, moveSetInfo);
                        BasicMoveBlock("Crumple [Knockdown]", moveSetInfo.basicMoves.getHitCrumple, WrapMode.ClampForever, true, true, false, true, true, moveSetInfo);
                        BasicMoveBlock("Dizzy", moveSetInfo.basicMoves.standUpDizzy, WrapMode.Loop, true, true, false, true, false, moveSetInfo);
                        EditorGUILayout.Space();

                        UFEGUILayout.SubGroupTitle("Stage Reactions");
                        BasicMoveBlock("Ground Bounce [Launcher]", moveSetInfo.basicMoves.groundBounce, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("Standing Wall Bounce", moveSetInfo.basicMoves.standingWallBounce, WrapMode.ClampForever, false, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("Standing Wall Bounce [Knockdown]", moveSetInfo.basicMoves.standingWallBounceKnockdown, WrapMode.ClampForever, false, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("Air Wall Bounce [Knockdown]", moveSetInfo.basicMoves.airWallBounce, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        EditorGUILayout.Space();

                        UFEGUILayout.SubGroupTitle("Fall Down Reactions");
                        BasicMoveBlock("Default (*)", moveSetInfo.basicMoves.fallDown, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("From Air Juggle [Knockdown]", moveSetInfo.basicMoves.fallingFromAirHit, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("From Ground Bounce [Knockdown]", moveSetInfo.basicMoves.fallingFromGroundBounce, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("From Standing (Defeat) [Knockdown]", moveSetInfo.basicMoves.fallingFromStanding, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("Air Recovery", moveSetInfo.basicMoves.airRecovery, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        EditorGUILayout.Space();

                        UFEGUILayout.SubGroupTitle("Stand Up Animations");
                        BasicMoveBlock("Default (*)", moveSetInfo.basicMoves.standUp, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("From Air Juggle", moveSetInfo.basicMoves.standUpFromAirHit, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("From Knock Back", moveSetInfo.basicMoves.standUpFromKnockBack, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("From Standing High Hit", moveSetInfo.basicMoves.standUpFromStandingHighHit, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("From Standing Mid Hit", moveSetInfo.basicMoves.standUpFromStandingMidHit, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("From Sweep", moveSetInfo.basicMoves.standUpFromSweep, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("From Crumple", moveSetInfo.basicMoves.standUpFromCrumple, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("From Standing Wall Bounce", moveSetInfo.basicMoves.standUpFromStandingWallBounce, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("From Air Wall Bounce", moveSetInfo.basicMoves.standUpFromAirWallBounce, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);
                        BasicMoveBlock("From Ground Bounce", moveSetInfo.basicMoves.standUpFromGroundBounce, WrapMode.ClampForever, true, true, false, true, false, moveSetInfo);

                        UFEGUILayout.SubGroupTitle("Intro/End Animations");
                        BasicMoveBlock("Match Start Intro", moveSetInfo.basicMoves.intro, WrapMode.ClampForever, false, false, false, false, false, moveSetInfo);
                        BasicMoveBlock("Round Won", moveSetInfo.basicMoves.roundWon, WrapMode.ClampForever, false, false, false, false, false, moveSetInfo);
                        BasicMoveBlock("Time Out (Lost)", moveSetInfo.basicMoves.timeOut, WrapMode.ClampForever, false, false, false, false, false, moveSetInfo);
                        BasicMoveBlock("Game Won", moveSetInfo.basicMoves.gameWon, WrapMode.ClampForever, false, false, false, false, false, moveSetInfo);

                        EditorGUILayout.Space();

                        GUILayout.Label("* Required", "MiniBoldLabel");

                        EditorGUI.indentLevel -= 1;
                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }

        private static void BasicMoveBlock(string label, BasicMoveInfo basicMove, WrapMode wrapMode, bool autoSpeed, bool hasSound, bool hasHitStrength, bool invincible, bool loops, MoveSetInfo moveSetInfo)
        {
            EditorGUILayout.BeginHorizontal();
            basicMove.editorToggle = UFEEditorGUILayout.Foldout(basicMove.editorToggle, label, moveSetInfo);

            Color defaultColor = GUI.color;
            string requiredText = "";
            bool required = label.IndexOf("*") != -1;
            if (required)
            {
                if (basicMove.animData[0].clip == null)
                {
                    GUI.color = Color.red;
                    requiredText = " (Missing)";
                }
            }

            GUILayout.FlexibleSpace();
            EditorGUILayout.LabelField(requiredText, GUILayout.MaxWidth(80));

            if (required)
            {
                GUI.color = defaultColor;
            }
            EditorGUILayout.EndHorizontal();

            //GUIStyle foldoutStyle;
            //foldoutStyle = new GUIStyle(EditorStyles.foldout);
            //foldoutStyle.normal.textColor = Color.cyan;
            //basicMove.editorToggle = EditorGUI.Foldout(EditorGUILayout.GetControlRect(), basicMove.editorToggle, label, true, foldoutStyle);

            if (basicMove.editorToggle)
            {
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                {
                    EditorGUILayout.Space();
                    EditorGUI.indentLevel += 1;
                    EditorGUIUtility.labelWidth = 180;

                    if (label != "Idle (*)")
                    {
                        basicMove.useMoveFile = UFEEditorGUILayout.Toggle("Use Move File", basicMove.useMoveFile, moveSetInfo);
                    }
                    else
                    {
                        basicMove.useMoveFile = false;
                    }

                    if (basicMove.useMoveFile)
                    {
                        basicMove.moveInfo = (MoveInfo)UFEEditorGUILayout.ObjectField("Move:", basicMove.moveInfo, typeof(MoveInfo), moveSetInfo);
                    }
                    else
                    {
                        if (hasHitStrength)
                        {
                            // UFE 2.0.3 update
                            if (basicMove.animData.Length <= 8)
                            {
                                Array.Resize(ref basicMove.animData, 9);
                                basicMove.animData[6] = new SerializedAnimationData();
                                basicMove.animData[7] = new SerializedAnimationData();
                                basicMove.animData[8] = new SerializedAnimationData();
                            }

                            AnimationFieldBlock(basicMove.animData[0], "Weak Hit", moveSetInfo, label.IndexOf("*") != -1);
                            AnimationFieldBlock(basicMove.animData[1], "Medium Hit", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[2], "Heavy Hit", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[3], "Custom 1 Hit", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[4], "Custom 2 Hit", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[5], "Custom 3 Hit", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[6], "Custom 4 Hit", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[7], "Custom 5 Hit", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[8], "Custom 6 Hit", moveSetInfo);

                        }
                        else if (label == "Idle (*)")
                        {
                            AnimationFieldBlock(basicMove.animData[0], "Default", moveSetInfo, true);
                            AnimationFieldBlock(basicMove.animData[1], "AFK 1", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[2], "AFK 2", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[3], "AFK 3", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[4], "AFK 4", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[5], "AFK 5", moveSetInfo);
                            basicMove._restingClipInterval = UFEEditorGUILayout.Fix64Field("Resting Interval:", (float)basicMove._restingClipInterval, moveSetInfo);

                        }
                        else if (label == "Stand Up (*)")
                        {
                            AnimationFieldBlock(basicMove.animData[0], "Default", moveSetInfo, true);
                            AnimationFieldBlock(basicMove.animData[1], "High Knockdown", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[2], "Low Knockdown", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[3], "Sweep", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[4], "Crumple", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[5], "Wall Bounce", moveSetInfo);

                        }
                        else if (label == "Crouching (*)")
                        {
                            AnimationFieldBlock(basicMove.animData[0], "Crouched", moveSetInfo, true);
                            AnimationFieldBlock(basicMove.animData[1], "Crouching Down", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[2], "Standing Up", moveSetInfo);
                        }
                        else if (label.IndexOf("[Knockdown]") != -1)
                        {
                            AnimationFieldBlock(basicMove.animData[0], "Fall Clip", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[1], "Down Clip", moveSetInfo);
                            basicMove.loopDownClip = UFEEditorGUILayout.Toggle("Loop Down Clip", basicMove.loopDownClip, moveSetInfo);
                        }
                        else if (loops)
                        {
                            AnimationFieldBlock(basicMove.animData[1], "Transition", moveSetInfo);
                            AnimationFieldBlock(basicMove.animData[0], "Animation", moveSetInfo, true);
                        }
                        else
                        {
                            AnimationFieldBlock(basicMove.animData[0], "Animation", moveSetInfo, label.IndexOf("*") != -1);
                        }

                        if (autoSpeed)
                        {
                            basicMove.autoSpeed = UFEEditorGUILayout.Toggle("Auto Speed", basicMove.autoSpeed, moveSetInfo);
                        }
                        else
                        {
                            basicMove.autoSpeed = false;
                        }

                        if (basicMove.autoSpeed)
                        {
                            EditorGUI.BeginDisabledGroup(true);
                            UFEEditorGUILayout.TextField("Animation Speed:", basicMove._animationSpeed.ToString(), moveSetInfo);
                            EditorGUI.EndDisabledGroup();
                        }
                        else
                        {
                            basicMove._animationSpeed = UFEEditorGUILayout.Fix64Field("Animation Speed:", (float)basicMove._animationSpeed, moveSetInfo);
                        }

                        EditorGUILayout.BeginHorizontal();
                        {
                            basicMove.wrapMode = (WrapMode)UFEEditorGUILayout.EnumPopup("Wrap Mode:", basicMove.wrapMode, moveSetInfo);
                            if (basicMove.wrapMode == WrapMode.Default) basicMove.wrapMode = wrapMode;
                            if (GUILayout.Button("Default", "minibutton", GUILayout.Width(60))) basicMove.wrapMode = wrapMode;

                        }
                        EditorGUILayout.EndHorizontal();

                        EditorGUILayout.Space();
                        GUILayout.Box("", GUILayout.ExpandWidth(true), GUILayout.Height(1));
                        EditorGUILayout.Space();

                        basicMove.overrideBlendingIn = UFEEditorGUILayout.Toggle("Override Blending (In)", basicMove.overrideBlendingIn, moveSetInfo);
                        if (basicMove.overrideBlendingIn)
                        {
                            basicMove._blendingIn = UFEEditorGUILayout.Fix64Field("Blend In Duration:", (float)basicMove._blendingIn, moveSetInfo);
                        }

                        basicMove.overrideBlendingOut = UFEEditorGUILayout.Toggle("Override Blending (Out)", basicMove.overrideBlendingOut, moveSetInfo);
                        if (basicMove.overrideBlendingOut)
                        {
                            basicMove._blendingOut = UFEEditorGUILayout.Fix64Field("Blend Out Duration:", (float)basicMove._blendingOut, moveSetInfo);
                        }

                        if (invincible) basicMove.invincible = UFEEditorGUILayout.Toggle("Hide hitboxes", basicMove.invincible, moveSetInfo);

                        basicMove.disableHeadLook = UFEEditorGUILayout.Toggle("Disable Head Look", basicMove.disableHeadLook, moveSetInfo);
                        basicMove.applyRootMotion = UFEEditorGUILayout.Toggle("Apply Root Motion", basicMove.applyRootMotion, moveSetInfo);
                        if (basicMove.applyRootMotion)
                        {
                            EditorGUI.indentLevel += 1;
                            basicMove.lockXMotion = UFEEditorGUILayout.Toggle("Lock X Motion", basicMove.lockXMotion, moveSetInfo);
                            basicMove.lockYMotion = UFEEditorGUILayout.Toggle("Lock Y Motion", basicMove.lockYMotion, moveSetInfo);
                            basicMove.lockZMotion = UFEEditorGUILayout.Toggle("Lock Z Motion", basicMove.lockZMotion, moveSetInfo);
                            EditorGUI.indentLevel -= 1;
                        }

                        EditorGUILayout.Space();
                        GUILayout.Box("", GUILayout.ExpandWidth(true), GUILayout.Height(1));
                        EditorGUILayout.Space();

                        basicMove.particleEffect.editorToggle = UFEEditorGUILayout.Foldout(basicMove.particleEffect.editorToggle, "Particle Effect", moveSetInfo);
                        if (basicMove.particleEffect.editorToggle)
                        {
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                            {
                                EditorGUILayout.Space();
                                basicMove.particleEffect.prefab = (GameObject)UFEEditorGUILayout.ObjectField("Particle Prefab:", basicMove.particleEffect.prefab, typeof(UnityEngine.GameObject), moveSetInfo);
                                basicMove.particleEffect.duration = (float)UFEEditorGUILayout.Fix64Field("Duration (seconds):", basicMove.particleEffect.duration, moveSetInfo);
                                basicMove.particleEffect.stick = UFEEditorGUILayout.Toggle("Sticky", basicMove.particleEffect.stick, moveSetInfo);
                                basicMove.particleEffect.bodyPart = (BodyPart)UFEEditorGUILayout.EnumPopup("Body Part:", basicMove.particleEffect.bodyPart, moveSetInfo);
                                basicMove.particleEffect.positionOffSet = UFEEditorGUILayout.Vector3Field("Off Set (relative):", basicMove.particleEffect.positionOffSet, moveSetInfo);
                                basicMove.particleEffect.mirrorOn2PSide = UFEEditorGUILayout.Toggle("Mirror on Right Side", basicMove.particleEffect.mirrorOn2PSide, moveSetInfo);

                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                        if (hasSound)
                        {
                            basicMove.soundEffectsToggle = UFEEditorGUILayout.Foldout(basicMove.soundEffectsToggle, "Possible Sound Effects (" + basicMove.soundEffects.Length + ")", moveSetInfo);
                            if (basicMove.soundEffectsToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                {
                                    basicMove.continuousSound = UFEEditorGUILayout.Toggle("Continuous Sound", basicMove.continuousSound, moveSetInfo);
                                    EditorGUILayout.Space();

                                    EditorGUIUtility.labelWidth = 150;
                                    for (int i = 0; i < basicMove.soundEffects.Length; i++)
                                    {
                                        EditorGUILayout.Space();
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                        {
                                            EditorGUILayout.Space();
                                            EditorGUILayout.BeginHorizontal();
                                            {
                                                basicMove.soundEffects[i] = (AudioClip)UFEEditorGUILayout.ObjectField("Audio Clip:", basicMove.soundEffects[i], typeof(UnityEngine.AudioClip), moveSetInfo);
                                                if (GUILayout.Button("", "PaneOptions"))
                                                {
                                                    UFEGUILayout.PaneOptions<AudioClip>(moveSetInfo, basicMove.soundEffects, basicMove.soundEffects[i], delegate (AudioClip[] newElement) { basicMove.soundEffects = newElement; });
                                                }
                                            }
                                            EditorGUILayout.EndHorizontal();
                                            EditorGUILayout.Space();
                                        }
                                        EditorGUILayout.EndVertical();
                                    }
                                    if (UFEGUILayout.StyledButton("New Sound Effect", moveSetInfo))
                                        basicMove.soundEffects = UFEGUILayout.AddElement<AudioClip>(basicMove.soundEffects, null);

                                }
                                EditorGUILayout.EndVertical();
                            }
                        }
                    }

                    EditorGUI.indentLevel -= 1;
                    EditorGUIUtility.labelWidth = 150;
                    EditorGUILayout.Space();

                }
                EditorGUILayout.EndVertical();
            }
        }

        private static void AnimationFieldBlock(SerializedAnimationData animData, string label, MoveSetInfo moveSetInfo, bool required = false)
        {
            EditorGUILayout.BeginHorizontal();

            Color defaultColor = GUI.color;
            string requiredText = "";
            if (required)
            {
                requiredText = " (*)";
            }
            /*if (required)
            {
                if (animData.clip == null)
                {
                    GUI.color = Color.red;
                    requiredText = " (*)";
                }
                else
                {
                    GUI.color = Color.green;
                    requiredText = " (OK)";
                }
            }

            EditorGUILayout.LabelField(label + " Clip" + requiredText + ":", GUILayout.MaxWidth(150));

            if (required)
            {
                GUI.color = defaultColor;
            }*/

            animData.clip = (AnimationClip)UFEEditorGUILayout.ObjectField(label + " Clip" + requiredText + ":", animData.clip, typeof(AnimationClip), moveSetInfo, GUILayout.MinWidth(150));

            Rect lastRect = GUILayoutUtility.GetLastRect();
            lastRect.x += lastRect.width - 32;
            lastRect.width = 105;
            animData.hitBoxDefinitionType = (HitBoxDefinitionType)EditorGUI.EnumPopup(lastRect, animData.hitBoxDefinitionType);
            EditorGUILayout.LabelField("", GUILayout.Width(70));

            EditorGUILayout.EndHorizontal();

            EditorGUIUtility.labelWidth = 180;

            if (animData.hitBoxDefinitionType == HitBoxDefinitionType.Custom)
            {
                animData.customHitBoxDefinition = (CustomHitBoxesInfo)UFEEditorGUILayout.ObjectField("- Hit Box Definitions:", animData.customHitBoxDefinition, typeof(CustomHitBoxesInfo), moveSetInfo, GUILayout.ExpandWidth(true));
                if (animData.customHitBoxDefinition != null && animData.customHitBoxDefinition.clip != null && animData.clip == null)
                {
                    animData.clip = animData.customHitBoxDefinition.clip;
                    animData.length = animData.clip.length;
                }
            }

        }
    }
}
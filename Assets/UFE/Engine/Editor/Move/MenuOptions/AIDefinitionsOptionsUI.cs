using FPLibrary;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class AIDefinitionsOptionsUI
    {
        public static void Edit(
            ref bool classificationOptions,
            MoveInfo moveInfo
        )
        {
            // AI Definitions
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    classificationOptions = UFEEditorGUILayout.Foldout(classificationOptions, "A.I. Definitions", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.moveClassification,
                            delegate (MoveClassification newElement)
                            {
                                moveInfo.moveClassification = newElement;
                            },
                            "move:aidefinitions"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (classificationOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        EditorGUIUtility.labelWidth = 180;
                        moveInfo.moveClassification.attackType = (AttackType)UFEEditorGUILayout.EnumPopup("Move Type:", moveInfo.moveClassification.attackType, moveInfo);
                        moveInfo.moveClassification.preferableDistance = (CharacterDistance)UFEEditorGUILayout.EnumPopup("Range/Ideal Distance:", moveInfo.moveClassification.preferableDistance, moveInfo);
                        EditorGUIUtility.labelWidth = 150;

                        EditorGUILayout.Space();

                        EditorGUI.BeginDisabledGroup(moveInfo.hits.Length == 0);
                        {
                            if (moveInfo.hits.Length == 0)
                            {
                                UFEGUILayout.SubGroupTitle("This move has no active frames.");
                            }
                            else
                            {
                                UFEGUILayout.SubGroupTitle("Attack Definitions");
                            }
                            EditorGUILayout.Space();

                            moveInfo.moveClassification.hitType = (HitType)UFEEditorGUILayout.EnumPopup("Hit Type:", moveInfo.moveClassification.hitType, moveInfo);
                            moveInfo.moveClassification.hitConfirmType = (HitConfirmType)UFEEditorGUILayout.EnumPopup("Hit Confirm Type:", moveInfo.moveClassification.hitConfirmType, moveInfo);

                            moveInfo.moveClassification.startupSpeed = (FrameSpeed)UFEEditorGUILayout.EnumPopup("Startup Speed:", moveInfo.moveClassification.startupSpeed, moveInfo);
                            moveInfo.moveClassification.recoverySpeed = (FrameSpeed)UFEEditorGUILayout.EnumPopup("Recovery Speed:", moveInfo.moveClassification.recoverySpeed, moveInfo);
                        }
                        EditorGUI.EndDisabledGroup();

                        if (UFEGUILayout.StyledButton("Auto Detect", moveInfo))
                        {
                            AutoDetectAIDefinitions(moveInfo);
                        }

                        EditorGUI.indentLevel -= 1;
                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }

        public static void AutoDetectAIDefinitions(MoveInfo moveInfo)
        {
            if (moveInfo.hits.Length == 0)
            {
                moveInfo.moveClassification.attackType = AttackType.Neutral;
                moveInfo.moveClassification.preferableDistance = CharacterDistance.Any;
            }

            if (moveInfo.appliedForces.Length > 0 && moveInfo.appliedForces[0]._force.x > 10)
            {
                moveInfo.moveClassification.attackType = AttackType.ForwardLauncher;
                moveInfo.moveClassification.preferableDistance = CharacterDistance.Mid;
            }

            if (moveInfo.appliedForces.Length > 0 && moveInfo.appliedForces[0]._force.x < -10)
            {
                moveInfo.moveClassification.attackType = AttackType.BackLauncher;
                moveInfo.moveClassification.preferableDistance = CharacterDistance.VeryClose;
            }

            if (moveInfo.hits.Length > 0 && moveInfo.defaultInputs.buttonSequence.Length == 0)
            {
                moveInfo.moveClassification.attackType = AttackType.NormalAttack;
                moveInfo.moveClassification.preferableDistance = CharacterDistance.Close;
            }

            if (moveInfo.hits.Length > 0 && moveInfo.appliedForces.Length > 0 && moveInfo.appliedForces[0]._force.y > 15)
            {
                moveInfo.moveClassification.attackType = AttackType.AntiAir;
                moveInfo.moveClassification.preferableDistance = CharacterDistance.Close;
            }

            if (moveInfo.hits.Length == 0 && moveInfo.projectiles.Length > 0)
            {
                moveInfo.moveClassification.attackType = AttackType.Projectile;
                moveInfo.moveClassification.preferableDistance = CharacterDistance.Far;
            }

            if (moveInfo.appliedForces.Length > 0 && moveInfo.appliedForces[0]._force.y < -20
                && moveInfo.selfConditions.possibleMoveStates.Length > 0
                && (moveInfo.selfConditions.possibleMoveStates[0].possibleState == PossibleStates.NeutralJump ||
                    moveInfo.selfConditions.possibleMoveStates[0].possibleState == PossibleStates.BackJump ||
                    moveInfo.selfConditions.possibleMoveStates[0].possibleState == PossibleStates.ForwardJump))
            {

                moveInfo.moveClassification.attackType = AttackType.Dive;
                moveInfo.moveClassification.preferableDistance = CharacterDistance.Close;
            }


            if (moveInfo.hits.Length > 0)
            {
                moveInfo.moveClassification.hitType = moveInfo.hits[0].hitType;
                moveInfo.moveClassification.hitConfirmType = moveInfo.hits[0].hitConfirmType;

                if (moveInfo.moveClassification.hitConfirmType == HitConfirmType.Throw)
                    moveInfo.moveClassification.preferableDistance = CharacterDistance.VeryClose;

                if (moveInfo.startUpFrames <= 4) moveInfo.moveClassification.startupSpeed = FrameSpeed.VeryFast;
                else if (moveInfo.startUpFrames <= 7) moveInfo.moveClassification.startupSpeed = FrameSpeed.Fast;
                else if (moveInfo.startUpFrames <= 11) moveInfo.moveClassification.startupSpeed = FrameSpeed.Normal;
                else if (moveInfo.startUpFrames <= 15) moveInfo.moveClassification.startupSpeed = FrameSpeed.Slow;
                else if (moveInfo.startUpFrames > 15) moveInfo.moveClassification.startupSpeed = FrameSpeed.VerySlow;

                if (moveInfo.recoveryFrames <= 4) moveInfo.moveClassification.recoverySpeed = FrameSpeed.VeryFast;
                else if (moveInfo.recoveryFrames <= 7) moveInfo.moveClassification.recoverySpeed = FrameSpeed.Fast;
                else if (moveInfo.recoveryFrames <= 11) moveInfo.moveClassification.recoverySpeed = FrameSpeed.Normal;
                else if (moveInfo.recoveryFrames <= 15) moveInfo.moveClassification.recoverySpeed = FrameSpeed.Slow;
                else if (moveInfo.recoveryFrames > 15) moveInfo.moveClassification.recoverySpeed = FrameSpeed.VerySlow;
            }


            GaugeUsage gaugeUsageTemp = GaugeUsage.None;
            Fix64 gRequired = 0;
            if (moveInfo.selfConditions.possibleMoveStates.Length > 0 && moveInfo.selfConditions.possibleMoveStates[0] != null)
            {
                foreach (PlayerMeterCondition csc in moveInfo.selfConditions.meterRequirements)
                {
                    if (csc.targetValueType == TargetPlayerMeterCondition.GaugePoints && moveInfo.selfConditions.meterRequirements[0].valueRequired > gRequired)
                    {
                        gRequired = csc.valueRequired;
                        if (gRequired > 25) gaugeUsageTemp = GaugeUsage.Quarter;
                        else if (gRequired > 50) gaugeUsageTemp = GaugeUsage.Half;
                        else if (gRequired > 75) gaugeUsageTemp = GaugeUsage.ThreeQuarters;
                        else if (gRequired >= 100) gaugeUsageTemp = GaugeUsage.All;
                    }
                }
            }
            moveInfo.moveClassification.gaugeUsage = gaugeUsageTemp;
        }
    }
}
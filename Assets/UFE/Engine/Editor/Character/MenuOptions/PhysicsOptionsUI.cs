using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class PhysicsOptionsUI
    {
        public static void Edit(
            ref bool showPhysicsOptions,
            MoveSetInfo moveSetInfo,
            CharacterInfo characterInfo,
            PhysicsData physics,
            bool overridePhysics = false,
            string title = null
        )
        {
            // Physics Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showPhysicsOptions =
                        UFEEditorGUILayout.Foldout(showPhysicsOptions,
                            title ?? "Physics Options", null
                        );

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveSetInfo != null ? moveSetInfo : characterInfo, physics,
                            delegate (PhysicsData newElement)
                            {
                                if (moveSetInfo != null)
                                    moveSetInfo.physics = newElement;
                                else if (characterInfo != null)
                                    characterInfo.physics = newElement;
                            },
                            "character:physics"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showPhysicsOptions)
                {
                    VersionedRecord uFEDataFile = moveSetInfo as VersionedRecord;
                    if (uFEDataFile == null)
                        uFEDataFile = characterInfo as VersionedRecord;
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 190;
                        if (overridePhysics)
                            physics.physicsOverride = UFEEditorGUILayout.Toggle("Override Default Physics", physics.physicsOverride, uFEDataFile);
                        else
                            physics.physicsOverride = true;

                        EditorGUI.BeginDisabledGroup(!physics.physicsOverride);
                        {
                            // Context
                            EditorGUILayout.Space();
                            UFEGUILayout.SubGroupTitle("Movement");
                            physics._moveForwardSpeed = UFEEditorGUILayout.Fix64Field("Move Forward Speed:", physics._moveForwardSpeed, uFEDataFile);
                            physics._moveBackSpeed = UFEEditorGUILayout.Fix64Field("Move Back Speed:", physics._moveBackSpeed, uFEDataFile);
#if !UFE_LITE && !UFE_BASIC
                            if ((moveSetInfo != null && moveSetInfo.gameplayType == GameplayType._3DFighter) ||
                                (characterInfo != null && characterInfo.gameplayType == GameplayType._3DFighter))
                                physics._moveSidewaysSpeed = UFEEditorGUILayout.Fix64Field("(3D) Move Sideways Speed:", physics._moveSidewaysSpeed, uFEDataFile);
#endif
                            physics.highMovingFriction = UFEEditorGUILayout.Toggle("High Moving Friction", physics.highMovingFriction, uFEDataFile);
                            physics._friction = UFEEditorGUILayout.Fix64Field("Friction:", physics._friction, uFEDataFile);
                            physics._horizontalMovementDelay = UFEEditorGUILayout.Fix64Field("Horizontal Movement Delay:", physics._horizontalMovementDelay, uFEDataFile);
                            EditorGUILayout.Space();

                            UFEGUILayout.SubGroupTitle("Jump Options");
                            physics.canJump = UFEEditorGUILayout.Toggle("Enable Jump", physics.canJump, uFEDataFile);
                            EditorGUI.BeginDisabledGroup(!physics.canJump);
                            {
                                physics.pressureSensitiveJump = UFEEditorGUILayout.Toggle("Pressure Sensitive", physics.pressureSensitiveJump, uFEDataFile);
                                if (physics.pressureSensitiveJump) physics._minJumpForce = UFEEditorGUILayout.Fix64Field("Min. Jump Force:", physics._minJumpForce, uFEDataFile);
                                physics._jumpForce = UFEEditorGUILayout.Fix64Field("Jump Force:", physics._jumpForce, uFEDataFile);
                                physics._jumpDistance = UFEEditorGUILayout.Fix64Field("Forward Jump Distance:", physics._jumpDistance, uFEDataFile);
                                physics._jumpBackDistance = UFEEditorGUILayout.Fix64Field("Backwards Jump Distance:", physics._jumpBackDistance, uFEDataFile);
                                if (physics.pressureSensitiveJump) physics.minJumpDelay = UFEEditorGUILayout.IntField("Min. Jump Delay (frames):", physics.minJumpDelay, uFEDataFile);
                                physics.jumpDelay = UFEEditorGUILayout.IntField("Jump Delay (frames):", physics.jumpDelay, uFEDataFile);
                                physics.landingDelay = UFEEditorGUILayout.IntField("Landing Delay (frames):", physics.landingDelay, uFEDataFile);
                                physics.multiJumps = UFEEditorGUILayout.IntField("Air Jumps:", physics.multiJumps, uFEDataFile);
                                physics.possibleAirMoves = UFEEditorGUILayout.IntField("Possible Air Moves:", physics.possibleAirMoves, uFEDataFile); // TODO Move to possibleAirMoves to physics
                            }
                            EditorGUI.EndDisabledGroup();
                            EditorGUILayout.Space();

                            UFEGUILayout.SubGroupTitle("Modifiers");
                            physics._executionTiming = UFEEditorGUILayout.Fix64Field("Input Sequence Timing:", physics._executionTiming, uFEDataFile);
                            physics.changeStanceOnNewRound = UFEEditorGUILayout.Toggle("Switch Stances", physics.changeStanceOnNewRound, uFEDataFile);
                            if (physics.changeStanceOnNewRound)
                            {
                                EditorGUI.indentLevel += 1;
                                physics.newStance = (CombatStances)UFEEditorGUILayout.EnumPopup("On Round Start:", physics.newStance, uFEDataFile);
                                EditorGUI.indentLevel -= 1;
                            }
                            EditorGUILayout.Space();

                            // Damage Modifier
                            physics.mDamageToggle = UFEEditorGUILayout.Foldout(physics.mDamageToggle, "Damage Modifiers", uFEDataFile);
                            if (physics.mDamageToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                {
                                    EditorGUILayout.Space();
                                    EditorGUI.indentLevel += 1;

                                    EditorGUIUtility.labelWidth = 200;
                                    physics._damageTakenMultiplier = UFEEditorGUILayout.Fix64Field("Damage Taken Multiplier:", physics._damageTakenMultiplier, uFEDataFile);
                                    physics._moveDamageMultiplier = UFEEditorGUILayout.Fix64Field("Move Damage Multiplier:", physics._moveDamageMultiplier, uFEDataFile);
                                    physics.applyOnBlockDamage = UFEEditorGUILayout.Toggle("Include block damage", physics.applyOnBlockDamage, uFEDataFile);
                                    EditorGUIUtility.labelWidth = 150;

                                    physics.mDamageExceptionsToggle = UFEEditorGUILayout.Foldout(physics.mDamageExceptionsToggle, "Move Exceptions (" + physics.moveDamageExceptions.Length + ")", uFEDataFile);
                                    if (physics.mDamageExceptionsToggle)
                                    {
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                        {
                                            EditorGUILayout.Space();
                                            EditorGUI.indentLevel += 1;

                                            for (int y = 0; y < physics.moveDamageExceptions.Length; y++)
                                            {
                                                EditorGUILayout.Space();
                                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                                {
                                                    EditorGUILayout.Space();
                                                    EditorGUIUtility.labelWidth = 130;
                                                    EditorGUILayout.BeginHorizontal();
                                                    {
                                                        physics.moveDamageExceptions[y] = (MoveInfo)UFEEditorGUILayout.ObjectField("Move File:", physics.moveDamageExceptions[y], typeof(MoveInfo), uFEDataFile);
                                                        if (GUILayout.Button("", "PaneOptions"))
                                                        {
                                                            UFEGUILayout.PaneOptions(uFEDataFile, physics.moveDamageExceptions, physics.moveDamageExceptions[y], delegate (MoveInfo[] newElement) { physics.moveDamageExceptions = newElement; });
                                                        }
                                                    }
                                                    EditorGUILayout.EndHorizontal();
                                                    EditorGUIUtility.labelWidth = 150;
                                                    EditorGUILayout.Space();
                                                }
                                                EditorGUILayout.EndVertical();
                                            }
                                            EditorGUILayout.Space();
                                            if (UFEGUILayout.StyledButton("New Move", uFEDataFile))
                                                physics.moveDamageExceptions = UFEGUILayout.AddElement(physics.moveDamageExceptions, null);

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

                            // Stun Modifier
                            physics.mStunToggle = UFEEditorGUILayout.Foldout(physics.mStunToggle, "Stun Modifiers", uFEDataFile);
                            if (physics.mStunToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                {
                                    EditorGUILayout.Space();
                                    EditorGUI.indentLevel += 1;

                                    EditorGUIUtility.labelWidth = 200;
                                    physics._moveStunMultiplier = UFEEditorGUILayout.Fix64Field("Stun Multiplier:", physics._moveStunMultiplier, uFEDataFile);
                                    physics.applyOnBlockStun = UFEEditorGUILayout.Toggle("Apply on block stun", physics.applyOnBlockStun, uFEDataFile);
                                    EditorGUIUtility.labelWidth = 150;

                                    physics.mStunExceptionsToggle = UFEEditorGUILayout.Foldout(physics.mStunExceptionsToggle, "Move Exceptions (" + physics.moveStunExceptions.Length + ")", uFEDataFile);
                                    if (physics.mStunExceptionsToggle)
                                    {
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                        {
                                            EditorGUILayout.Space();
                                            EditorGUI.indentLevel += 1;

                                            for (int y = 0; y < physics.moveStunExceptions.Length; y++)
                                            {
                                                EditorGUILayout.Space();
                                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                                {
                                                    EditorGUILayout.Space();
                                                    EditorGUIUtility.labelWidth = 130;
                                                    EditorGUILayout.BeginHorizontal();
                                                    {
                                                        physics.moveStunExceptions[y] = (MoveInfo)UFEEditorGUILayout.ObjectField("Move File:", physics.moveStunExceptions[y], typeof(MoveInfo), uFEDataFile);
                                                        if (GUILayout.Button("", "PaneOptions"))
                                                        {
                                                            UFEGUILayout.PaneOptions(uFEDataFile, physics.moveStunExceptions, physics.moveStunExceptions[y], delegate (MoveInfo[] newElement) { physics.moveStunExceptions = newElement; });
                                                        }
                                                    }
                                                    EditorGUILayout.EndHorizontal();
                                                    EditorGUIUtility.labelWidth = 150;
                                                    EditorGUILayout.Space();
                                                }
                                                EditorGUILayout.EndVertical();
                                            }
                                            EditorGUILayout.Space();
                                            if (UFEGUILayout.StyledButton("New Move", uFEDataFile))
                                                physics.moveStunExceptions = UFEGUILayout.AddElement(physics.moveStunExceptions, null);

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

                            // Gauge Modifier
                            physics.mGaugeModifiersToggle = UFEEditorGUILayout.Foldout(physics.mGaugeModifiersToggle, "Gauge Modifiers (" + physics.gaugeModifiers.Length + ")", uFEDataFile);
                            if (physics.mGaugeModifiersToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                {
                                    EditorGUILayout.Space();
                                    EditorGUI.indentLevel += 1;

                                    for (int y = 0; y < physics.gaugeModifiers.Length; y++)
                                    {
                                        EditorGUILayout.Space();
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                        {
                                            EditorGUILayout.Space();
                                            EditorGUIUtility.labelWidth = 200;
                                            EditorGUILayout.BeginHorizontal();
                                            {
                                                physics.gaugeModifiers[y].gaugeId = (GaugeId)UFEEditorGUILayout.EnumPopup("Target Gauge:", physics.gaugeModifiers[y].gaugeId, uFEDataFile);
                                                if (GUILayout.Button("", "PaneOptions"))
                                                {
                                                    UFEGUILayout.PaneOptions(uFEDataFile, physics.gaugeModifiers, physics.gaugeModifiers[y], delegate (GaugeModifier[] newElement) { physics.gaugeModifiers = newElement; });
                                                }
                                            }
                                            EditorGUILayout.EndHorizontal();

                                            physics.gaugeModifiers[y]._moveGaugeGainMultiplier = UFEEditorGUILayout.Fix64Field("Gauge Gain Multiplier:", physics.gaugeModifiers[y]._moveGaugeGainMultiplier, uFEDataFile);
                                            physics.gaugeModifiers[y]._moveGaugeLossMultiplier = UFEEditorGUILayout.Fix64Field("Gauge Loss Multiplier:", physics.gaugeModifiers[y]._moveGaugeLossMultiplier, uFEDataFile);

                                            EditorGUIUtility.labelWidth = 150;
                                            EditorGUILayout.Space();
                                        }
                                        EditorGUILayout.EndVertical();
                                    }
                                    EditorGUILayout.Space();
                                    if (UFEGUILayout.StyledButton("New Gauge Modifier", uFEDataFile))
                                        physics.gaugeModifiers = UFEGUILayout.AddElement(physics.gaugeModifiers, new GaugeModifier());

                                    EditorGUILayout.Space();
                                    EditorGUI.indentLevel -= 1;
                                }
                                EditorGUILayout.EndVertical();
                            }

                            EditorGUILayout.Space();

                            UFEGUILayout.SubGroupTitle("Mass Variation");
                            physics._weight = UFEEditorGUILayout.Fix64Field("Character's Weight:", physics._weight, uFEDataFile);
                            physics._groundCollisionMass = UFEEditorGUILayout.Fix64Field("Ground Collision Mass:", physics._groundCollisionMass, uFEDataFile);


                            // Return label to default value
                            EditorGUIUtility.labelWidth = 150;

                            EditorGUI.indentLevel -= 1;
                            EditorGUILayout.Space();
                        }
                        EditorGUI.EndDisabledGroup();
                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}
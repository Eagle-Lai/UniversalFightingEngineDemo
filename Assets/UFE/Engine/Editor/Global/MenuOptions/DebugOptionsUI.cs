using UnityEditor;
using UnityEngine;
using UnityEngine.UI;

namespace UFE3D
{
    public static class DebugOptionsUI
    {
        public static void Edit(
            ref bool showDebugOptions,
            GlobalInfo globalInfo
        )
        {
            // Debug Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showDebugOptions = UFEEditorGUILayout.Foldout(showDebugOptions, "Debug Options", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.debugOptions,
                            delegate (DebugOptions newElement)
                            {
                                globalInfo.debugOptions = newElement;
                            },
                            "global:debugoptions"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showDebugOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 240;
                        EditorGUILayout.Space();

                        globalInfo.debugOptions.preloadedObjects = UFEEditorGUILayout.Toggle("Preload Info (console)", globalInfo.debugOptions.preloadedObjects, globalInfo);
                        globalInfo.debugOptions.emulateNetwork = UFEEditorGUILayout.Toggle("Emulate Network Game", globalInfo.debugOptions.emulateNetwork, globalInfo);

                        EditorGUILayout.Space();
                        globalInfo.debugOptions.debugMode = UFEEditorGUILayout.Toggle("Display Debugger Info on Screen", globalInfo.debugOptions.debugMode, globalInfo);
                        EditorGUI.BeginDisabledGroup(!globalInfo.debugOptions.debugMode);
                        {
                            globalInfo.debugOptions.trainingModeDebugger = UFEEditorGUILayout.Toggle("Display on Training Mode Only", globalInfo.debugOptions.trainingModeDebugger, globalInfo);
                            CharacterDebugOptions(globalInfo.debugOptions.p1DebugInfo, "Player 1 Info", globalInfo);
                            CharacterDebugOptions(globalInfo.debugOptions.p2DebugInfo, "Player 2 Info", globalInfo);

                        }
                        EditorGUI.EndDisabledGroup();
                        EditorGUILayout.Space();

                        globalInfo.debugOptions.inputsToggle = UFEEditorGUILayout.Foldout(globalInfo.debugOptions.inputsToggle, "Input Display", globalInfo);
                        if (globalInfo.debugOptions.inputsToggle)
                        {
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                            {
                                EditorGUI.indentLevel += 1;

                                globalInfo.debugOptions.displayInputsVersus = UFEEditorGUILayout.Toggle("Versus Mode", globalInfo.debugOptions.displayInputsVersus, globalInfo);
                                globalInfo.debugOptions.displayInputsNetwork = UFEEditorGUILayout.Toggle("Network Mode", globalInfo.debugOptions.displayInputsNetwork, globalInfo);
                                globalInfo.debugOptions.displayInputsStoryMode = UFEEditorGUILayout.Toggle("Story Mode", globalInfo.debugOptions.displayInputsStoryMode, globalInfo);
                                globalInfo.debugOptions.displayInputsTraining = UFEEditorGUILayout.Toggle("Training Mode", globalInfo.debugOptions.displayInputsTraining, globalInfo);
                                globalInfo.debugOptions.displayInputsChallengeMode = UFEEditorGUILayout.Toggle("Challenge Mode", globalInfo.debugOptions.displayInputsChallengeMode, globalInfo);

                                EditorGUI.indentLevel -= 1;
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }

                        EditorGUI.BeginDisabledGroup(!UFE.IsNetworkAddonInstalled);
                        {
                            globalInfo.debugOptions.networkToggle = UFEEditorGUILayout.Foldout(globalInfo.debugOptions.networkToggle, "Network Info", globalInfo);
                            if (globalInfo.debugOptions.networkToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                {
                                    EditorGUI.indentLevel += 1;

                                    globalInfo.debugOptions.networkDebugger = (GameObject)UFEEditorGUILayout.ObjectField("Debugger Game Object:", globalInfo.debugOptions.networkDebugger, typeof(UnityEngine.GameObject), globalInfo);
                                    globalInfo.debugOptions.netDebugTextAlignment = (TextAnchor)UFEEditorGUILayout.EnumPopup("Text Alignment:", globalInfo.debugOptions.netDebugTextAlignment, globalInfo);
                                    globalInfo.debugOptions.netDebugTextPosition = UFEEditorGUILayout.Vector2Field("Debugger Position:", globalInfo.debugOptions.netDebugTextPosition, globalInfo);
                                    EditorGUILayout.Space();

                                    bool invalidDebugger = false;
                                    if (globalInfo.debugOptions.networkDebugger != null && globalInfo.debugOptions.networkDebugger.GetComponent<Text>() == null)
                                    {
                                        invalidDebugger = true;
                                        GUILayout.BeginHorizontal("GroupBox");
                                        GUILayout.Label("Debugger Text Component Not Found", "CN EntryWarn");
                                        GUILayout.EndHorizontal();
                                    }

                                    EditorGUI.BeginDisabledGroup(invalidDebugger || !globalInfo.debugOptions.debugMode);
                                    {
                                        globalInfo.debugOptions.ping = UFEEditorGUILayout.Toggle("Ping", globalInfo.debugOptions.ping, globalInfo);
                                        globalInfo.debugOptions.frameDelay = UFEEditorGUILayout.Toggle("Frame Delay", globalInfo.debugOptions.frameDelay, globalInfo);
                                        globalInfo.debugOptions.currentLocalFrame = UFEEditorGUILayout.Toggle("Current Local Frame", globalInfo.debugOptions.currentLocalFrame, globalInfo);
                                        globalInfo.debugOptions.currentNetworkFrame = UFEEditorGUILayout.Toggle("Current Network Frame", globalInfo.debugOptions.currentNetworkFrame, globalInfo);
                                    }
                                    EditorGUI.EndDisabledGroup();

                                    globalInfo.debugOptions.connectionLog = UFEEditorGUILayout.Toggle("Connection Log (console)", globalInfo.debugOptions.connectionLog, globalInfo);
                                    globalInfo.debugOptions.rollbackLog = UFEEditorGUILayout.Toggle("Rollback Log (console)", globalInfo.debugOptions.rollbackLog, globalInfo);

                                    EditorGUI.indentLevel -= 1;
                                    EditorGUILayout.Space();
                                }
                                EditorGUILayout.EndVertical();
                            }
                        }
                        EditorGUI.EndDisabledGroup();

#if !(UFE_LITE || UFE_BASIC || UFE_STANDARD)
                        globalInfo.debugOptions.recordToggle = UFEEditorGUILayout.Foldout(globalInfo.debugOptions.recordToggle, "Recording Tools", globalInfo);
                        if (globalInfo.debugOptions.recordToggle)
                        {
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                            {
                                EditorGUI.indentLevel += 1;
                                globalInfo.debugOptions.displayReplayInTraining = UFEEditorGUILayout.Toggle("Display in Training Mode Only", globalInfo.debugOptions.displayReplayInTraining, globalInfo);
                                globalInfo.debugOptions.stateTrackerTest = UFEEditorGUILayout.Toggle("Save/Load States", globalInfo.debugOptions.stateTrackerTest, globalInfo);
                                globalInfo.debugOptions.recordMatchTools = UFEEditorGUILayout.Toggle("Record/Playback Tools", globalInfo.debugOptions.recordMatchTools, globalInfo);
                                globalInfo.debugOptions.playbackPhysics = UFEEditorGUILayout.Toggle("Emulate Playback Physics", globalInfo.debugOptions.playbackPhysics, globalInfo);
                                EditorGUI.indentLevel -= 1;
                            }
                            EditorGUILayout.EndVertical();
                        }
#endif

                        globalInfo.debugOptions.hitboxColorsToggle = UFEEditorGUILayout.Foldout(globalInfo.debugOptions.hitboxColorsToggle, "Hit Box Colors", globalInfo);
                        if (globalInfo.debugOptions.hitboxColorsToggle)
                        {
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                            {
                                EditorGUI.indentLevel += 1;
                                //EditorGUILayout.BeginHorizontal();
                                //{
                                //    EditorGUIUtility.labelWidth = 160;
                                //    globalInfo.colorStateOne = (Color)EditorGUILayout.ColorField("When State is 1:", globalInfo.colorStateOne);
                                //    EditorGUIUtility.labelWidth = 60;
                                //    globalInfo.colorStateOneFill = (bool)UFEEditorGUILayout.Toggle("Fill:", globalInfo.colorStateOneFill, globalInfo);
                                //}
                                //EditorGUILayout.EndHorizontal();
                                //EditorGUILayout.BeginHorizontal();
                                //{
                                //    EditorGUIUtility.labelWidth = 160;
                                //    globalInfo.colorIsHit = (Color)EditorGUILayout.ColorField("When Registers Hit:", globalInfo.colorIsHit);
                                //    EditorGUIUtility.labelWidth = 60;
                                //    globalInfo.colorIsHitFill = (bool)UFEEditorGUILayout.Toggle("Fill:", globalInfo.colorIsHitFill, globalInfo);
                                //}
                                //EditorGUILayout.EndHorizontal();

                                globalInfo.debugOptions.displayCollisionMassGizmos = UFEEditorGUILayout.Toggle("Display Collision Mass Gizmo", globalInfo.debugOptions.displayCollisionMassGizmos, globalInfo);

                                EditorGUILayout.BeginHorizontal();
                                {
                                    EditorGUIUtility.labelWidth = 160;
                                    globalInfo.colorBodyCollider = UFEEditorGUILayout.ColorField("Body Collider:", globalInfo.colorBodyCollider, globalInfo);
                                    EditorGUIUtility.labelWidth = 60;
                                    globalInfo.colorBodyColliderFill = UFEEditorGUILayout.Toggle("Fill:", globalInfo.colorBodyColliderFill, globalInfo);
                                }
                                EditorGUILayout.EndHorizontal();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    EditorGUIUtility.labelWidth = 160;
                                    globalInfo.colorHitCollider = UFEEditorGUILayout.ColorField("Hit Collider:", globalInfo.colorHitCollider, globalInfo);
                                    EditorGUIUtility.labelWidth = 60;
                                    globalInfo.colorHitColliderFill = UFEEditorGUILayout.Toggle("Fill:", globalInfo.colorHitColliderFill, globalInfo);
                                }
                                EditorGUILayout.EndHorizontal();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    EditorGUIUtility.labelWidth = 160;
                                    globalInfo.colorNoCollider = UFEEditorGUILayout.ColorField("No Collider:", globalInfo.colorNoCollider, globalInfo);
                                    EditorGUIUtility.labelWidth = 60;
                                    globalInfo.colorNoColliderFill = UFEEditorGUILayout.Toggle("Fill:", globalInfo.colorNoColliderFill, globalInfo);
                                }
                                EditorGUILayout.EndHorizontal();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    EditorGUIUtility.labelWidth = 160;
                                    globalInfo.colorThrowCollider = UFEEditorGUILayout.ColorField("Throw Collider:", globalInfo.colorThrowCollider, globalInfo);
                                    EditorGUIUtility.labelWidth = 60;
                                    globalInfo.colorThrowColliderFill = UFEEditorGUILayout.Toggle("Fill:", globalInfo.colorThrowColliderFill, globalInfo);
                                }
                                EditorGUILayout.EndHorizontal();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    EditorGUIUtility.labelWidth = 160;
                                    globalInfo.colorPhysicalInvincibleCollider = UFEEditorGUILayout.ColorField("Physically Invincible:", globalInfo.colorPhysicalInvincibleCollider, globalInfo);
                                    EditorGUIUtility.labelWidth = 60;
                                    globalInfo.colorPhysicalInvincibleColliderFill = UFEEditorGUILayout.Toggle("Fill:", globalInfo.colorPhysicalInvincibleColliderFill, globalInfo);
                                }
                                EditorGUILayout.EndHorizontal();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    EditorGUIUtility.labelWidth = 160;
                                    globalInfo.colorProjectileInvincibleCollider = UFEEditorGUILayout.ColorField("Projectile Invincible:", globalInfo.colorProjectileInvincibleCollider, globalInfo);
                                    EditorGUIUtility.labelWidth = 60;
                                    globalInfo.colorProjectileInvincibleColliderFill = UFEEditorGUILayout.Toggle("Fill:", globalInfo.colorProjectileInvincibleColliderFill, globalInfo);
                                }
                                EditorGUILayout.EndHorizontal();
                                //EditorGUILayout.BeginHorizontal();
                                //{
                                //    EditorGUIUtility.labelWidth = 160;
                                //    globalInfo.colorLowHitBoxType = (Color)EditorGUILayout.ColorField("Low Hit Box Hit:", globalInfo.colorLowHitBoxType);
                                //    EditorGUIUtility.labelWidth = 60;
                                //    globalInfo.colorLowHitBoxTypeFill = (bool)UFEEditorGUILayout.Toggle("Fill:", globalInfo.colorLowHitBoxTypeFill, globalInfo);
                                //}
                                //EditorGUILayout.EndHorizontal();
                                //EditorGUILayout.BeginHorizontal();
                                //{
                                //    EditorGUIUtility.labelWidth = 160;
                                //    globalInfo.colorHighHitBoxType = (Color)EditorGUILayout.ColorField("High Hit Box Hit:", globalInfo.colorHighHitBoxType);
                                //    EditorGUIUtility.labelWidth = 60;
                                //    globalInfo.colorHighHitBoxTypeFill = (bool)UFEEditorGUILayout.Toggle("Fill:", globalInfo.colorHighHitBoxTypeFill, globalInfo);
                                //}
                                //EditorGUILayout.EndHorizontal();
                                //EditorGUILayout.BeginHorizontal();
                                //{
                                //    EditorGUIUtility.labelWidth = 160;
                                //    globalInfo.colorCollisionBox = (Color)EditorGUILayout.ColorField("Collision Box:", globalInfo.colorCollisionBox);
                                //    EditorGUIUtility.labelWidth = 60;
                                //    globalInfo.colorCollisionBoxFill = (bool)UFEEditorGUILayout.Toggle("Fill:", globalInfo.colorCollisionBoxFill, globalInfo);
                                //}
                                //EditorGUILayout.EndHorizontal();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    EditorGUIUtility.labelWidth = 160;
                                    globalInfo.colorHurtBoxThrow = UFEEditorGUILayout.ColorField("Throw Hurt Box:", globalInfo.colorHurtBoxThrow, globalInfo);
                                    EditorGUIUtility.labelWidth = 60;
                                    globalInfo.colorHurtBoxThrowFill = UFEEditorGUILayout.Toggle("Fill:", globalInfo.colorHurtBoxThrowFill, globalInfo);
                                }
                                EditorGUILayout.EndHorizontal();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    EditorGUIUtility.labelWidth = 160;
                                    globalInfo.colorHurtBoxNotThrow = UFEEditorGUILayout.ColorField("Attack Hurt Box:", globalInfo.colorHurtBoxNotThrow, globalInfo);
                                    EditorGUIUtility.labelWidth = 60;
                                    globalInfo.colorHurtBoxNotThrowFill = UFEEditorGUILayout.Toggle("Fill:", globalInfo.colorHurtBoxNotThrowFill, globalInfo);
                                }
                                EditorGUILayout.EndHorizontal();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    EditorGUIUtility.labelWidth = 160;
                                    globalInfo.colorBlockBox = UFEEditorGUILayout.ColorField("Blocking Box:", globalInfo.colorBlockBox, globalInfo);
                                    EditorGUIUtility.labelWidth = 60;
                                    globalInfo.colorBlockBoxFill = UFEEditorGUILayout.Toggle("Fill:", globalInfo.colorBlockBoxFill, globalInfo);
                                }
                                EditorGUILayout.EndHorizontal();

                                EditorGUIUtility.labelWidth = 220;
                                if (UFEGUILayout.StyledButton("Reset Colors", globalInfo))
                                {
                                    globalInfo.colorStateOne = Color.red;
                                    globalInfo.colorIsHit = Color.magenta;
                                    globalInfo.colorBodyCollider = Color.yellow;
                                    globalInfo.colorNoCollider = Color.white;
                                    globalInfo.colorThrowCollider = new Color(1f, 0, .5f);
                                    globalInfo.colorPhysicalInvincibleCollider = Color.gray;
                                    globalInfo.colorProjectileInvincibleCollider = Color.cyan;
                                    globalInfo.colorHitCollider = Color.green;
                                    globalInfo.colorLowHitBoxType = Color.red;
                                    globalInfo.colorHighHitBoxType = Color.yellow;
                                    globalInfo.colorCollisionBox = Color.yellow;
                                    globalInfo.colorHurtBoxThrow = new Color(1f, .5f, 0);
                                    globalInfo.colorHurtBoxNotThrow = Color.cyan;
                                    globalInfo.colorBlockBox = Color.blue;

                                    globalInfo.colorStateOneFill = false;
                                    globalInfo.colorIsHitFill = false;
                                    globalInfo.colorBodyColliderFill = false;
                                    globalInfo.colorNoColliderFill = false;
                                    globalInfo.colorThrowColliderFill = false;
                                    globalInfo.colorPhysicalInvincibleColliderFill = false;
                                    globalInfo.colorProjectileInvincibleColliderFill = false;
                                    globalInfo.colorHitColliderFill = false;
                                    globalInfo.colorLowHitBoxTypeFill = false;
                                    globalInfo.colorHighHitBoxTypeFill = false;
                                    globalInfo.colorCollisionBoxFill = false;
                                    globalInfo.colorHurtBoxThrowFill = false;
                                    globalInfo.colorHurtBoxNotThrowFill = false;
                                    globalInfo.colorBlockBoxFill = false;
                                }
                                EditorGUI.indentLevel -= 1;
                            }
                            EditorGUILayout.EndVertical();
                        }

                        EditorGUILayout.Space();
                        EditorGUIUtility.labelWidth = 150;
                        EditorGUI.indentLevel -= 1;

                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }

        public static void CharacterDebugOptions(CharacterDebugInfo debugInfo, string label, GlobalInfo globalInfo)
        {
            debugInfo.toggle = UFEEditorGUILayout.Foldout(debugInfo.toggle, label, globalInfo);
            if (debugInfo.toggle)
            {
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                {
                    EditorGUI.indentLevel += 1;
                    debugInfo.debuggerGameObject = (GameObject)UFEEditorGUILayout.ObjectField("Debugger Game Object:", debugInfo.debuggerGameObject, typeof(GameObject), globalInfo);
                    debugInfo.textAlignment = (TextAnchor)UFEEditorGUILayout.EnumPopup("Text Alignment:", debugInfo.textAlignment, globalInfo);
                    debugInfo.textPosition = UFEEditorGUILayout.Vector2Field("Debugger Position:", debugInfo.textPosition, globalInfo);
                    EditorGUILayout.Space();

                    bool invalidDebugger = false;
                    if (debugInfo.debuggerGameObject != null && debugInfo.debuggerGameObject.GetComponent<Text>() == null)
                    {
                        invalidDebugger = true;
                        GUILayout.BeginHorizontal("GroupBox");
                        GUILayout.Label("Debugger Text Component Not Found", "CN EntryWarn");
                        GUILayout.EndHorizontal();
                    }

                    EditorGUI.BeginDisabledGroup(invalidDebugger || debugInfo.debuggerGameObject == null);
                    {
                        debugInfo.currentMove = UFEEditorGUILayout.Toggle("Move Info", debugInfo.currentMove, globalInfo);
                        debugInfo.position = UFEEditorGUILayout.Toggle("Position", debugInfo.position, globalInfo);
                        debugInfo.lifePoints = UFEEditorGUILayout.Toggle("Life Points", debugInfo.lifePoints, globalInfo);
                        debugInfo.gaugePoints = UFEEditorGUILayout.Toggle("Gauge Points", debugInfo.gaugePoints, globalInfo);
                        debugInfo.currentState = UFEEditorGUILayout.Toggle("State", debugInfo.currentState, globalInfo);
                        debugInfo.currentSubState = UFEEditorGUILayout.Toggle("SubState", debugInfo.currentSubState, globalInfo);
                        debugInfo.stunTime = UFEEditorGUILayout.Toggle("Stun Time", debugInfo.stunTime, globalInfo);
                        debugInfo.comboHits = UFEEditorGUILayout.Toggle("Combo Hits", debugInfo.comboHits, globalInfo);
                        debugInfo.comboDamage = UFEEditorGUILayout.Toggle("Combo Damage", debugInfo.comboDamage, globalInfo);
                        debugInfo.inputs = UFEEditorGUILayout.Toggle("Input Held Time", debugInfo.inputs, globalInfo);
                        debugInfo.buttonSequence = UFEEditorGUILayout.Toggle("Move Execution (Console)", debugInfo.buttonSequence, globalInfo);
                    }
                    EditorGUI.EndDisabledGroup();

                    EditorGUI.BeginDisabledGroup(!UFE.IsAiAddonInstalled);
                    {
                        debugInfo.aiWeightList = UFEEditorGUILayout.Toggle("[Fuzzy A.I.] Weight List", debugInfo.aiWeightList, globalInfo);
                    }
                    EditorGUI.EndDisabledGroup();

                    EditorGUI.indentLevel -= 1;
                    EditorGUILayout.Space();
                }
                EditorGUILayout.EndVertical();
            }
        }
    }
}
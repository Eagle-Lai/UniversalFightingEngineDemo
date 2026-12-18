#if !UFE_LITE
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public class AIEditorWindow : UFEEditorWindow
    {
        public static AIEditorWindow window;
        public static AIInfo sentAIInfo;

        private bool autoSave;
        private AIInfo aiInfo;

        private bool predefinedRulesOptions;
        private bool customRulesOptions;
        private bool aiDebugInformation;
        private bool aiDefinitionsOptions;
        private bool aiDefinitionsDamageOptions;
        private bool aiDefinitionsDistanceOptions;
        private bool aiDefinitionsDesirabilityOptions;
        private bool aiDefinitionsHealthOptions;
        private bool aiDefinitionsSpeedOptions;
        private bool aiAdvancedOptions;
        private bool aiParametersSelfStatusOptions;
        private bool aiParametersOpponentStatusOptions;
        private bool aiParametersAttackInformationOptions;

        private List<string> debugInformation = new List<string>();

        [MenuItem("Window/UFE/A.I. Editor", false, 4)]
        public static void Initialize()
        {
            Initialize(true);
        }

        public static void Initialize(bool newWindow)
        {
            if (newWindow)
                window = EditorWindow.CreateInstance<AIEditorWindow>();
            else
                window = EditorWindow.GetWindow<AIEditorWindow>(false, "Fuzzy AI Editor", true);

            window.Show();
            window.Populate();
        }

        public override void Populate()
        {
            base.Populate();
            if (sentAIInfo != null)
            {
                ExcelConfig.Select(sentAIInfo);
                aiInfo = sentAIInfo;
                sentAIInfo = null;

                if (lockSelection && aiInfo != null)
                    AIEditorWindow.Initialize(true);
            }

            if (lockSelection && aiInfo != null)
                return;

            this.titleContent = new GUIContent("A.I.", (Texture)Resources.Load("Icons/A.I."));

            GameConfig.ConfigRecord[] selection = ExcelConfig.Filter(typeof(AIInfo), SelectionMode.Assets);
            if (selection.Length > 0)
            {
                if (selection[0] == null) return;
                aiInfo = (AIInfo)selection[0];
            }
        }

        public override void OnGUI()
        {
            base.OnGUI();
            if (aiInfo == null)
            {
                GUILayout.BeginHorizontal("GroupBox");
                GUILayout.Label("Select an A.I. Instructions file\nor create a new one.", UFEEditorUIStyle.LabelStyle);
                GUILayout.EndHorizontal();
                EditorGUILayout.Space();
                if (GUILayout.Button("Create new A.I. Instructions File"))
                    ExcelConfig.Create<AIInfo>();

                aiInfo = (AIInfo)ExcelConfig.Field("Or open an existing one:", aiInfo, typeof(AIInfo), false);

                return;
            }

            aiInfo = (AIInfo)UFEGUILayout.EditorHeader(aiInfo, ref autoSave);

            EditorGUILayout.BeginVertical(UFEEditorUIStyle.TitleStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    EditorGUILayout.LabelField("", aiInfo.instructionsName == "" ? "New Instructions" : aiInfo.instructionsName, UFEEditorUIStyle.TitleGUIStyle, GUILayout.Height(32));
                    UFEGUILayout.PaneOptions("ai:start");
                    lockSelection = GUILayout.Toggle(lockSelection, GUIContent.none, UFEEditorUIStyle.LockButtonStyle);
                }
                EditorGUILayout.EndHorizontal();
            }
            EditorGUILayout.EndVertical();

            scrollPos = EditorGUILayout.BeginScrollView(scrollPos);
            {

                EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
                {

                    EditorGUIUtility.labelWidth = 170;
                    aiInfo.instructionsName = UFEEditorGUILayout.TextField("Instructions Name:", aiInfo.instructionsName, aiInfo);
                    EditorGUILayout.Space();

                    aiInfo.debugMode = UFEEditorGUILayout.Toggle("Show Debug Info", aiInfo.debugMode, aiInfo);
                    if (aiInfo.debugMode)
                    {
                        EditorGUI.indentLevel += 1;
                        aiInfo.debug_ReactionWeight = UFEEditorGUILayout.Toggle("Reaction Weights", aiInfo.debug_ReactionWeight, aiInfo);
                        EditorGUIUtility.labelWidth = 150;
                        EditorGUI.indentLevel -= 1;
                    }
                    EditorGUIUtility.labelWidth = 150;

                }
                EditorGUILayout.EndVertical();

                // Predefined Rules
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
                {
                    EditorGUILayout.BeginHorizontal();
                    {
                        predefinedRulesOptions = UFEEditorGUILayout.Foldout(predefinedRulesOptions, "Predefined Rules", null);
                        UFEGUILayout.PaneOptions("ai:predefinedrules");
                    }
                    EditorGUILayout.EndHorizontal();

                    if (predefinedRulesOptions)
                    {
                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                        {
                            EditorGUILayout.Space();
                            EditorGUI.indentLevel += 1;

                            EditorGUIUtility.labelWidth = 200;
                            aiInfo.rulesGenerator.autoMove = UFEEditorGUILayout.Toggle("Auto Move", aiInfo.rulesGenerator.autoMove, aiInfo);
                            EditorGUI.BeginDisabledGroup(!aiInfo.rulesGenerator.autoMove);
                            {
                                EditorGUI.indentLevel += 1;
                                aiInfo.rulesGenerator.restOnLocation = UFEEditorGUILayout.Toggle("Rest On Location", aiInfo.rulesGenerator.restOnLocation, aiInfo);
                                aiInfo.rulesGenerator.preferableCombatDistance = (CharacterDistance)UFEEditorGUILayout.EnumPopup("Preferable Distance:", aiInfo.rulesGenerator.preferableCombatDistance, aiInfo);
                                if (aiInfo.rulesGenerator.preferableCombatDistance == CharacterDistance.Any) aiInfo.rulesGenerator.preferableCombatDistance = CharacterDistance.VeryClose;

                                aiInfo.rulesGenerator.moveFrequency = UFEEditorGUILayout.IntSlider("Move Frequency:", aiInfo.rulesGenerator.moveFrequency, 0, 6, aiInfo);
                                EditorGUI.indentLevel -= 1;
                            }
                            EditorGUI.EndDisabledGroup();

                            EditorGUILayout.Space();
                            GUILayout.Box("", GUILayout.ExpandWidth(true), GUILayout.Height(1));

                            aiInfo.rulesGenerator.autoJump = UFEEditorGUILayout.Toggle("Auto Jump", aiInfo.rulesGenerator.autoJump, aiInfo);
                            EditorGUI.BeginDisabledGroup(!aiInfo.rulesGenerator.autoJump);
                            {
                                EditorGUI.indentLevel += 1;
                                aiInfo.rulesGenerator.jumpBackFrequency = UFEEditorGUILayout.IntSlider("Jump Back Frequency:", aiInfo.rulesGenerator.jumpBackFrequency, 0, 6, aiInfo);
                                aiInfo.rulesGenerator.jumpStraightFrequency = UFEEditorGUILayout.IntSlider("Jump Straight Frequency:", aiInfo.rulesGenerator.jumpStraightFrequency, 0, 6, aiInfo);
                                aiInfo.rulesGenerator.jumpForwardFrequency = UFEEditorGUILayout.IntSlider("Jump Forward Frequency:", aiInfo.rulesGenerator.jumpForwardFrequency, 0, 6, aiInfo);
                                EditorGUI.indentLevel -= 1;
                            }
                            EditorGUI.EndDisabledGroup();

                            EditorGUILayout.Space();
                            GUILayout.Box("", GUILayout.ExpandWidth(true), GUILayout.Height(1));

                            aiInfo.rulesGenerator.autoAttack = UFEEditorGUILayout.Toggle("Auto Attack", aiInfo.rulesGenerator.autoAttack, aiInfo);
                            EditorGUI.BeginDisabledGroup(!aiInfo.rulesGenerator.autoAttack);
                            {
                                EditorGUI.indentLevel += 1;

                                EditorGUI.BeginDisabledGroup(!aiInfo.advancedOptions.reactionParameters.enableDistanceFilter);
                                {
                                    aiInfo.rulesGenerator.obeyPreferableDistances = UFEEditorGUILayout.Toggle("Use Range Filters", aiInfo.rulesGenerator.obeyPreferableDistances, aiInfo);
                                }
                                EditorGUI.EndDisabledGroup();
                                if (!aiInfo.advancedOptions.reactionParameters.enableDistanceFilter) aiInfo.rulesGenerator.obeyPreferableDistances = false;

                                aiInfo.rulesGenerator.attackFrequency = UFEEditorGUILayout.IntSlider("Attack Frequency:", aiInfo.rulesGenerator.attackFrequency, 0, 6, aiInfo);
                                EditorGUI.indentLevel -= 1;
                            }
                            EditorGUI.EndDisabledGroup();

                            EditorGUILayout.Space();
                            GUILayout.Box("", GUILayout.ExpandWidth(true), GUILayout.Height(1));

                            aiInfo.rulesGenerator.autoBlock = UFEEditorGUILayout.Toggle("Auto Block", aiInfo.rulesGenerator.autoBlock, aiInfo);
                            EditorGUI.BeginDisabledGroup(!aiInfo.rulesGenerator.autoBlock);
                            {
                                EditorGUI.indentLevel += 1;

                                EditorGUI.BeginDisabledGroup(!aiInfo.advancedOptions.reactionParameters.enableHitTypeFilter);
                                {
                                    aiInfo.rulesGenerator.obeyHitType = UFEEditorGUILayout.Toggle("Use Hit Type Filters", aiInfo.rulesGenerator.obeyHitType, aiInfo);
                                }
                                EditorGUI.EndDisabledGroup();
                                if (!aiInfo.advancedOptions.reactionParameters.enableHitTypeFilter) aiInfo.rulesGenerator.obeyHitType = false;

                                string adverb = aiInfo.rulesGenerator.obeyHitType ? "Accuracy" : "Frequency";
                                aiInfo.rulesGenerator.standBlockAccuracy = UFEEditorGUILayout.IntSlider("Stand Block " + adverb + ":", aiInfo.rulesGenerator.standBlockAccuracy, 0, 6, aiInfo);
                                aiInfo.rulesGenerator.crouchBlockAccuracy = UFEEditorGUILayout.IntSlider("Crouch Block " + adverb + ":", aiInfo.rulesGenerator.crouchBlockAccuracy, 0, 6, aiInfo);
                                aiInfo.rulesGenerator.jumpBlockAccuracy = UFEEditorGUILayout.IntSlider("Jump Block Frequency:", aiInfo.rulesGenerator.jumpBlockAccuracy, 0, 6, aiInfo);
                                EditorGUI.indentLevel -= 1;
                            }
                            EditorGUI.EndDisabledGroup();

                            EditorGUILayout.Space();
                            GUILayout.Box("", GUILayout.ExpandWidth(true), GUILayout.Height(1));
                            EditorGUILayout.Space();

                            aiInfo.rulesGenerator.debugToggle = UFEEditorGUILayout.Foldout(aiInfo.rulesGenerator.debugToggle, "Generated Fuzzy Rules", aiInfo);
                            if (aiInfo.rulesGenerator.debugToggle)
                            {
                                List<string> fuzzyRules = aiInfo.rulesGenerator.GenerateRules();
                                EditorGUILayout.BeginVertical();
                                {
                                    EditorGUI.indentLevel -= 1;
                                    if (fuzzyRules.Count > 0)
                                    {
                                        foreach (string rule in fuzzyRules)
                                        {
                                            EditorGUILayout.HelpBox(rule, MessageType.None);
                                            EditorGUILayout.Space();
                                        }
                                    }
                                    else
                                    {
                                        EditorGUILayout.HelpBox("NO VALID RULES", MessageType.None);
                                        EditorGUILayout.Space();
                                    }

                                    EditorGUI.indentLevel += 1;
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

                // Custom Rules
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
                {
                    EditorGUILayout.BeginHorizontal();
                    {
                        customRulesOptions = UFEEditorGUILayout.Foldout(customRulesOptions, "Custom Rules (" + aiInfo.aiRules.Length + ")", null);

                        if (GUILayout.Button("", "PaneOptions"))
                        {
                            UFEGUILayout.PaneOptions(aiInfo, aiInfo.aiRules,
                                delegate (AIRule[] newElement)
                                {
                                    aiInfo.aiRules = newElement;
                                },
                                "ai:customrules"
                            );
                        }
                    }
                    EditorGUILayout.EndHorizontal();

                    if (customRulesOptions)
                    {
                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                        {
                            EditorGUILayout.Space();
                            EditorGUI.indentLevel += 1;
                            EditorGUILayout.Space();

                            //EditorGUI.indentLevel += 1;
                            for (int i = 0; i < aiInfo.aiRules.Length; i++)
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                                {
                                    EditorGUILayout.Space();
                                    EditorGUIUtility.labelWidth = 110;
                                    EditorGUILayout.BeginHorizontal();
                                    {
                                        aiInfo.aiRules[i].ruleName = UFEEditorGUILayout.TextField("Rule Name:",
                                            aiInfo.aiRules[i].ruleName == "" || aiInfo.aiRules[i].ruleName == null ? "Rule " + (i + 1) : aiInfo.aiRules[i].ruleName, aiInfo);
                                        if (GUILayout.Button("", "PaneOptions"))
                                        {
                                            UFEGUILayout.PaneOptions<AIRule>(aiInfo, aiInfo.aiRules, aiInfo.aiRules[i], delegate (AIRule[] newElement) { aiInfo.aiRules = newElement; });
                                        }
                                    }
                                    EditorGUILayout.EndHorizontal();
                                    EditorGUIUtility.labelWidth = 150;

                                    EditorGUILayout.Space();
                                    aiInfo.aiRules[i].eventsToggle = UFEEditorGUILayout.Foldout(aiInfo.aiRules[i].eventsToggle, "Events (" + aiInfo.aiRules[i].events.Length + ")", aiInfo);
                                    if (aiInfo.aiRules[i].eventsToggle)
                                    {
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                        {
                                            EditorGUI.indentLevel += 1;
                                            EditorGUILayout.Space();

                                            for (int j = 0; j < aiInfo.aiRules[i].events.Length; j++)
                                            {
                                                EditorGUILayout.Space();
                                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                                {
                                                    EditorGUILayout.Space();
                                                    EditorGUILayout.BeginHorizontal();
                                                    {
                                                        EditorGUIUtility.labelWidth = 220;
                                                        aiInfo.aiRules[i].events[j].boolean = (AIBoolean)UFEEditorGUILayout.EnumPopup("Valid when all conditions are", aiInfo.aiRules[i].events[j].boolean, aiInfo);
                                                        EditorGUIUtility.labelWidth = 160;
                                                        if (GUILayout.Button("", "PaneOptions"))
                                                        {
                                                            UFEGUILayout.PaneOptions<AIEvent>(aiInfo, aiInfo.aiRules[i].events, aiInfo.aiRules[i].events[j], delegate (AIEvent[] newElement) { aiInfo.aiRules[i].events = newElement; });
                                                        }
                                                    }
                                                    EditorGUILayout.EndHorizontal();

                                                    EditorGUILayout.Space();
                                                    aiInfo.aiRules[i].events[j].enabled = UFEEditorGUILayout.Toggle("Enabled", aiInfo.aiRules[i].events[j].enabled, aiInfo);

                                                    EditorGUI.BeginDisabledGroup(!aiInfo.aiRules[i].events[j].enabled);
                                                    {
                                                        aiInfo.aiRules[i].events[j].conditionsToggle = UFEEditorGUILayout.Foldout(aiInfo.aiRules[i].events[j].conditionsToggle, "Conditions (" + aiInfo.aiRules[i].events[j].conditions.Length + ")", aiInfo);
                                                        if (aiInfo.aiRules[i].events[j].conditionsToggle)
                                                        {
                                                            for (int m = 0; m < aiInfo.aiRules[i].events[j].conditions.Length; m++)
                                                            {
                                                                EditorGUILayout.Space();
                                                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                                                {
                                                                    EditorGUILayout.Space();
                                                                    EditorGUILayout.BeginHorizontal();
                                                                    {
                                                                        EditorGUIUtility.labelWidth = 210;
                                                                        aiInfo.aiRules[i].events[j].conditions[m].boolean = (AIBoolean)UFEEditorGUILayout.EnumPopup("Valid when condition is", aiInfo.aiRules[i].events[j].conditions[m].boolean, aiInfo);
                                                                        EditorGUIUtility.labelWidth = 160;
                                                                        if (GUILayout.Button("", "PaneOptions"))
                                                                        {
                                                                            UFEGUILayout.PaneOptions<AICondition>(aiInfo, aiInfo.aiRules[i].events[j].conditions, aiInfo.aiRules[i].events[j].conditions[m], delegate (AICondition[] newElement) { aiInfo.aiRules[i].events[j].conditions = newElement; });
                                                                        }
                                                                    }
                                                                    EditorGUILayout.EndHorizontal();

                                                                    EditorGUILayout.Space();
                                                                    aiInfo.aiRules[i].events[j].conditions[m].enabled = UFEEditorGUILayout.Toggle("Enabled", aiInfo.aiRules[i].events[j].conditions[m].enabled, aiInfo);
                                                                    EditorGUI.BeginDisabledGroup(!aiInfo.aiRules[i].events[j].conditions[m].enabled);
                                                                    {
                                                                        aiInfo.aiRules[i].events[j].conditions[m].targetCharacter = (TargetCharacter)UFEEditorGUILayout.EnumPopup("Target:", aiInfo.aiRules[i].events[j].conditions[m].targetCharacter, aiInfo);
                                                                        aiInfo.aiRules[i].events[j].conditions[m].conditionType = (AIConditionType)UFEEditorGUILayout.EnumPopup("Condition Type:", aiInfo.aiRules[i].events[j].conditions[m].conditionType, aiInfo);

                                                                        if (aiInfo.aiRules[i].events[j].conditions[m].conditionType == AIConditionType.Attacking)
                                                                        {
                                                                            EditorGUIUtility.labelWidth = 180;
                                                                            aiInfo.aiRules[i].events[j].conditions[m].moveFrameData = (CurrentFrameData)UFEEditorGUILayout.EnumPopup("Current Frame Data:", aiInfo.aiRules[i].events[j].conditions[m].moveFrameData, aiInfo);
                                                                            if (aiInfo.advancedOptions.reactionParameters.enableDamageFilter) aiInfo.aiRules[i].events[j].conditions[m].moveDamage = (AIDamage)UFEEditorGUILayout.EnumPopup("Damage:", aiInfo.aiRules[i].events[j].conditions[m].moveDamage, aiInfo);
                                                                            EditorGUIUtility.labelWidth = 150;
                                                                            MoveClassificationGroup(aiInfo.aiRules[i].events[j].conditions[m].moveClassification);

                                                                        }
                                                                        else if (aiInfo.aiRules[i].events[j].conditions[m].conditionType == AIConditionType.HealthStatus)
                                                                        {
                                                                            aiInfo.aiRules[i].events[j].conditions[m].healthStatus = (HealthStatus)UFEEditorGUILayout.EnumPopup("Health:", aiInfo.aiRules[i].events[j].conditions[m].healthStatus, aiInfo);

                                                                        }
                                                                        else if (aiInfo.aiRules[i].events[j].conditions[m].conditionType == AIConditionType.GaugeStatus)
                                                                        {
                                                                            aiInfo.aiRules[i].events[j].conditions[m].gaugeStatus = (GaugeUsage)UFEEditorGUILayout.EnumPopup("Gauge:", aiInfo.aiRules[i].events[j].conditions[m].gaugeStatus, aiInfo);

                                                                        }
                                                                        else if (aiInfo.aiRules[i].events[j].conditions[m].conditionType == AIConditionType.HorizontalMovement)
                                                                        {
                                                                            aiInfo.aiRules[i].events[j].conditions[m].horizontalMovement = (AIHorizontalMovement)UFEEditorGUILayout.EnumPopup("Direction:", aiInfo.aiRules[i].events[j].conditions[m].horizontalMovement, aiInfo);
                                                                            if (aiInfo.aiRules[i].events[j].conditions[m].horizontalMovement != AIHorizontalMovement.Still)
                                                                            {
                                                                                aiInfo.aiRules[i].events[j].conditions[m].movementSpeed = (AIMovementSpeed)UFEEditorGUILayout.EnumPopup("Movement Speed:", aiInfo.aiRules[i].events[j].conditions[m].movementSpeed, aiInfo);
                                                                            }

                                                                        }
                                                                        else if (aiInfo.aiRules[i].events[j].conditions[m].conditionType == AIConditionType.VerticalMovement)
                                                                        {
                                                                            aiInfo.aiRules[i].events[j].conditions[m].verticalMovement = (AIVerticalMovement)UFEEditorGUILayout.EnumPopup("Direction:", aiInfo.aiRules[i].events[j].conditions[m].verticalMovement, aiInfo);
                                                                            if (aiInfo.aiRules[i].events[j].conditions[m].verticalMovement == AIVerticalMovement.Jumping)
                                                                            {
                                                                                aiInfo.aiRules[i].events[j].conditions[m].jumping = (JumpArc)UFEEditorGUILayout.EnumPopup("Jump Arc:", aiInfo.aiRules[i].events[j].conditions[m].jumping, aiInfo);
                                                                            }

                                                                        }
                                                                        else if (aiInfo.aiRules[i].events[j].conditions[m].conditionType == AIConditionType.Distance)
                                                                        {
                                                                            aiInfo.aiRules[i].events[j].conditions[m].playerDistance = (CharacterDistance)UFEEditorGUILayout.EnumPopup("Proximity:", aiInfo.aiRules[i].events[j].conditions[m].playerDistance, aiInfo);

                                                                        }
                                                                        else if (aiInfo.aiRules[i].events[j].conditions[m].conditionType == AIConditionType.Blocking)
                                                                        {
                                                                            aiInfo.aiRules[i].events[j].conditions[m].blocking = (AIBlocking)UFEEditorGUILayout.EnumPopup("Blocking State:", aiInfo.aiRules[i].events[j].conditions[m].blocking, aiInfo);
                                                                        }
                                                                    }
                                                                    EditorGUI.EndDisabledGroup();

                                                                    EditorGUILayout.Space();
                                                                }
                                                                EditorGUILayout.EndVertical();
                                                            }
                                                            EditorGUILayout.Space();
                                                            if (UFEGUILayout.StyledButton("New Condition", aiInfo))
                                                                aiInfo.aiRules[i].events[j].conditions = UFEGUILayout.AddElement<AICondition>(aiInfo.aiRules[i].events[j].conditions, null);

                                                        }
                                                    }
                                                    EditorGUI.EndDisabledGroup();

                                                }
                                                EditorGUILayout.EndVertical();
                                            }
                                            EditorGUILayout.Space();
                                            if (UFEGUILayout.StyledButton("New Event", aiInfo))
                                                aiInfo.aiRules[i].events = UFEGUILayout.AddElement<AIEvent>(aiInfo.aiRules[i].events, null);

                                            EditorGUI.indentLevel -= 1;
                                            EditorGUILayout.Space();

                                        }
                                        EditorGUILayout.EndVertical();
                                    }

                                    aiInfo.aiRules[i].reactionsToggle = UFEEditorGUILayout.Foldout(aiInfo.aiRules[i].reactionsToggle, "Reactions (" + aiInfo.aiRules[i].reactions.Length + ")", aiInfo);
                                    if (aiInfo.aiRules[i].reactionsToggle)
                                    {
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                        {
                                            EditorGUILayout.Space();
                                            EditorGUI.indentLevel += 1;
                                            EditorGUIUtility.labelWidth = 180;

                                            for (int j = 0; j < aiInfo.aiRules[i].reactions.Length; j++)
                                            {
                                                EditorGUILayout.Space();
                                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                                {
                                                    EditorGUILayout.Space();
                                                    EditorGUILayout.BeginHorizontal();
                                                    {
                                                        aiInfo.aiRules[i].reactions[j].reactionType = (AIReactionType)UFEEditorGUILayout.EnumPopup("Reaction Type:", aiInfo.aiRules[i].reactions[j].reactionType, aiInfo);

                                                        if (GUILayout.Button("", "PaneOptions"))
                                                        {
                                                            UFEGUILayout.PaneOptions<AIReaction>(aiInfo, aiInfo.aiRules[i].reactions, aiInfo.aiRules[i].reactions[j], delegate (AIReaction[] newElement) { aiInfo.aiRules[i].reactions = newElement; });
                                                        }
                                                    }
                                                    EditorGUILayout.EndHorizontal();
                                                    if (aiInfo.aiRules[i].reactions[j].reactionType == AIReactionType.PlayMove)
                                                    {
                                                        if (aiInfo.advancedOptions.reactionParameters.enableDamageFilter) aiInfo.aiRules[i].reactions[j].moveDamage = (AIDamage)UFEEditorGUILayout.EnumPopup("Damage:", aiInfo.aiRules[i].reactions[j].moveDamage, aiInfo);
                                                        MoveClassificationGroup(aiInfo.aiRules[i].reactions[j].moveClassification);
                                                        /*
                                                    }else if (aiInfo.aiRules[i].reactions[j].reactionType == AIReactionType.PressButton){
                                                        aiInfo.aiRules[i].reactions[j].buttonPress = (ButtonPress)UFEEditorGUILayout.EnumPopup("Button:",aiInfo.aiRules[i].reactions[j].buttonPress, UFEEditorUIStyle.EnumStyle);
                                                    }else if (aiInfo.aiRules[i].reactions[j].reactionType == AIReactionType.PlaySpecificMove){
                                                        aiInfo.aiRules[i].reactions[j].specificMove = (MoveInfo) EditorGUILayout.ObjectField("Move:", aiInfo.aiRules[i].reactions[j].specificMove, typeof(MoveInfo), false);
                                                    */
                                                    }
                                                    else if (aiInfo.aiRules[i].reactions[j].reactionType == AIReactionType.ChangeBehavior)
                                                    {
                                                        aiInfo.aiRules[i].reactions[j].behavior = (AIBehavior)UFEEditorGUILayout.EnumPopup("Behavior:", aiInfo.aiRules[i].reactions[j].behavior, aiInfo);
                                                    }

                                                    EditorGUILayout.Space();
                                                    aiInfo.aiRules[i].reactions[j].desirability = (AIDesirability)UFEEditorGUILayout.EnumPopup("Desirability:", aiInfo.aiRules[i].reactions[j].desirability, aiInfo);
                                                    EditorGUILayout.Space();
                                                }
                                                EditorGUILayout.EndVertical();
                                                EditorGUILayout.Space();
                                            }
                                            EditorGUIUtility.labelWidth = 150;

                                            if (UFEGUILayout.StyledButton("New Reaction", aiInfo))
                                                aiInfo.aiRules[i].reactions = UFEGUILayout.AddElement<AIReaction>(aiInfo.aiRules[i].reactions, null);


                                            EditorGUI.indentLevel -= 1;
                                        }
                                        EditorGUILayout.EndVertical();
                                    }

                                    EditorGUILayout.Space();
                                    List<string> debug = aiInfo.aiRules[i].ToDebugInformation();
                                    aiInfo.aiRules[i].debugToggle = UFEEditorGUILayout.Foldout(aiInfo.aiRules[i].debugToggle, "Generated Fuzzy Rules (" + debug.Count + ")", aiInfo);

                                    if (aiInfo.aiRules[i].debugToggle)
                                    {
                                        EditorGUILayout.BeginVertical();
                                        {
                                            EditorGUI.indentLevel += 1;
                                            if (debug.Count > 0)
                                            {
                                                foreach (string rule in debug)
                                                {
                                                    EditorGUILayout.HelpBox(rule, MessageType.None);
                                                    EditorGUILayout.Space();
                                                }
                                            }
                                            else
                                            {
                                                EditorGUILayout.HelpBox("NO VALID RULES", MessageType.None);
                                                EditorGUILayout.Space();
                                            }

                                            EditorGUI.indentLevel -= 1;
                                        }
                                        EditorGUILayout.EndVertical();
                                    }

                                    EditorGUILayout.Space();
                                }
                                EditorGUILayout.EndVertical();
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.Space();
                            if (UFEGUILayout.StyledButton("New Rule", aiInfo))
                                aiInfo.aiRules = UFEGUILayout.AddElement<AIRule>(aiInfo.aiRules, new AIRule());

                            EditorGUILayout.Space();
                            EditorGUI.indentLevel -= 1;

                        }
                        EditorGUILayout.EndVertical();
                    }

                }
                EditorGUILayout.EndVertical();


                // AI DEFINITIONS:
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
                {
                    EditorGUILayout.BeginHorizontal();
                    {
                        aiDefinitionsOptions = UFEEditorGUILayout.Foldout(aiDefinitionsOptions, "Definitions", null);
                        if (GUILayout.Button("", "PaneOptions"))
                        {
                            UFEGUILayout.PaneOptions(aiInfo, aiInfo.aiDefinitions,
                                delegate (AIDefinitions newElement)
                                {
                                    aiInfo.aiDefinitions = newElement;
                                },
                                "ai:definitions"
                            );
                        }
                    }
                    EditorGUILayout.EndHorizontal();

                    if (aiDefinitionsOptions)
                    {
                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                        {
                            EditorGUI.indentLevel += 1;

                            EditorGUIUtility.labelWidth = 180;
                            // DAMAGE:
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    aiDefinitionsDamageOptions = UFEEditorGUILayout.Foldout(aiDefinitionsDamageOptions, "Damage", null);
                                }
                                EditorGUILayout.EndHorizontal();

                                if (aiDefinitionsDamageOptions)
                                {
                                    EditorGUI.indentLevel += 1;
                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                    {
                                        EditorGUILayout.Space();
                                        aiInfo.aiDefinitions.damage.veryWeak = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("Very Weak:", aiInfo.aiDefinitions.damage.veryWeak, 0f, 1f, aiInfo));
                                        aiInfo.aiDefinitions.damage.weak = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("Weak:", aiInfo.aiDefinitions.damage.weak, 0f, 1f, aiInfo));
                                        aiInfo.aiDefinitions.damage.medium = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("Medium:", aiInfo.aiDefinitions.damage.medium, 0f, 1f, aiInfo));
                                        aiInfo.aiDefinitions.damage.strong = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("Strong:", aiInfo.aiDefinitions.damage.strong, 0f, 1f, aiInfo));
                                        aiInfo.aiDefinitions.damage.veryStrong = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("Very Strong:", aiInfo.aiDefinitions.damage.veryStrong, 0f, 1f, aiInfo));
                                        EditorGUILayout.Space();
                                    }
                                    EditorGUILayout.EndVertical();
                                    EditorGUI.indentLevel -= 1;
                                    EditorGUILayout.Space();
                                }
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                            EditorGUILayout.Space();

                            // DISTANCE:
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    aiDefinitionsDistanceOptions = UFEEditorGUILayout.Foldout(aiDefinitionsDistanceOptions, "Distance", null);
                                }
                                EditorGUILayout.EndHorizontal();

                                if (aiDefinitionsDistanceOptions)
                                {
                                    EditorGUI.indentLevel += 1;
                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                    {
                                        EditorGUILayout.Space();
                                        aiInfo.aiDefinitions.distance.veryClose = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("Very Close:", aiInfo.aiDefinitions.distance.veryClose, 0f, 1f, aiInfo));
                                        aiInfo.aiDefinitions.distance.close = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("Close:", aiInfo.aiDefinitions.distance.close, 0f, 1f, aiInfo));
                                        aiInfo.aiDefinitions.distance.mid = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("Mid:", aiInfo.aiDefinitions.distance.mid, 0f, 1f, aiInfo));
                                        aiInfo.aiDefinitions.distance.far = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("Far:", aiInfo.aiDefinitions.distance.far, 0f, 1f, aiInfo));
                                        aiInfo.aiDefinitions.distance.veryFar = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("Very Far:", aiInfo.aiDefinitions.distance.veryFar, 0f, 1f, aiInfo));
                                        EditorGUILayout.Space();
                                    }
                                    EditorGUILayout.EndVertical();
                                    EditorGUI.indentLevel -= 1;
                                    EditorGUILayout.Space();
                                }
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                            EditorGUILayout.Space();


                            // DESIRABILITY:
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    aiDefinitionsDesirabilityOptions = UFEEditorGUILayout.Foldout(aiDefinitionsDesirabilityOptions, "Desirability", null);
                                }
                                EditorGUILayout.EndHorizontal();

                                if (aiDefinitionsDesirabilityOptions)
                                {
                                    EditorGUI.indentLevel += 1;
                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                    {
                                        EditorGUILayout.Space();
                                        aiInfo.aiDefinitions.desirability.theWorstOption = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("The Worst Option:", aiInfo.aiDefinitions.desirability.theWorstOption, 0f, 1f, aiInfo));
                                        aiInfo.aiDefinitions.desirability.veryUndesirable = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("Very Undesirable:", aiInfo.aiDefinitions.desirability.veryUndesirable, 0f, 1f, aiInfo));
                                        aiInfo.aiDefinitions.desirability.undesirable = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("Undesirable:", aiInfo.aiDefinitions.desirability.undesirable, 0f, 1f, aiInfo));
                                        aiInfo.aiDefinitions.desirability.notBad = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("Not Bad:", aiInfo.aiDefinitions.desirability.notBad, 0f, 1f, aiInfo));
                                        aiInfo.aiDefinitions.desirability.desirable = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("Desirable:", aiInfo.aiDefinitions.desirability.desirable, 0f, 1f, aiInfo));
                                        aiInfo.aiDefinitions.desirability.veryDesirable = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("Very Desirable:", aiInfo.aiDefinitions.desirability.veryDesirable, 0f, 1f, aiInfo));
                                        aiInfo.aiDefinitions.desirability.theBestOption = Mathf.Clamp01((float)UFEEditorGUILayout.Slider("The Best Option:", aiInfo.aiDefinitions.desirability.theBestOption, 0f, 1f, aiInfo));
                                        EditorGUILayout.Space();
                                    }
                                    EditorGUILayout.EndVertical();
                                    EditorGUI.indentLevel -= 1;
                                    EditorGUILayout.Space();
                                }
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                            EditorGUILayout.Space();


                            // HEALTH:
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    aiDefinitionsHealthOptions = UFEEditorGUILayout.Foldout(aiDefinitionsHealthOptions, "Health", null);
                                }
                                EditorGUILayout.EndHorizontal();

                                if (aiDefinitionsHealthOptions)
                                {
                                    EditorGUI.indentLevel += 1;
                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                    {
                                        EditorGUILayout.Space();
                                        aiInfo.aiDefinitions.health.healthy = Mathf.Clamp01(0.01f * UFEEditorGUILayout.IntSlider("Healthy:", Mathf.RoundToInt(100f * aiInfo.aiDefinitions.health.healthy), 0, 100, aiInfo));
                                        aiInfo.aiDefinitions.health.scratched = Mathf.Clamp01(0.01f * UFEEditorGUILayout.IntSlider("Scratched:", Mathf.RoundToInt(100f * aiInfo.aiDefinitions.health.scratched), 0, 100, aiInfo));
                                        aiInfo.aiDefinitions.health.lightlyWounded = Mathf.Clamp01(0.01f * UFEEditorGUILayout.IntSlider("Lightly Wounded:", Mathf.RoundToInt(100f * aiInfo.aiDefinitions.health.lightlyWounded), 0, 100, aiInfo));
                                        aiInfo.aiDefinitions.health.moderatelyWounded = Mathf.Clamp01(0.01f * UFEEditorGUILayout.IntSlider("Moderately Wounded:", Mathf.RoundToInt(100f * aiInfo.aiDefinitions.health.moderatelyWounded), 0, 100, aiInfo));
                                        aiInfo.aiDefinitions.health.seriouslyWounded = Mathf.Clamp01(0.01f * UFEEditorGUILayout.IntSlider("Seriously Wounded:", Mathf.RoundToInt(100f * aiInfo.aiDefinitions.health.seriouslyWounded), 0, 100, aiInfo));
                                        aiInfo.aiDefinitions.health.criticallyWounded = Mathf.Clamp01(0.01f * UFEEditorGUILayout.IntSlider("Critically Wounded:", Mathf.RoundToInt(100f * aiInfo.aiDefinitions.health.criticallyWounded), 0, 100, aiInfo));
                                        aiInfo.aiDefinitions.health.almostDead = Mathf.Clamp01(0.01f * UFEEditorGUILayout.IntSlider("Almost Dead:", Mathf.RoundToInt(100f * aiInfo.aiDefinitions.health.almostDead), 0, 100, aiInfo));
                                        aiInfo.aiDefinitions.health.dead = Mathf.Clamp01(0.01f * UFEEditorGUILayout.IntSlider("Dead:", Mathf.RoundToInt(100f * aiInfo.aiDefinitions.health.dead), 0, 100, aiInfo));
                                        EditorGUILayout.Space();
                                    }
                                    EditorGUILayout.EndVertical();
                                    EditorGUI.indentLevel -= 1;
                                    EditorGUILayout.Space();
                                }
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                            EditorGUILayout.Space();

                            // SPEED:
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    aiDefinitionsSpeedOptions = UFEEditorGUILayout.Foldout(aiDefinitionsSpeedOptions, "Movement Speed", null);
                                }
                                EditorGUILayout.EndHorizontal();

                                if (aiDefinitionsSpeedOptions)
                                {
                                    EditorGUI.indentLevel += 1;
                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                    {
                                        EditorGUILayout.Space();
                                        aiInfo.aiDefinitions.speed.verySlow = (float)UFEEditorGUILayout.Slider("Very Slow:", aiInfo.aiDefinitions.speed.verySlow, 0f, 100f, aiInfo);
                                        aiInfo.aiDefinitions.speed.slow = (float)UFEEditorGUILayout.Slider("Slow:", aiInfo.aiDefinitions.speed.slow, 0f, 100f, aiInfo);
                                        aiInfo.aiDefinitions.speed.normal = (float)UFEEditorGUILayout.Slider("Normal:", aiInfo.aiDefinitions.speed.normal, 0f, 100f, aiInfo);
                                        aiInfo.aiDefinitions.speed.fast = (float)UFEEditorGUILayout.Slider("Fast:", aiInfo.aiDefinitions.speed.fast, 0f, 100f, aiInfo);
                                        aiInfo.aiDefinitions.speed.veryFast = (float)UFEEditorGUILayout.Slider("Very Fast:", aiInfo.aiDefinitions.speed.veryFast, 0f, 100f, aiInfo);
                                        EditorGUILayout.Space();
                                    }
                                    EditorGUILayout.EndVertical();
                                    EditorGUI.indentLevel -= 1;
                                    EditorGUILayout.Space();
                                }
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                            EditorGUILayout.Space();

                            EditorGUIUtility.labelWidth = 150;

                        }
                        EditorGUILayout.EndVertical();
                    }
                }
                EditorGUILayout.EndVertical();


                // Advanced Options
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
                {
                    EditorGUILayout.BeginHorizontal();
                    {
                        aiAdvancedOptions = UFEEditorGUILayout.Foldout(aiAdvancedOptions, "Advanced Options", null);
                        if (GUILayout.Button("", "PaneOptions"))
                        {
                            UFEGUILayout.PaneOptions(aiInfo, aiInfo.advancedOptions,
                                delegate (AIAdvancedOptions newElement)
                                {
                                    aiInfo.advancedOptions = newElement;
                                },
                                "ai:advancedoptions"
                            );
                        }
                    }
                    EditorGUILayout.EndHorizontal();

                    if (aiAdvancedOptions)
                    {
                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                        {
                            EditorGUILayout.Space();
                            EditorGUI.indentLevel += 1;
                            UFEGUILayout.SubGroupTitle("Intervals");
                            EditorGUIUtility.labelWidth = 200;
                            aiInfo.advancedOptions.timeBetweenDecisions = (float)UFEEditorGUILayout.Slider("Time Between Decisions:", aiInfo.advancedOptions.timeBetweenDecisions, 0f, 0.5f, aiInfo);
                            aiInfo.advancedOptions.timeBetweenActions = (float)UFEEditorGUILayout.Slider("Time Between Actions:", aiInfo.advancedOptions.timeBetweenActions, 0f, 0.5f, aiInfo);
                            aiInfo.advancedOptions.movementDuration = (float)UFEEditorGUILayout.Slider("Directional Padding:", aiInfo.advancedOptions.movementDuration, 0f, 2f, aiInfo);

                            EditorGUILayout.Space();
                            UFEGUILayout.SubGroupTitle("Behavior");
                            EditorGUIUtility.labelWidth = 160;
                            aiInfo.advancedOptions.ruleCompliance = (float)UFEEditorGUILayout.Slider("Rule Compliance:", aiInfo.advancedOptions.ruleCompliance, 0f, 1f, aiInfo);
                            aiInfo.advancedOptions.aggressiveness = (float)UFEEditorGUILayout.Slider("Aggressiveness:", aiInfo.advancedOptions.aggressiveness, 0.1f, 0.9f, aiInfo);
                            aiInfo.advancedOptions.comboEfficiency = (float)UFEEditorGUILayout.Slider("Combo Efficiency:", aiInfo.advancedOptions.comboEfficiency, 0f, 1f, aiInfo);
                            aiInfo.advancedOptions.defaultDesirability = (AIDesirability)UFEEditorGUILayout.EnumPopup("Default Desarability:", aiInfo.advancedOptions.defaultDesirability, aiInfo);
                            EditorGUIUtility.labelWidth = 150;

                            EditorGUILayout.Space();
                            UFEGUILayout.SubGroupTitle("Inputs Filters");
                            aiParametersSelfStatusOptions = UFEEditorGUILayout.Foldout(aiParametersSelfStatusOptions, "Self Status Options", null);
                            if (aiParametersSelfStatusOptions)
                            {
                                EditorGUI.indentLevel += 1;
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                {
                                    EditorGUILayout.Space();
                                    EditorGUIUtility.labelWidth = 280;
                                    aiInfo.advancedOptions.reactionParameters.inputWhenDown = UFEEditorGUILayout.Toggle("Attempt inputs when down:", aiInfo.advancedOptions.reactionParameters.inputWhenDown, aiInfo);
                                    aiInfo.advancedOptions.reactionParameters.inputWhenBlocking = UFEEditorGUILayout.Toggle("Attempt inputs when blocking:", aiInfo.advancedOptions.reactionParameters.inputWhenBlocking, aiInfo);
                                    aiInfo.advancedOptions.reactionParameters.inputWhenStunned = UFEEditorGUILayout.Toggle("Attempt inputs when stunned:", aiInfo.advancedOptions.reactionParameters.inputWhenStunned, aiInfo);
                                    EditorGUIUtility.labelWidth = 150;
                                    EditorGUILayout.Space();
                                }
                                EditorGUILayout.EndVertical();
                                EditorGUI.indentLevel -= 1;
                                EditorGUILayout.Space();
                            }

                            aiParametersOpponentStatusOptions = UFEEditorGUILayout.Foldout(aiParametersOpponentStatusOptions, "Opponent Status Options", null);
                            if (aiParametersOpponentStatusOptions)
                            {
                                EditorGUI.indentLevel += 1;
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                {
                                    EditorGUILayout.Space();
                                    EditorGUIUtility.labelWidth = 280;
                                    aiInfo.advancedOptions.reactionParameters.attackWhenEnemyIsDown = UFEEditorGUILayout.Toggle("Attack when enemy is down:", aiInfo.advancedOptions.reactionParameters.attackWhenEnemyIsDown, aiInfo);
                                    aiInfo.advancedOptions.reactionParameters.attackWhenEnemyIsBlocking = UFEEditorGUILayout.Toggle("Attack while enemy is blocking:", aiInfo.advancedOptions.reactionParameters.attackWhenEnemyIsBlocking, aiInfo);
                                    aiInfo.advancedOptions.reactionParameters.stopBlockingWhenEnemyIsStunned = UFEEditorGUILayout.Toggle("Stop blocking while enemy is stunned:", aiInfo.advancedOptions.reactionParameters.stopBlockingWhenEnemyIsStunned, aiInfo);
                                    EditorGUIUtility.labelWidth = 150;
                                    EditorGUILayout.Space();
                                }
                                EditorGUILayout.EndVertical();
                                EditorGUI.indentLevel -= 1;
                                EditorGUILayout.Space();
                            }

                            aiParametersAttackInformationOptions = UFEEditorGUILayout.Foldout(aiParametersAttackInformationOptions, "Attack Options", null);
                            if (aiParametersAttackInformationOptions)
                            {
                                EditorGUI.indentLevel += 1;
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                {
                                    EditorGUILayout.Space();
                                    EditorGUIUtility.labelWidth = 280;
                                    aiInfo.advancedOptions.reactionParameters.enableAttackTypeFilter = UFEEditorGUILayout.Toggle("Enable \"Attack Type\" Filters", aiInfo.advancedOptions.reactionParameters.enableAttackTypeFilter, aiInfo);
                                    aiInfo.advancedOptions.reactionParameters.enableGaugeFilter = UFEEditorGUILayout.Toggle("Enable \"Gauge\" Filters", aiInfo.advancedOptions.reactionParameters.enableGaugeFilter, aiInfo);
                                    aiInfo.advancedOptions.reactionParameters.enableDamageFilter = UFEEditorGUILayout.Toggle("Enable \"Damage\" Filters", aiInfo.advancedOptions.reactionParameters.enableDamageFilter, aiInfo);
                                    aiInfo.advancedOptions.reactionParameters.enableDistanceFilter = UFEEditorGUILayout.Toggle("Enable \"Range\" Filters", aiInfo.advancedOptions.reactionParameters.enableDistanceFilter, aiInfo);
                                    aiInfo.advancedOptions.reactionParameters.enableHitConfirmTypeFilter = UFEEditorGUILayout.Toggle("Enable \"Hit Confirm Type\" Filters", aiInfo.advancedOptions.reactionParameters.enableHitConfirmTypeFilter, aiInfo);
                                    aiInfo.advancedOptions.reactionParameters.enableAttackSpeedFilter = UFEEditorGUILayout.Toggle("Enable \"Attack Speed\" Filters", aiInfo.advancedOptions.reactionParameters.enableAttackSpeedFilter, aiInfo);
                                    aiInfo.advancedOptions.reactionParameters.enableHitTypeFilter = UFEEditorGUILayout.Toggle("Enable \"Hit Type\" Filters", aiInfo.advancedOptions.reactionParameters.enableHitTypeFilter, aiInfo);

                                    aiInfo.advancedOptions.playRandomMoves = UFEEditorGUILayout.Toggle("Allow random moves to be played", aiInfo.advancedOptions.playRandomMoves, aiInfo);

                                    EditorGUILayout.Space();

                                    EditorGUIUtility.labelWidth = 260;
                                    aiInfo.advancedOptions.buttonSequenceInterval = UFEEditorGUILayout.IntField("Button Sequence Interval (frames):", Mathf.Max(1, aiInfo.advancedOptions.buttonSequenceInterval), aiInfo);
                                    aiInfo.advancedOptions.attackDesirabilityCalculation = (AIAttackDesirabilityCalculation)UFEEditorGUILayout.EnumPopup("Attack Desirability System:", aiInfo.advancedOptions.attackDesirabilityCalculation, aiInfo);
                                    EditorGUIUtility.labelWidth = 150;

                                    EditorGUILayout.Space();

                                }
                                EditorGUILayout.EndVertical();
                                EditorGUI.indentLevel -= 1;
                                EditorGUILayout.Space();
                            }

                            EditorGUI.indentLevel -= 1;
                            EditorGUILayout.Space();
                        }
                        EditorGUILayout.EndVertical();
                    }
                }
                EditorGUILayout.EndVertical();


                // Generated Fuzzy Rules
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
                {
                    EditorGUILayout.BeginHorizontal();
                    {
                        aiDebugInformation = UFEEditorGUILayout.Foldout(aiDebugInformation, "Generated Fuzzy Rules (" + debugInformation.Count + ")", null);
                        UFEGUILayout.PaneOptions("ai:generatedfuzzyrules");
                    }
                    EditorGUILayout.EndHorizontal();

                    if (aiDebugInformation)
                    {
                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                        {
                            if (UFEGUILayout.StyledButton("Refresh"))
                            {
                                try
                                {
                                    aiInfo.GenerateInferenceSystem();
                                    debugInformation.Clear();


                                    string generatedRulePrefix = "Generated Rule: ";
                                    string userRulePrefix = "User Rule: ";
                                    int suffix = 1;

                                    // Retrieve the debug information of the fuzzy rules generated automatically
                                    foreach (string fuzzyRule in aiInfo.rulesGenerator.ToDebugInformation())
                                    {
                                        if (!string.IsNullOrEmpty(fuzzyRule))
                                        {
                                            string rulename = generatedRulePrefix + suffix;

                                            debugInformation.Add(
                                                rulename + "\n" +
                                                new string('-', Mathf.Max(50, rulename.Length + 20)) + "\n" +
                                                fuzzyRule
                                                );

                                            ++suffix;
                                        }
                                    }

                                    // Retrieve the debug information of the fuzzy rules generated by the user
                                    foreach (AIRule rule in aiInfo.aiRules)
                                    {
                                        if (rule != null && !string.IsNullOrEmpty(rule.ruleName))
                                        {
                                            List<string> fuzzyRules = rule.ToDebugInformation();
                                            int count = fuzzyRules.Count;

                                            for (int i = 0; i < count; ++i)
                                            {
                                                string fuzzyRule = fuzzyRules[i];
                                                if (!string.IsNullOrEmpty(fuzzyRule))
                                                {
                                                    string rulename = userRulePrefix + rule.ruleName;
                                                    if (count > 0)
                                                    {
                                                        rulename = rulename + "_" + (i + 1);
                                                    }

                                                    debugInformation.Add(
                                                        rulename + "\n" +
                                                        new string('-', Mathf.Max(50, rulename.Length + 20)) + "\n" +
                                                        fuzzyRule
                                                        );
                                                }
                                            }
                                        }
                                    }
                                }
                                catch (System.Exception e)
                                {
                                    debugInformation.Clear();
                                    debugInformation.Add(e.Message + "\n\n" + e.StackTrace);
                                }
                            }

                            foreach (string fuzzyRule in debugInformation)
                            {
                                EditorGUILayout.HelpBox(fuzzyRule, MessageType.None);
                                EditorGUILayout.Space();
                            }

                            EditorGUILayout.Space();

                        }
                        EditorGUILayout.EndVertical();
                    }

                }
                EditorGUILayout.EndVertical();

                // AI DEBUG INFORMATION:
                /*EditorGUIUtility.labelWidth = 180;
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);{
                    if (this.StyledButton("Refresh")){
                        try{
                            aiInfo.GenerateInferenceSystem();
                            debugInformation.Clear();


                            string generatedRulePrefix = "Generated Rule: ";
                            string userRulePrefix = "User Rule: ";
                            int suffix = 1;

                            // Retrieve the debug information of the fuzzy rules generated automatically
                            foreach (string fuzzyRule in aiInfo.rulesGenerator.ToDebugInformation()){
                                if (!string.IsNullOrEmpty(fuzzyRule)){
                                    string rulename = generatedRulePrefix + suffix;

                                    debugInformation.Add(
                                        rulename + "\n" + 
                                        new string('-', Mathf.Max(50, rulename.Length + 20)) + "\n" + 
                                        fuzzyRule
                                    );

                                    ++suffix;
                                }
                            }

                            // Retrieve the debug information of the fuzzy rules generated by the user
                            foreach (AIRule rule in aiInfo.aiRules){
                                if (rule != null && !string.IsNullOrEmpty(rule.ruleName)){
                                    List<string> fuzzyRules = rule.ToDebugInformation();
                                    int count = fuzzyRules.Count;

                                    for (int i = 0; i < count; ++i){
                                        string fuzzyRule = fuzzyRules[i];
                                        if (!string.IsNullOrEmpty(fuzzyRule)){
                                            string rulename = userRulePrefix + rule.ruleName;
                                            if (count > 0){
                                                rulename = rulename + "_" + (i+1);
                                            }

                                            debugInformation.Add(
                                                rulename + "\n" + 
                                                new string('-', Mathf.Max(50, rulename.Length + 20)) + "\n" + 
                                                fuzzyRule
                                            );
                                        }
                                    }
                                }
                            }

                            aiDebugInformation = true;
                        }catch(System.Exception e){
                            debugInformation.Clear();
                            debugInformation.Add(e.Message + "\n\n" + e.StackTrace);
                        }
                    }
                    EditorGUILayout.Space();

                    EditorGUILayout.Space();
                    if (debugInformation != null && debugInformation.Count > 0){
                        EditorGUILayout.BeginHorizontal();{
                            aiDebugInformation = UFEEditorGUILayout.Foldout(aiDebugInformation, "Debug Information (" + debugInformation.Count + " Rules):", UFEEditorUIStyle.FoldStyle);
                        }EditorGUILayout.EndHorizontal();

                        if (aiDebugInformation){
                            EditorGUI.indentLevel += 1;
                            foreach (string fuzzyRule in debugInformation){
                                EditorGUILayout.HelpBox(fuzzyRule, MessageType.None);
                                EditorGUILayout.Space();
                            }
                            EditorGUI.indentLevel -= 1;
                            EditorGUILayout.Space();
                        }
                        EditorGUILayout.Space();
                    }
                }EditorGUILayout.EndVertical();
                */
            }
            EditorGUILayout.EndScrollView();


            Repaint();

            if (GUI.changed)
                ExcelConfig.Changed(aiInfo,autoSave);
        }

        public void MoveClassificationGroup(MoveClassification moveClassification)
        {
            EditorGUIUtility.labelWidth = 180;

            if (aiInfo.advancedOptions.reactionParameters.enableAttackTypeFilter)
            {
                moveClassification.anyAttackType = UFEEditorGUILayout.Toggle("Any Attack Type", moveClassification.anyAttackType, aiInfo);
                EditorGUI.BeginDisabledGroup(moveClassification.anyAttackType);
                {
                    moveClassification.attackType = (AttackType)UFEEditorGUILayout.EnumPopup("Attack Type:", moveClassification.attackType, aiInfo);
                }
                EditorGUI.EndDisabledGroup();
            }

            if (aiInfo.advancedOptions.reactionParameters.enableGaugeFilter)
            {
                moveClassification.gaugeUsage = (GaugeUsage)UFEEditorGUILayout.EnumPopup("Gauge Usage:", moveClassification.gaugeUsage, aiInfo);
            }

            if (aiInfo.advancedOptions.reactionParameters.enableHitTypeFilter)
            {
                moveClassification.anyHitType = UFEEditorGUILayout.Toggle("Any Hit Type", moveClassification.anyHitType, aiInfo);
                EditorGUI.BeginDisabledGroup(moveClassification.anyHitType);
                {
                    moveClassification.hitType = (HitType)UFEEditorGUILayout.EnumPopup("Hit Type:", moveClassification.hitType, aiInfo);
                }
                EditorGUI.EndDisabledGroup();
            }

            if (aiInfo.advancedOptions.reactionParameters.enableHitConfirmTypeFilter)
            {
                moveClassification.anyHitConfirmType = UFEEditorGUILayout.Toggle("Any Hit Confirm Type", moveClassification.anyHitConfirmType, aiInfo);
                EditorGUI.BeginDisabledGroup(moveClassification.anyHitConfirmType);
                {
                    moveClassification.hitConfirmType = (HitConfirmType)UFEEditorGUILayout.EnumPopup("Hit Confirm Type:", moveClassification.hitConfirmType, aiInfo);
                }
                EditorGUI.EndDisabledGroup();
            }

            if (aiInfo.advancedOptions.reactionParameters.enableAttackSpeedFilter)
            {
                moveClassification.startupSpeed = (FrameSpeed)UFEEditorGUILayout.EnumPopup("Startup Speed:", moveClassification.startupSpeed, aiInfo);
                moveClassification.recoverySpeed = (FrameSpeed)UFEEditorGUILayout.EnumPopup("Recovery Speed:", moveClassification.recoverySpeed, aiInfo);
            }

            if (aiInfo.advancedOptions.reactionParameters.enableDistanceFilter)
            {
                moveClassification.preferableDistance = (CharacterDistance)UFEEditorGUILayout.EnumPopup("Attack Range:", moveClassification.preferableDistance, aiInfo);
                if (moveClassification.preferableDistance == CharacterDistance.Other) moveClassification.preferableDistance = CharacterDistance.Any;
            }

            EditorGUIUtility.labelWidth = 150;
            EditorGUILayout.Space();
        }
    }
}
#endif

using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class AIOptionsUI
    {
        public static void Edit(
            ref bool showAiOptions,
            Rect position,
            GlobalInfo globalInfo,
            AIOptions aiOptions
        )
        {
            // AI Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showAiOptions = UFEEditorGUILayout.Foldout(showAiOptions, "A.I. Options", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.aiOptions,
                            delegate (AIOptions newElement)
                            {
                                globalInfo.aiOptions = newElement;
                            },
                            "global:aioptions"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showAiOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        EditorGUIUtility.labelWidth = 150;
                        aiOptions.engine = (AIEngine)UFEEditorGUILayout.EnumPopup("Default AI Engine:", aiOptions.engine, globalInfo);

                        if (aiOptions.engine == AIEngine.RandomAI)
                        {
                            EditorGUIUtility.labelWidth = 200;
                            aiOptions.attackWhenEnemyIsDown = UFEEditorGUILayout.Toggle("Attack When Enemy is Down", aiOptions.attackWhenEnemyIsDown, globalInfo);
                            aiOptions.moveWhenEnemyIsDown = UFEEditorGUILayout.Toggle("Move When Enemy is Down", aiOptions.moveWhenEnemyIsDown, globalInfo);

                            EditorGUILayout.Space();
                            aiOptions.inputFrequency = Mathf.Max((float)UFEEditorGUILayout.Fix64Field("Input Frequency (seconds);", aiOptions.inputFrequency, globalInfo), 0f);
                            EditorGUILayout.Space();

                            EditorGUIUtility.labelWidth = 150;

                            aiOptions.behaviourToggle = UFEEditorGUILayout.Foldout(aiOptions.behaviourToggle, "Distance Behaviours (" + aiOptions.distanceBehaviour.Length + ")", globalInfo);
                            if (aiOptions.behaviourToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                {
                                    EditorGUILayout.Space();
                                    EditorGUI.indentLevel += 1;

                                    for (int i = 0; i < aiOptions.distanceBehaviour.Length; i++)
                                    {
                                        EditorGUILayout.Space();
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                        {
                                            EditorGUILayout.Space();

                                            EditorGUIUtility.labelWidth = 160;
                                            EditorGUILayout.BeginHorizontal();
                                            {
                                                aiOptions.distanceBehaviour[i].characterDistance = (CharacterDistance)UFEEditorGUILayout.EnumPopup("Opponent Distance:", aiOptions.distanceBehaviour[i].characterDistance, globalInfo);
                                                Vector2 newRange = ReturnRange(aiOptions.distanceBehaviour[i].characterDistance, aiOptions.distanceBehaviour.Length);
                                                if (newRange != Vector2.zero)
                                                {
                                                    aiOptions.distanceBehaviour[i].proximityRangeBegins = (int)newRange.x;
                                                    aiOptions.distanceBehaviour[i].proximityRangeEnds = (int)newRange.y;
                                                }

                                                //GUILayout.Label(DistanceToString(i, aiOptions.distanceBehaviour.Length) + " Distance");
                                                if (GUILayout.Button("", "PaneOptions"))
                                                {
                                                    UFEGUILayout.PaneOptions<AIDistanceBehaviour>(globalInfo, aiOptions.distanceBehaviour, aiOptions.distanceBehaviour[i], delegate (AIDistanceBehaviour[] newElement) { aiOptions.distanceBehaviour = newElement; });
                                                }
                                            }
                                            EditorGUILayout.EndHorizontal();
                                            GUILayout.Box("", GUILayout.ExpandWidth(true), GUILayout.Height(1));

                                            int pArcBeginsTemp = aiOptions.distanceBehaviour[i].proximityRangeBegins;
                                            int pArcEndsTemp = aiOptions.distanceBehaviour[i].proximityRangeEnds;
                                            EditorGUI.indentLevel += 2;
                                            UFEGUILayout.StyledMinMaxSlider("Proximity", ref aiOptions.distanceBehaviour[i].proximityRangeBegins, ref aiOptions.distanceBehaviour[i].proximityRangeEnds, 0, 100, EditorGUI.indentLevel, position);
                                            EditorGUI.indentLevel -= 2;
                                            if (aiOptions.distanceBehaviour[i].proximityRangeBegins != pArcBeginsTemp ||
                                                aiOptions.distanceBehaviour[i].proximityRangeEnds != pArcEndsTemp)
                                            {
                                                aiOptions.distanceBehaviour[i].characterDistance = CharacterDistance.Other;
                                            }

                                            EditorGUILayout.Space();

                                            EditorGUIUtility.labelWidth = 200;

                                            aiOptions.distanceBehaviour[i].movingForwardProbability = (float)UFEEditorGUILayout.Slider("Move Forward Probability:", aiOptions.distanceBehaviour[i].movingForwardProbability, 0, 1, globalInfo);
                                            aiOptions.distanceBehaviour[i].movingBackProbability = (float)UFEEditorGUILayout.Slider("Move Back Probability:", aiOptions.distanceBehaviour[i].movingBackProbability, 0, 1, globalInfo);
                                            aiOptions.distanceBehaviour[i].jumpingProbability = (float)UFEEditorGUILayout.Slider("Jump Probability:", aiOptions.distanceBehaviour[i].jumpingProbability, 0, 1, globalInfo);
                                            aiOptions.distanceBehaviour[i].crouchProbability = (float)UFEEditorGUILayout.Slider("Crouch Probability:", aiOptions.distanceBehaviour[i].crouchProbability, 0, 1, globalInfo);
                                            aiOptions.distanceBehaviour[i].attackProbability = (float)UFEEditorGUILayout.Slider("Attack Probability:", aiOptions.distanceBehaviour[i].attackProbability, 0, 1, globalInfo);

                                            EditorGUILayout.Space();
                                        }
                                        EditorGUILayout.EndVertical();
                                    }
                                    EditorGUILayout.Space();
                                    if (UFEGUILayout.StyledButton("New Distance Behaviour", globalInfo))
                                        aiOptions.distanceBehaviour = UFEGUILayout.AddElement<AIDistanceBehaviour>(aiOptions.distanceBehaviour, new AIDistanceBehaviour());

                                    EditorGUILayout.Space();
                                    EditorGUI.indentLevel -= 1;
                                }
                                EditorGUILayout.EndVertical();
                            }


                        }
                        else if (aiOptions.engine == AIEngine.FuzzyAI && UFE.IsAiAddonInstalled)
                        {

                            EditorGUIUtility.labelWidth = 180;
                            aiOptions.multiCoreSupport = UFEEditorGUILayout.Toggle("Multi Core Support", aiOptions.multiCoreSupport, globalInfo);
                            aiOptions.persistentBehavior = UFEEditorGUILayout.Toggle("Persistent Behavior", aiOptions.persistentBehavior, globalInfo);

                            aiOptions.selectedDifficultyLevel = (AIDifficultyLevel)UFEEditorGUILayout.EnumPopup("Default Difficulty:", aiOptions.selectedDifficultyLevel, globalInfo);

                            aiOptions.difficultyToggle = UFEEditorGUILayout.Foldout(aiOptions.difficultyToggle, "Difficulty Settings (" + aiOptions.difficultySettings.Length + ")", globalInfo);
                            if (aiOptions.difficultyToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                {
                                    EditorGUILayout.Space();
                                    //EditorGUI.indentLevel += 1;

                                    for (int i = 0; i < aiOptions.difficultySettings.Length; i++)
                                    {
                                        EditorGUILayout.Space();
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                        {
                                            EditorGUILayout.Space();

                                            EditorGUIUtility.labelWidth = 160;
                                            EditorGUILayout.BeginHorizontal();
                                            {
                                                aiOptions.difficultySettings[i].difficultyLevel = (AIDifficultyLevel)UFEEditorGUILayout.EnumPopup("Difficulty Level:", aiOptions.difficultySettings[i].difficultyLevel, globalInfo);

                                                if (GUILayout.Button("", "PaneOptions"))
                                                {
                                                    UFEGUILayout.PaneOptions<AIDifficultySettings>(globalInfo, aiOptions.difficultySettings, aiOptions.difficultySettings[i], delegate (AIDifficultySettings[] newElement) { aiOptions.difficultySettings = newElement; });
                                                }
                                            }
                                            EditorGUILayout.EndHorizontal();

                                            EditorGUILayout.Space();
                                            UFEGUILayout.SubGroupTitle("Override Instructions");
                                            EditorGUILayout.Space();

                                            EditorGUIUtility.labelWidth = 180;

                                            aiOptions.difficultySettings[i].startupBehavior = (AIBehavior)UFEEditorGUILayout.EnumPopup("Startup Behavior:", aiOptions.difficultySettings[i].startupBehavior, globalInfo);

                                            UFEGUILayout.DisableableSlider("Time Between Decisions:",
                                                              ref aiOptions.difficultySettings[i].overrideTimeBetweenDecisions,
                                                              ref aiOptions.difficultySettings[i].timeBetweenDecisions,
                                                              0f,
                                                              .5f);

                                            UFEGUILayout.DisableableSlider("Time Between Actions:",
                                                              ref aiOptions.difficultySettings[i].overrideTimeBetweenActions,
                                                              ref aiOptions.difficultySettings[i].timeBetweenActions,
                                                              0f,
                                                              .5f);

                                            UFEGUILayout.DisableableSlider("Rule Compliance:",
                                                              ref aiOptions.difficultySettings[i].overrideRuleCompliance,
                                                              ref aiOptions.difficultySettings[i].ruleCompliance,
                                                              0f,
                                                              1f);

                                            UFEGUILayout.DisableableSlider("Aggressiveness:",
                                                              ref aiOptions.difficultySettings[i].overrideAggressiveness,
                                                              ref aiOptions.difficultySettings[i].aggressiveness,
                                                              .1f,
                                                              .9f);

                                            UFEGUILayout.DisableableSlider("Combo Efficiency:",
                                                              ref aiOptions.difficultySettings[i].overrideComboEfficiency,
                                                              ref aiOptions.difficultySettings[i].comboEfficiency,
                                                              0f,
                                                              1f);

                                            /*aiOptions.difficultySetup[i].timeBetweenActions = UFEEditorGUILayout.Slider("Time Between Actions:", aiOptions.difficultySetup[i].timeBetweenActions, 0f, 0.5f, globalInfo);

                                            EditorGUILayout.Space();
                                            EditorGUIUtility.labelWidth = 160;
                                            aiOptions.difficultySetup[i].ruleCompliance = UFEEditorGUILayout.Slider("Rule Compliance:", aiOptions.difficultySetup[i].ruleCompliance, 0f, 1f, globalInfo);
                                            aiOptions.difficultySetup[i].aggressiveness = UFEEditorGUILayout.Slider("Aggressiveness:", aiOptions.difficultySetup[i].aggressiveness, 0.1f, 0.9f, globalInfo);
                                            aiOptions.difficultySetup[i].comboEfficiency = UFEEditorGUILayout.Slider("Combo Efficiency:", aiOptions.difficultySetup[i].comboEfficiency, 0f, 1f, globalInfo);
                                            */
                                            EditorGUIUtility.labelWidth = 150;

                                            EditorGUILayout.Space();

                                            EditorGUILayout.Space();
                                        }
                                        EditorGUILayout.EndVertical();
                                    }
                                    EditorGUILayout.Space();
                                    if (UFEGUILayout.StyledButton("New Difficulty Setup", globalInfo))
                                        aiOptions.difficultySettings = UFEGUILayout.AddElement<AIDifficultySettings>(aiOptions.difficultySettings, new AIDifficultySettings());

                                    EditorGUILayout.Space();
                                    //EditorGUI.indentLevel -= 1;
                                }
                                EditorGUILayout.EndVertical();
                            }
                        }
                        else
                        {
                            GUILayout.BeginHorizontal("GroupBox");
                            GUILayout.Label("You must have Fuzzy AI installed\n in order to use this option", "CN EntryWarn");
                            GUILayout.EndHorizontal();
                        }
                        EditorGUIUtility.labelWidth = 150;

                        EditorGUI.indentLevel -= 1;
                        EditorGUILayout.Space();
                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }

        public static Vector2 ReturnRange(CharacterDistance distance, int size)
        {
            if (distance == CharacterDistance.Any) return new Vector2(0, 100);
            if (size == 2)
            {
                if ((int)distance < (int)CharacterDistance.Mid) return new Vector2(0, 50);
                if ((int)distance >= (int)CharacterDistance.Mid) return new Vector2(51, 100);
            }
            else if (size == 3)
            {
                if ((int)distance < (int)CharacterDistance.Mid) return new Vector2(0, 30);
                if (distance == CharacterDistance.Mid) return new Vector2(31, 70);
                if ((int)distance > (int)CharacterDistance.Mid) return new Vector2(71, 100);
            }
            else if (size == 4)
            {
                if ((int)distance == (int)CharacterDistance.VeryClose) return new Vector2(0, 25);
                if ((int)distance <= (int)CharacterDistance.Mid) return new Vector2(26, 50);
                if ((int)distance == (int)CharacterDistance.Far) return new Vector2(51, 75);
                if ((int)distance == (int)CharacterDistance.VeryFar) return new Vector2(76, 100);
            }
            else if (size > 4)
            {
                if ((int)distance == (int)CharacterDistance.VeryClose) return new Vector2(0, 20);
                if ((int)distance == (int)CharacterDistance.Close) return new Vector2(21, 40);
                if ((int)distance == (int)CharacterDistance.Mid) return new Vector2(41, 60);
                if ((int)distance == (int)CharacterDistance.VeryFar) return new Vector2(61, 80);
                if ((int)distance == (int)CharacterDistance.VeryFar) return new Vector2(81, 100);
            }

            return Vector2.zero;
        }
    }
}
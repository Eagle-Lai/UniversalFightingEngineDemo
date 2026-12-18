using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class RoundOptionsUI
    {
        public static void Edit(
            ref bool showRoundOptions,
            GlobalInfo globalInfo
        )
        {
            // Round Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showRoundOptions = UFEEditorGUILayout.Foldout(showRoundOptions, "Round Options", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.roundOptions,
                            delegate (RoundOptions newElement)
                            {
                                globalInfo.roundOptions = newElement;
                            },
                            "global:round"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showRoundOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        EditorGUIUtility.labelWidth = 230;
                        UFEGUILayout.SubGroupTitle("Round Settings");
                        globalInfo.roundOptions.totalRounds = UFEEditorGUILayout.IntField("Total Rounds (Best of):", globalInfo.roundOptions.totalRounds, globalInfo);
                        globalInfo.roundOptions.hasTimer = UFEEditorGUILayout.Toggle("Has Timer", globalInfo.roundOptions.hasTimer, globalInfo);
                        if (globalInfo.roundOptions.hasTimer)
                        {
                            globalInfo.roundOptions._timer = UFEEditorGUILayout.Fix64Field("Round Timer (seconds):", (float)globalInfo.roundOptions._timer, globalInfo);
                            globalInfo.roundOptions._timerSpeed = UFEEditorGUILayout.Fix64Field("Timer Speed (%):", (float)globalInfo.roundOptions._timerSpeed, globalInfo);
                        }

                        EditorGUILayout.Space();
                        UFEGUILayout.SubGroupTitle("Start Match");
                        globalInfo.roundOptions._matchStartDelay = UFEEditorGUILayout.Fix64Field("Start Fight Delay (seconds):", (float)globalInfo.roundOptions._matchStartDelay, globalInfo);
                        globalInfo.roundOptions._playIntroDelay = UFEEditorGUILayout.Fix64Field("Delay before intro (seconds):", (float)globalInfo.roundOptions._playIntroDelay, globalInfo);
                        globalInfo.roundOptions.playIntrosAtSameTime = UFEEditorGUILayout.Toggle("Play intros at same time", globalInfo.roundOptions.playIntrosAtSameTime, globalInfo);


                        EditorGUILayout.Space();
                        UFEGUILayout.SubGroupTitle("Start Round");
                        globalInfo.roundOptions._p1XPosition = UFEEditorGUILayout.FPVectorField("Spawn Position (P1):", globalInfo.roundOptions._p1XPosition, globalInfo);
                        globalInfo.roundOptions._p2XPosition = UFEEditorGUILayout.FPVectorField("Spawn Position (P2):", globalInfo.roundOptions._p2XPosition, globalInfo);
#if !UFE_LITE && !UFE_BASIC
                        if (globalInfo.gameplayType == GameplayType._3DArena)
                        {
                            globalInfo.roundOptions._p1XRotation = UFEEditorGUILayout.FPVectorField("Spawn Rotation (P1):", globalInfo.roundOptions._p1XRotation, globalInfo);
                            globalInfo.roundOptions._p2XRotation = UFEEditorGUILayout.FPVectorField("Spawn Rotation (P2):", globalInfo.roundOptions._p2XRotation, globalInfo);
                        }
#endif
                        globalInfo.roundOptions.allowMovementStart = UFEEditorGUILayout.Toggle("Allow movement before battle", globalInfo.roundOptions.allowMovementStart, globalInfo);

                        EditorGUILayout.Space();
                        UFEGUILayout.SubGroupTitle("End Round");
                        globalInfo.roundOptions.slowMotionKO = UFEEditorGUILayout.Toggle("Slow motion K.O.", globalInfo.roundOptions.slowMotionKO, globalInfo);
                        if (globalInfo.roundOptions.slowMotionKO)
                        {
                            globalInfo.roundOptions._slowMoTimer = UFEEditorGUILayout.Fix64Field("- Slow-mo Timer (seconds):", (float)globalInfo.roundOptions._slowMoTimer, globalInfo);
                            globalInfo.roundOptions._slowMoSpeed = UFEEditorGUILayout.Slider("- Game Speed:", (float)globalInfo.roundOptions._slowMoSpeed, .01f, 1, globalInfo);
                        }
                        globalInfo.roundOptions._endRoundDelay = UFEEditorGUILayout.Fix64Field("End Round Delay (seconds):", (float)globalInfo.roundOptions._endRoundDelay, globalInfo);
                        globalInfo.roundOptions._newRoundDelay = UFEEditorGUILayout.Fix64Field("New Round Delay (seconds):", (float)globalInfo.roundOptions._newRoundDelay, globalInfo);
                        globalInfo.roundOptions.addMinJuggleForceOnLastHit = UFEEditorGUILayout.Toggle("Apply min. juggle force on last hit", globalInfo.roundOptions.addMinJuggleForceOnLastHit, globalInfo);
                        globalInfo.roundOptions.allowMovementEnd = UFEEditorGUILayout.Toggle("Allow movement after K.O.", globalInfo.roundOptions.allowMovementEnd, globalInfo);
                        globalInfo.roundOptions.inhibitGaugeGain = UFEEditorGUILayout.Toggle("Inhibit gauge after K.O.", globalInfo.roundOptions.inhibitGaugeGain, globalInfo);
                        globalInfo.roundOptions.resetLifePoints = UFEEditorGUILayout.Toggle("Reset life points", globalInfo.roundOptions.resetLifePoints, globalInfo);
                        globalInfo.roundOptions.resetPositions = UFEEditorGUILayout.Toggle("Reset positions", globalInfo.roundOptions.resetPositions, globalInfo);


                        EditorGUILayout.Space();
                        UFEGUILayout.SubGroupTitle("End Match");
                        globalInfo.roundOptions._endGameDelay = UFEEditorGUILayout.Fix64Field("End Game Delay (seconds):", (float)globalInfo.roundOptions._endGameDelay, globalInfo);
                        globalInfo.roundOptions._showMenuDelay = UFEEditorGUILayout.Fix64Field("After Battle Menu Delay (seconds):", (float)globalInfo.roundOptions._showMenuDelay, globalInfo);

                        globalInfo.roundOptions.allowFinishingMove = UFEEditorGUILayout.Toggle("Allow finishing move after K.O.", globalInfo.roundOptions.allowFinishingMove, globalInfo);
                        if (globalInfo.roundOptions.allowFinishingMove)
                        {
                            globalInfo.roundOptions._dizzyTime = UFEEditorGUILayout.Fix64Field("- Dizzy Time (seconds):", (float)globalInfo.roundOptions._dizzyTime, globalInfo);
                        }
                        globalInfo.roundOptions.freezeCamAfterOutro = UFEEditorGUILayout.Toggle("Freeze camera after outro", globalInfo.roundOptions.freezeCamAfterOutro, globalInfo);
                        globalInfo.roundOptions.victoryMusic = (AudioClip)UFEEditorGUILayout.ObjectField("Victory Music:", globalInfo.roundOptions.victoryMusic, typeof(AudioClip), globalInfo);
                        EditorGUIUtility.labelWidth = 150;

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
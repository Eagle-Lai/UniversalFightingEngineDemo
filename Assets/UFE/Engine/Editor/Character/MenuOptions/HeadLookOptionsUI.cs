using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class HeadLookOptionsUI
    {
        public static void Edit(
            ref bool showHeadLook,
            ref bool bendingSegmentsToggle,
            ref bool nonAffectedJointsToggle,
            CharacterInfo characterInfo,
            HeadLook headLook
        )
        {
            // Head Look Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showHeadLook = UFEEditorGUILayout.Foldout(showHeadLook, "Head Look", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(characterInfo, characterInfo.headLook,
                            delegate (HeadLook newElement)
                            {
                                characterInfo.headLook = newElement;
                            },
                            "character:headlook"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showHeadLook)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        headLook.enabled = UFEEditorGUILayout.Toggle("Enabled", headLook.enabled, characterInfo);

                        EditorGUI.BeginDisabledGroup(!headLook.enabled);
                        {
                            bendingSegmentsToggle = UFEEditorGUILayout.Foldout(bendingSegmentsToggle, "Bending Segments", null);
                            if (bendingSegmentsToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                {
                                    for (int i = 0; i < headLook.segments.Length; i++)
                                    {
                                        EditorGUILayout.Space();
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                        {
                                            EditorGUILayout.Space();
                                            EditorGUILayout.BeginHorizontal();
                                            {
                                                headLook.segments[i].bodyPart = (BodyPart)UFEEditorGUILayout.EnumPopup("Affected Body Part:", headLook.segments[i].bodyPart, characterInfo);
                                                if (GUILayout.Button("", "PaneOptions"))
                                                {
                                                    UFEGUILayout.PaneOptions(characterInfo, headLook.segments, headLook.segments[i], delegate (BendingSegment[] newElement) { headLook.segments = newElement; });
                                                }
                                            }
                                            EditorGUILayout.EndHorizontal();
                                            EditorGUIUtility.labelWidth = 190;
                                            headLook.segments[i].responsiveness = (float)UFEEditorGUILayout.Fix64Field("Responsiveness:", headLook.segments[i].responsiveness, characterInfo);
                                            headLook.segments[i].thresholdAngleDifference = (float)UFEEditorGUILayout.Fix64Field("Threshold Angle Difference:", headLook.segments[i].thresholdAngleDifference, characterInfo);
                                            headLook.segments[i].bendingMultiplier = (float)UFEEditorGUILayout.Fix64Field("Bending Multiplier:", headLook.segments[i].bendingMultiplier, characterInfo);
                                            headLook.segments[i].maxAngleDifference = (float)UFEEditorGUILayout.Fix64Field("Max Angle Difference:", headLook.segments[i].maxAngleDifference, characterInfo);
                                            headLook.segments[i].maxBendingAngle = (float)UFEEditorGUILayout.Fix64Field("Max Bending Angle:", headLook.segments[i].maxBendingAngle, characterInfo);
                                            EditorGUIUtility.labelWidth = 150;
                                            EditorGUILayout.Space();
                                        }
                                        EditorGUILayout.EndVertical();
                                    }
                                    if (UFEGUILayout.StyledButton("New Bending Segment", characterInfo))
                                        headLook.segments = UFEGUILayout.AddElement(headLook.segments, new BendingSegment());

                                }
                                EditorGUILayout.EndVertical();
                            }

                            nonAffectedJointsToggle = UFEEditorGUILayout.Foldout(nonAffectedJointsToggle, "Non Affected Joints", null);
                            if (nonAffectedJointsToggle)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                {
                                    for (int i = 0; i < headLook.nonAffectedJoints.Length; i++)
                                    {
                                        EditorGUILayout.Space();
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                        {
                                            EditorGUILayout.Space();
                                            EditorGUILayout.BeginHorizontal();
                                            {
                                                headLook.nonAffectedJoints[i].bodyPart = (BodyPart)UFEEditorGUILayout.EnumPopup("Body Part:", headLook.nonAffectedJoints[i].bodyPart, characterInfo);
                                                if (GUILayout.Button("", "PaneOptions"))
                                                {
                                                    UFEGUILayout.PaneOptions(characterInfo, headLook.nonAffectedJoints, headLook.nonAffectedJoints[i], delegate (NonAffectedJoints[] newElement) { headLook.nonAffectedJoints = newElement; });
                                                }
                                            }
                                            EditorGUILayout.EndHorizontal();
                                            headLook.nonAffectedJoints[i].effect = (float)UFEEditorGUILayout.Fix64Field("Weight:", headLook.nonAffectedJoints[i].effect, characterInfo);
                                            EditorGUILayout.Space();
                                        }
                                        EditorGUILayout.EndVertical();
                                    }
                                    if (UFEGUILayout.StyledButton("New Non Affected Joint", characterInfo))
                                        headLook.nonAffectedJoints = UFEGUILayout.AddElement(headLook.nonAffectedJoints, new NonAffectedJoints());

                                }
                                EditorGUILayout.EndVertical();
                            }

                            headLook.effect = (float)UFEEditorGUILayout.Fix64Field("Global Weight:", headLook.effect, characterInfo);
                            headLook.target = (BodyPart)UFEEditorGUILayout.EnumPopup("Look At Opponent's:", headLook.target, characterInfo);
                            headLook.overrideAnimation = UFEEditorGUILayout.Toggle("Override Animation", headLook.overrideAnimation, characterInfo);
                            headLook.disableOnHit = UFEEditorGUILayout.Toggle("Disable On Hit", headLook.disableOnHit, characterInfo);

                        }
                        EditorGUI.EndDisabledGroup();

                        EditorGUILayout.Space();
                        EditorGUI.indentLevel -= 1;
                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}
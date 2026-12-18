using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class BlockOptionsUI
    {
        public static void Edit(
            ref bool showBlockOptions,
            GlobalInfo globalInfo,
            BlockOptions blockOptions
        )
        {
            // Block Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showBlockOptions = UFEEditorGUILayout.Foldout(showBlockOptions, "Block Options", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.blockOptions,
                            delegate (BlockOptions newElement)
                            {
                                globalInfo.blockOptions = newElement;
                            },
                            "global:block"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showBlockOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 200;

                        UFEGUILayout.SubGroupTitle("Block");

                        blockOptions.blockType = (BlockType)UFEEditorGUILayout.EnumPopup("Block Input:", blockOptions.blockType, globalInfo);
                        EditorGUI.BeginDisabledGroup(blockOptions.blockType == BlockType.None);
                        {
                            blockOptions.allowAirBlock = UFEEditorGUILayout.Toggle("Allow Air Block", blockOptions.allowAirBlock, globalInfo);
                            blockOptions.ignoreAppliedForceBlock = UFEEditorGUILayout.Toggle("Ignore Applied Forces", blockOptions.ignoreAppliedForceBlock, globalInfo);
                            blockOptions.allowMoveCancel = UFEEditorGUILayout.Toggle("Allow Move Canceling", blockOptions.allowMoveCancel, globalInfo);

                        }
                        EditorGUI.EndDisabledGroup();

                        EditorGUILayout.Space();

                        UFEGUILayout.SubGroupTitle("Parry");

                        blockOptions.parryType = (ParryType)UFEEditorGUILayout.EnumPopup("Parry Input:", blockOptions.parryType, globalInfo);
                        EditorGUI.BeginDisabledGroup(blockOptions.parryType == ParryType.None);
                        {
                            blockOptions._parryTiming = UFEEditorGUILayout.Fix64Field("Parry Timing:", (float)blockOptions._parryTiming, globalInfo);
                            blockOptions.parryStunType = (ParryStunType)UFEEditorGUILayout.EnumPopup("Parry Stun Type:", blockOptions.parryStunType, globalInfo);
                            if (blockOptions.parryStunType == ParryStunType.Fixed)
                            {
                                blockOptions.parryStunFrames = UFEEditorGUILayout.IntField("Parry Stun (Frames):", blockOptions.parryStunFrames, globalInfo);
                            }
                            else
                            {
                                blockOptions.parryStunFrames = UFEEditorGUILayout.IntSlider("Parry Stun Percentage:", blockOptions.parryStunFrames, 1, 100, globalInfo);
                            }

                            blockOptions.highlightWhenParry = UFEEditorGUILayout.Toggle("Highlight When Parry", blockOptions.highlightWhenParry, globalInfo);
                            EditorGUI.BeginDisabledGroup(!blockOptions.highlightWhenParry);
                            {
                                blockOptions.parryColor = UFEEditorGUILayout.ColorField("Parry Color Mask:", blockOptions.parryColor, globalInfo);
                            }
                            EditorGUI.EndDisabledGroup();

                            blockOptions.allowAirParry = UFEEditorGUILayout.Toggle("Allow Air Parry", blockOptions.allowAirParry, globalInfo);
                            blockOptions.ignoreAppliedForceParry = UFEEditorGUILayout.Toggle("Ignore Applied Forces", blockOptions.ignoreAppliedForceParry, globalInfo);
                            blockOptions.resetButtonSequence = UFEEditorGUILayout.Toggle("Reset Button Sequence", blockOptions.resetButtonSequence, globalInfo);
                            blockOptions.easyParry = UFEEditorGUILayout.Toggle("Enable Easy Parry", blockOptions.easyParry, globalInfo);


                        }
                        EditorGUI.EndDisabledGroup();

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
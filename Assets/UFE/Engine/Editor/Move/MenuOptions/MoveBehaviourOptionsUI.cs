using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class MoveBehaviourOptionsUI
    {
        public static void Edit(
            ref bool showBehaviourOptions,
            ref int fpsTemp,
            int maxCastingFrame,
            MoveInfo moveInfo
        )
        {
            // Begin General Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showBehaviourOptions = UFEEditorGUILayout.Foldout(showBehaviourOptions, "Behaviour", null);
                    UFEGUILayout.PaneOptions("move:behaviour");
                }
                EditorGUILayout.EndHorizontal();

                if (showBehaviourOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        EditorGUIUtility.labelWidth = 200;

                        EditorGUILayout.BeginHorizontal();
                        {
                            string unsaved = fpsTemp != moveInfo.fps ? "*" : "";
                            fpsTemp = UFEEditorGUILayout.IntSlider("FPS Architecture:" + unsaved, fpsTemp, 10, 120, moveInfo, GUILayout.ExpandWidth(true));
                            EditorGUI.BeginDisabledGroup(fpsTemp == moveInfo.fps);
                            {
                                if (GUILayout.Button("Apply", GUILayout.Width(45)))
                                    moveInfo.fps = fpsTemp;
                            }
                            EditorGUI.EndDisabledGroup();

                        }
                        EditorGUILayout.EndHorizontal();

                        moveInfo.ignoreGravity = UFEEditorGUILayout.Toggle("Ignore Gravity", moveInfo.ignoreGravity, moveInfo);
                        moveInfo.ignoreFriction = UFEEditorGUILayout.Toggle("Ignore Ground Friction", moveInfo.ignoreFriction, moveInfo);

                        moveInfo.cancelMoveWhenLanding = UFEEditorGUILayout.Toggle("Cancel Move On Landing", moveInfo.cancelMoveWhenLanding, moveInfo);
                        if (moveInfo.cancelMoveWhenLanding)
                            moveInfo.landingMoveLink = (MoveInfo)UFEEditorGUILayout.ObjectField("- Link On Landing:", moveInfo.landingMoveLink, typeof(MoveInfo), moveInfo);

                        moveInfo.autoCorrectRotation = UFEEditorGUILayout.Toggle("Auto Correct Rotation", moveInfo.autoCorrectRotation, moveInfo);
                        if (moveInfo.autoCorrectRotation)
                            moveInfo.frameWindowRotation = UFEEditorGUILayout.IntField("- Frame Window:", Mathf.Clamp(moveInfo.frameWindowRotation, 0, maxCastingFrame), moveInfo);

                        moveInfo.cooldown = UFEEditorGUILayout.Toggle("Execution Cooldown", moveInfo.cooldown, moveInfo);
                        if (moveInfo.cooldown)
                            moveInfo.cooldownFrames = UFEEditorGUILayout.IntField("- Frames cooldown:", Mathf.Max(moveInfo.cooldownFrames, 0), moveInfo);

#if !UFE_LITE && !UFE_BASIC
                        if (moveInfo.gameplayType == GameplayType._3DFighter)
                            moveInfo.allowSideSwitch = UFEEditorGUILayout.Toggle("Allow Side Switch", moveInfo.allowSideSwitch, moveInfo);
#endif

                        EditorGUIUtility.labelWidth = 150;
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
using FPLibrary;
using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class ProjectilesOptionsUI
    {
        public static void Edit(
            ref bool projectileOptions,
            ref bool characterWarning,
            ref string errorMsg,
            ref int minProjCastingFrame,
            ref int maxProjCastingFrame,
            int maxCastingFrame,
            int totalFramesGlobal,
            Rect position,
            MoveInfo moveInfo,
            GameObject projectilePrefab,
            Action<GameObject, Projectile> ProjectileSampler
        )
        {
            // Projectile Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    projectileOptions = UFEEditorGUILayout.Foldout(projectileOptions, "Projectiles (" + moveInfo.projectiles.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.projectiles,
                            delegate (Projectile[] newElement)
                            {
                                moveInfo.projectiles = newElement;
                            },
                            "move:projectiles"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (projectileOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (Projectile projectile in moveInfo.projectiles)
                            castingValues.Add(projectile.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.projectiles.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.projectiles[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.projectiles[i].castingFrame, minProjCastingFrame, maxProjCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<Projectile>(moveInfo, moveInfo.projectiles, moveInfo.projectiles[i], delegate (Projectile[] newElement) { moveInfo.projectiles = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();
                                EditorGUILayout.Space();
                                UFEGUILayout.SubGroupTitle("Prefabs");
                                EditorGUILayout.Space();
                                moveInfo.projectiles[i].projectilePrefab = (GameObject)UFEEditorGUILayout.ObjectField("Projectile Prefab:", moveInfo.projectiles[i].projectilePrefab, typeof(UnityEngine.GameObject), moveInfo);
                                moveInfo.projectiles[i].impactPrefab = (GameObject)UFEEditorGUILayout.ObjectField("Impact Prefab:", moveInfo.projectiles[i].impactPrefab, typeof(UnityEngine.GameObject), moveInfo);

                                if (moveInfo.projectiles[i].impactPrefab != null)
                                {
                                    EditorGUIUtility.labelWidth = 190;
                                    moveInfo.projectiles[i].impactPrefabDuration = (float)UFEEditorGUILayout.Fix64Field("Impact Duration (seconds):", moveInfo.projectiles[i].impactPrefabDuration, moveInfo);
                                    EditorGUIUtility.labelWidth = 180;
                                }

                                if (projectilePrefab == null)
                                {
                                    if (UFEGUILayout.StyledButton("Preview"))
                                    {
                                        EditorWindow.FocusWindowIfItsOpen<SceneView>();

                                        if (moveInfo.projectiles[i].projectilePrefab == null)
                                        {
                                            characterWarning = true;
                                            errorMsg = "'Projectile Prefab' not found.";
                                        }
                                        else if (EditorApplication.isPlayingOrWillChangePlaymode)
                                        {
                                            characterWarning = true;
                                            errorMsg = "You can't preview while in play mode.";
                                        }
                                        else
                                        {
                                            characterWarning = false;
                                            UFEGUILayout.ResetSceneView();

                                            foreach (Projectile projectile in moveInfo.projectiles)
                                                projectile.preview = false;

                                            moveInfo.projectiles[i].preview = true;

                                            projectilePrefab = (GameObject)PrefabUtility.InstantiatePrefab(moveInfo.projectiles[i].projectilePrefab);
                                            ProjectileSampler(projectilePrefab, moveInfo.projectiles[i]);
                                        }
                                    }
                                }
                                else
                                {
                                    EditorGUILayout.Space();
                                    EditorGUILayout.Space();
                                    EditorGUILayout.Space();
                                    EditorGUILayout.Space();
                                    EditorGUILayout.BeginHorizontal();
                                    {
                                        if (UFEGUILayout.StyledButton("Reset Scene View"))
                                        {
                                            UFEGUILayout.ResetSceneView();
                                        }
                                        if (UFEGUILayout.StyledButton("Close Preview"))
                                        {
                                            Editor.DestroyImmediate(projectilePrefab);
                                            projectilePrefab = null;
                                        }
                                    }
                                    EditorGUILayout.EndHorizontal();
                                    EditorGUILayout.Space();
                                }

                                EditorGUIUtility.labelWidth = 180;
                                EditorGUI.BeginDisabledGroup(moveInfo.projectiles[i].projectilePrefab == null);
                                {
                                    EditorGUILayout.Space();
                                    UFEGUILayout.SubGroupTitle("Casting Options");
                                    EditorGUILayout.Space();
                                    if (moveInfo.animData.hitBoxDefinitionType == HitBoxDefinitionType.Custom && moveInfo.animData.customHitBoxDefinition != null)
                                    {
                                        string[] definitionsSelection = new string[moveInfo.animData.customHitBoxDefinition.customHitBoxes.Length];
                                        for (int k = 0; k < definitionsSelection.Length; k++)
                                        {
                                            definitionsSelection[k] = moveInfo.animData.customHitBoxDefinition.customHitBoxes[k].name;
                                        }
                                        moveInfo.projectiles[i].hitBoxDefinitionIndex = EditorGUILayout.Popup("Spawn Position:", moveInfo.projectiles[i].hitBoxDefinitionIndex, definitionsSelection);

                                        CustomHitBox selectedHitBoxDef = moveInfo.animData.customHitBoxDefinition.customHitBoxes[moveInfo.projectiles[i].hitBoxDefinitionIndex];
                                        int firstActive = totalFramesGlobal;
                                        int lastActive = -1;
                                        for (int e = 0; e < selectedHitBoxDef.activeFrames.Length; e++)
                                        {
                                            if (selectedHitBoxDef.activeFrames[e].active && e < firstActive) firstActive = e;
                                            if (selectedHitBoxDef.activeFrames[e].active && e > lastActive) lastActive = e;
                                        }
                                        minProjCastingFrame = firstActive;
                                        maxProjCastingFrame = lastActive;
                                        if (moveInfo.projectiles[i].castingFrame < firstActive || moveInfo.projectiles[i].castingFrame > maxProjCastingFrame)
                                            moveInfo.projectiles[i].castingFrame = firstActive;
                                    }
                                    else
                                    {
                                        moveInfo.projectiles[i].bodyPart = (BodyPart)UFEEditorGUILayout.EnumPopup("Body Part Origin:", moveInfo.projectiles[i].bodyPart, moveInfo);
                                        minProjCastingFrame = 0;
                                        maxProjCastingFrame = maxCastingFrame;
                                    }
                                    moveInfo.projectiles[i].fixedZAxis = UFEEditorGUILayout.Toggle("Ignore z axis variation", moveInfo.projectiles[i].fixedZAxis, moveInfo);
                                    moveInfo.projectiles[i].castingOffSet = UFEEditorGUILayout.FPVectorField("Casting Off Set:", moveInfo.projectiles[i].castingOffSet, moveInfo);
                                    moveInfo.projectiles[i].duration = UFEEditorGUILayout.Fix64Field("Duration (Seconds):", (float)moveInfo.projectiles[i].duration, moveInfo);
                                    moveInfo.projectiles[i].mirrorOn2PSide = UFEEditorGUILayout.Toggle("Mirror on Right Side", moveInfo.projectiles[i].mirrorOn2PSide, moveInfo);
                                    moveInfo.projectiles[i].limitMultiCasting = UFEEditorGUILayout.Toggle("Limit Multicasting", moveInfo.projectiles[i].limitMultiCasting, moveInfo);
                                    if (moveInfo.projectiles[i].limitMultiCasting)
                                    {
                                        moveInfo.projectiles[i].limitOnlyThis = UFEEditorGUILayout.Toggle("- Only This Projectile", moveInfo.projectiles[i].limitOnlyThis, moveInfo);
                                        moveInfo.projectiles[i].onScreenLimit = UFEEditorGUILayout.IntField("- On Screen Limit:", moveInfo.projectiles[i].onScreenLimit, moveInfo);
                                    }


                                    EditorGUILayout.Space();
                                    EditorGUILayout.Space();
                                    UFEGUILayout.SubGroupTitle("Movement Options");
                                    EditorGUILayout.Space();

                                    EditorGUIUtility.labelWidth = 200;
                                    moveInfo.projectiles[i].movementType = (ProjectileMovementType)UFEEditorGUILayout.EnumPopup("Movement Type:", moveInfo.projectiles[i].movementType, moveInfo);
                                    switch (moveInfo.projectiles[i].movementType)
                                    {
                                        case ProjectileMovementType.Linear:
                                            moveInfo.projectiles[i].speed = UFEEditorGUILayout.IntSlider("Speed:", moveInfo.projectiles[i].speed, 0, 100, moveInfo);
                                            moveInfo.projectiles[i].directionAngle = UFEEditorGUILayout.IntSlider("Direction (Angle):", moveInfo.projectiles[i].directionAngle, -180, 180, moveInfo);
                                            break;
                                        case ProjectileMovementType.Circular:
                                            moveInfo.projectiles[i].spinRadiusX = UFEEditorGUILayout.Fix64Field("Spin Radius (X):", (float)moveInfo.projectiles[i].spinRadiusX, moveInfo);
                                            moveInfo.projectiles[i].spinRadiusY = UFEEditorGUILayout.Fix64Field("Spin Radius (Y):", (float)moveInfo.projectiles[i].spinRadiusY, moveInfo);
                                            moveInfo.projectiles[i].spinRadiusZ = UFEEditorGUILayout.Fix64Field("Spin Radius (Z):", (float)moveInfo.projectiles[i].spinRadiusZ, moveInfo);
                                            moveInfo.projectiles[i].spinSpeed = UFEEditorGUILayout.Fix64Field("Spin Speed:", (float)moveInfo.projectiles[i].spinSpeed, moveInfo);
                                            moveInfo.projectiles[i].invertSpinOnP2Side = UFEEditorGUILayout.Toggle("Invert Spin On P2 Side", moveInfo.projectiles[i].invertSpinOnP2Side, moveInfo);
                                            moveInfo.projectiles[i].followCaster = UFEEditorGUILayout.Toggle("Follow Caster", moveInfo.projectiles[i].followCaster, moveInfo);
                                            break;
                                        case ProjectileMovementType.Gravity:
                                            moveInfo.projectiles[i].weight = UFEEditorGUILayout.Fix64Field("Weight:", (float)moveInfo.projectiles[i].weight, moveInfo);
                                            if (moveInfo.gameplayType == GameplayType._2DFighter)
                                            {
                                                moveInfo.projectiles[i].forceApplied = UFEEditorGUILayout.FPVector2Field("Force Applied:", moveInfo.projectiles[i].forceApplied, moveInfo);
                                            }
                                            else
                                            {
                                                moveInfo.projectiles[i].forceApplied = UFEEditorGUILayout.FPVectorField("Force Applied:", moveInfo.projectiles[i].forceApplied, moveInfo);
                                            }
                                            break;
                                    }

                                    EditorGUILayout.Space();

                                    moveInfo.projectiles[i].obeyDirectionalHit = UFEEditorGUILayout.Toggle("Obey Directional Hit", moveInfo.projectiles[i].obeyDirectionalHit, moveInfo);
                                    moveInfo.projectiles[i].hitEffectsOnHit = UFEEditorGUILayout.Toggle("Display Hit Effects On Strike", moveInfo.projectiles[i].hitEffectsOnHit, moveInfo);

                                    moveInfo.projectiles[i].destroyWhenOffCameraBounds = UFEEditorGUILayout.Toggle("Destroy When Off Camera", moveInfo.projectiles[i].destroyWhenOffCameraBounds, moveInfo);
                                    if (moveInfo.projectiles[i].destroyWhenOffCameraBounds)
                                        moveInfo.projectiles[i].cameraBoundsOffSet = UFEEditorGUILayout.Fix64Field("- Camera Bounds Offset:", (float)moveInfo.projectiles[i].cameraBoundsOffSet, moveInfo);

                                    EditorGUIUtility.labelWidth = 180;


                                    EditorGUILayout.Space();
                                    EditorGUILayout.Space();
                                    UFEGUILayout.SubGroupTitle("Hit Options");
                                    EditorGUILayout.Space();

                                    UFEEditorUtilities.HitOptions(moveInfo.projectiles[i].hitInfo, moveInfo, position);

                                    // Move Links Toggle
                                    moveInfo.projectiles[i].moveLinksToggle = UFEEditorGUILayout.Foldout(moveInfo.projectiles[i].moveLinksToggle, "Move Override", moveInfo);
                                    if (moveInfo.projectiles[i].moveLinksToggle)
                                    {
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                        {
                                            EditorGUI.indentLevel += 1;
                                            moveInfo.projectiles[i].moveLinkOnHit = (MoveInfo)UFEEditorGUILayout.ObjectField("On Strike:", moveInfo.projectiles[i].moveLinkOnHit, typeof(MoveInfo), moveInfo);
                                            moveInfo.projectiles[i].moveLinkOnBlock = (MoveInfo)UFEEditorGUILayout.ObjectField("On Block:", moveInfo.projectiles[i].moveLinkOnBlock, typeof(MoveInfo), moveInfo);
                                            moveInfo.projectiles[i].moveLinkOnParry = (MoveInfo)UFEEditorGUILayout.ObjectField("On Parry:", moveInfo.projectiles[i].moveLinkOnParry, typeof(MoveInfo), moveInfo);
                                            moveInfo.projectiles[i].hitInfo.forceGrounded = UFEEditorGUILayout.Toggle("Force Grounded", moveInfo.projectiles[i].hitInfo.forceGrounded, moveInfo);
                                            EditorGUI.indentLevel -= 1;
                                        }
                                        EditorGUILayout.EndVertical();
                                    }

                                    EditorGUILayout.Space();
                                    EditorGUILayout.Space();
                                    UFEGUILayout.SubGroupTitle("Blockable Area");
                                    EditorGUILayout.Space();

                                    moveInfo.projectiles[i].hitInfo.unblockable = UFEEditorGUILayout.Toggle("Unblockable", moveInfo.projectiles[i].hitInfo.unblockable, moveInfo);
                                    EditorGUI.BeginDisabledGroup(moveInfo.projectiles[i].hitInfo.unblockable);
                                    {

                                        if (moveInfo.gameplayType == GameplayType._2DFighter)
                                            moveInfo.projectiles[i].blockableArea.shape = (HitBoxShape)UFEEditorGUILayout.EnumPopup("Shape:", moveInfo.projectiles[i].blockableArea.shape, moveInfo);
                                        else
                                            moveInfo.projectiles[i].blockableArea.shape = HitBoxShape.circle;

                                        if (moveInfo.projectiles[i].blockableArea.shape == HitBoxShape.circle)
                                        {
                                            moveInfo.projectiles[i].blockableArea._radius = UFEEditorGUILayout.Fix64Field("Radius:", (float)moveInfo.projectiles[i].blockableArea._radius, moveInfo);

                                            if (moveInfo.gameplayType == GameplayType._2DFighter)
                                            {
                                                moveInfo.projectiles[i].blockableArea._offSet = UFEEditorGUILayout.FPVector2Field("Off Set:", moveInfo.projectiles[i].blockableArea._offSet, moveInfo);
                                            }
                                            else
                                            {
                                                moveInfo.projectiles[i].blockableArea._offSet = UFEEditorGUILayout.FPVectorField("Off Set:", moveInfo.projectiles[i].blockableArea._offSet, moveInfo);
                                            }
                                        }
                                        else
                                        {
                                            moveInfo.projectiles[i].blockableArea.rect = UFEEditorGUILayout.RectField("Rectangle:", moveInfo.projectiles[i].blockableArea.rect, moveInfo);
                                            moveInfo.projectiles[i].blockableArea._rect = new FPRect(moveInfo.projectiles[i].blockableArea.rect);
                                        }
                                    }
                                    EditorGUI.EndDisabledGroup();
                                    EditorGUILayout.Space();
                                }
                                EditorGUI.EndDisabledGroup();
                                EditorGUIUtility.labelWidth = 150;

                            }
                            EditorGUILayout.EndVertical();
                            EditorGUILayout.Space();
                        }
                        if (UFEGUILayout.StyledButton("New Projectile", moveInfo))
                            moveInfo.projectiles = UFEGUILayout.AddElement<Projectile>(moveInfo.projectiles, new Projectile());

                        EditorGUI.indentLevel -= 1;

                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}
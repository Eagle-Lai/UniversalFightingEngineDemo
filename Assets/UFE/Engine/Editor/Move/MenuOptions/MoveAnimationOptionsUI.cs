using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class MoveAnimationOptionsUI
    {
        public static void Edit(
            ref bool showAnimationOptions,
            ref bool smoothPreview,
            ref bool characterWarning,
            ref string errorMsg,
            ref int totalFramesTemp,
            ref float animFrame,
            int totalFramesOriginal,
            int maxCastingFrame,
            bool cameraOptions,
            float currentSpeed,
            Rect position,
            MoveInfo moveInfo,
            ref GameObject characterPrefab,
            Action<GameObject, AnimationClip, int, bool, bool, bool, bool> AnimationSampler,
            Action<bool, bool> Clear
        )
        {
            // Begin Animation Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showAnimationOptions = UFEEditorGUILayout.Foldout(showAnimationOptions, "Animation", null);
                    UFEGUILayout.PaneOptions("move:animation");
                }
                EditorGUILayout.EndHorizontal();

                if (showAnimationOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 200;

                        UFEGUILayout.SubGroupTitle("File");
                        if (moveInfo.gameplayType == GameplayType._2DFighter)
                            moveInfo.animData.hitBoxDefinitionType = (HitBoxDefinitionType)UFEEditorGUILayout.EnumPopup("Hit Box Definition Type:", moveInfo.animData.hitBoxDefinitionType, moveInfo);
                        else
                            moveInfo.animData.hitBoxDefinitionType = HitBoxDefinitionType.AutoMap;

                        moveInfo.animData.clip = (AnimationClip)UFEEditorGUILayout.ObjectField("Animation Clip:", moveInfo.animData.clip, typeof(AnimationClip), moveInfo);
                        if (moveInfo.animData.hitBoxDefinitionType == HitBoxDefinitionType.Custom)
                        {
                            EditorGUILayout.BeginHorizontal();
                            bool refresh = false;
                            moveInfo.animData.customHitBoxDefinition = (CustomHitBoxesInfo)UFEEditorGUILayout.ObjectField("Custom Hit Boxes:", moveInfo.animData.customHitBoxDefinition, typeof(CustomHitBoxesInfo), moveInfo, GUILayout.ExpandWidth(true));
                            if (moveInfo.gameplayType == GameplayType._2DFighter && GUILayout.Button("Refresh", UFEEditorUIStyle.AddButtonStyle, GUILayout.Width(55)))
                                refresh = true;
                            EditorGUILayout.EndHorizontal();

                            if (moveInfo.animData.customHitBoxDefinition != null && moveInfo.animData.customHitBoxDefinition.clip != null && (moveInfo.animData.clip == null || refresh))
                            {
                                if (moveInfo.animData.clip == null)
                                    moveInfo.animData.clip = moveInfo.animData.customHitBoxDefinition.clip;
                                moveInfo.totalFrames = (int)Mathf.Abs(Mathf.Ceil(moveInfo.fps * moveInfo.animData.clip.length / (float)moveInfo.animData.customHitBoxDefinition.speed));

                                if (moveInfo.blockableArea != null) moveInfo.blockableArea.hitBoxDefinitionIndex = 0;
                            }

                            if (moveInfo.animData.customHitBoxDefinition != null)
                            {
                                moveInfo.fixedSpeed = true;
                                moveInfo._animationSpeed = moveInfo.animData.customHitBoxDefinition.speed;
                            }
                        }

                        EditorGUILayout.Space();
                        EditorGUILayout.Space();

                        if (moveInfo.animData.clip != null)
                        {
                            moveInfo.animData.length = moveInfo.animData.clip.length;
                            moveInfo.wrapMode = (WrapMode)UFEEditorGUILayout.EnumPopup("Wrap Mode:", moveInfo.wrapMode, moveInfo);

                            moveInfo.disableHeadLook = UFEEditorGUILayout.Toggle("Disable Head Look", moveInfo.disableHeadLook, moveInfo);
                            moveInfo.applyRootMotion = UFEEditorGUILayout.Toggle("Apply Root Motion", moveInfo.applyRootMotion, moveInfo);
                            if (moveInfo.applyRootMotion)
                            {
                                EditorGUI.indentLevel += 1;
                                moveInfo.lockXMotion = UFEEditorGUILayout.Toggle("Lock X Motion", moveInfo.lockXMotion, moveInfo);
                                moveInfo.lockYMotion = UFEEditorGUILayout.Toggle("Lock Y Motion", moveInfo.lockYMotion, moveInfo);
                                moveInfo.lockZMotion = UFEEditorGUILayout.Toggle("Lock Z Motion", moveInfo.lockZMotion, moveInfo);
                                EditorGUI.indentLevel -= 1;
                            }
                            EditorGUILayout.Space();

                            if (moveInfo.animData.hitBoxDefinitionType == HitBoxDefinitionType.AutoMap)
                            {
                                UFEGUILayout.SubGroupTitle("Speed");
                                moveInfo.fixedSpeed = UFEEditorGUILayout.Toggle("Fixed Speed", moveInfo.fixedSpeed, moveInfo);
                                moveInfo._animationSpeed = UFEEditorGUILayout.Fix64Field("Base Speed:", (float)moveInfo._animationSpeed, moveInfo);
                                if (moveInfo._animationSpeed < .1) moveInfo._animationSpeed = .1;

                                float totalTime = moveInfo.animData.clip.length / (float)moveInfo._animationSpeed;

                                if (moveInfo.fixedSpeed)
                                {
                                    moveInfo.totalFrames = totalFramesTemp = totalFramesOriginal;

                                    EditorGUILayout.LabelField("Total Frames:", totalFramesOriginal.ToString());
                                    EditorGUILayout.LabelField("Total Seconds:", totalTime.ToString());
                                }
                                else
                                {
                                    moveInfo.speedKeyFrameToggle = UFEEditorGUILayout.Foldout(moveInfo.speedKeyFrameToggle, "Speed Key Frames", moveInfo);
                                    if (moveInfo.speedKeyFrameToggle)
                                    {
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                        {
                                            // Calculate Total Frames
                                            float animTime = 0;
                                            int frameCounter = 0;
                                            int currentKeyFrame = 0;
                                            float frameSpeed = (float)moveInfo._animationSpeed;
                                            do
                                            {
                                                int keyFrameCount = 0;
                                                foreach (AnimSpeedKeyFrame speedKeyFrame in moveInfo.animSpeedKeyFrame)
                                                {
                                                    keyFrameCount++;
                                                    if (frameCounter > speedKeyFrame.castingFrame && keyFrameCount > currentKeyFrame)
                                                    {
                                                        currentKeyFrame = keyFrameCount;
                                                        frameSpeed = (float)moveInfo._animationSpeed * (float)speedKeyFrame._speed;
                                                        break;
                                                    }
                                                }
                                                frameCounter++;
                                                animTime += (float)1 / moveInfo.fps * frameSpeed;

                                            } while (animTime < totalTime);

                                            totalFramesTemp = frameCounter;

                                            if (totalFramesTemp == 0) totalFramesTemp = moveInfo.totalFrames;
                                            totalTime = animTime;


                                            EditorGUI.indentLevel += 1;

                                            List<int> castingValues = new List<int>();
                                            foreach (AnimSpeedKeyFrame animationKeyFrame in moveInfo.animSpeedKeyFrame)
                                                castingValues.Add(animationKeyFrame.castingFrame);
                                            UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), totalFramesTemp, EditorGUI.indentLevel, position);

                                            int previousCastingFrame = 0;
                                            float displacement = 0;
                                            for (int i = 0; i < moveInfo.animSpeedKeyFrame.Length; i++)
                                            {
                                                EditorGUILayout.Space();
                                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                                                {
                                                    EditorGUILayout.Space();
                                                    EditorGUILayout.BeginHorizontal();
                                                    {
                                                        moveInfo.animSpeedKeyFrame[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.animSpeedKeyFrame[i].castingFrame, 0, totalFramesTemp, moveInfo);
                                                        if (GUILayout.Button("", "PaneOptions"))
                                                        {
                                                            UFEGUILayout.PaneOptions<AnimSpeedKeyFrame>(moveInfo, moveInfo.animSpeedKeyFrame, moveInfo.animSpeedKeyFrame[i], delegate (AnimSpeedKeyFrame[] newElement) { moveInfo.animSpeedKeyFrame = newElement; });
                                                        }
                                                    }
                                                    EditorGUILayout.EndHorizontal();
                                                    moveInfo.animSpeedKeyFrame[i]._speed = UFEEditorGUILayout.Fix64Field("New Speed:", (float)moveInfo.animSpeedKeyFrame[i]._speed, moveInfo);
                                                    if (moveInfo.animSpeedKeyFrame[i]._speed < .1) moveInfo.animSpeedKeyFrame[i]._speed = .1;
                                                    moveInfo.animSpeedKeyFrame[i].castingFrame = Mathf.Max(moveInfo.animSpeedKeyFrame[i].castingFrame, previousCastingFrame);
                                                    moveInfo.animSpeedKeyFrame[i].castingFrame = Mathf.Min(moveInfo.animSpeedKeyFrame[i].castingFrame, totalFramesTemp);

                                                    if (i == moveInfo.animSpeedKeyFrame.Length - 1)
                                                    {
                                                        displacement = totalFramesOriginal;
                                                    }
                                                    else
                                                    {
                                                        displacement = moveInfo.animSpeedKeyFrame[i + 1].castingFrame;
                                                    }

                                                    // Update Display Value
                                                    displacement -= moveInfo.animSpeedKeyFrame[i].castingFrame;
                                                    displacement /= (float)moveInfo.animSpeedKeyFrame[i]._speed;
                                                    if (displacement < 0) displacement = 0;
                                                    EditorGUILayout.LabelField("Frame Window (Aprox.):", displacement.ToString());

                                                    previousCastingFrame = moveInfo.animSpeedKeyFrame[i].castingFrame;

                                                    EditorGUILayout.Space();

                                                }
                                                EditorGUILayout.EndVertical();
                                                EditorGUILayout.Space();
                                            }

                                            if (UFEGUILayout.StyledButton("New Keyframe", moveInfo))
                                                moveInfo.animSpeedKeyFrame = UFEGUILayout.AddElement<AnimSpeedKeyFrame>(moveInfo.animSpeedKeyFrame, new AnimSpeedKeyFrame());

                                            EditorGUILayout.Space();
                                            EditorGUI.indentLevel -= 1;

                                        }
                                        EditorGUILayout.EndVertical();
                                    }

                                    string unsaved = totalFramesTemp != moveInfo.totalFrames ? "*" : "";
                                    EditorGUILayout.LabelField("New Time (seconds):", totalTime.ToString() + unsaved);
                                    EditorGUILayout.LabelField("Original Frames:", totalFramesOriginal.ToString());
                                    EditorGUILayout.BeginHorizontal();
                                    {
                                        EditorGUILayout.LabelField("Total frames:", totalFramesTemp.ToString() + unsaved);
                                        if (UFEGUILayout.StyledButton("Apply", moveInfo))
                                        {
                                            moveInfo.totalFrames = totalFramesTemp;
                                        }
                                    }
                                    EditorGUILayout.EndHorizontal();
                                }

                                EditorGUILayout.Space();
                            }

                            UFEGUILayout.SubGroupTitle("Blending");
                            moveInfo.overrideBlendingIn = UFEEditorGUILayout.Toggle("Override Blending (In)", moveInfo.overrideBlendingIn, moveInfo);
                            if (moveInfo.overrideBlendingIn)
                            {
                                moveInfo._blendingIn = UFEEditorGUILayout.Fix64Field("Blend In Duration:", (float)moveInfo._blendingIn, moveInfo);
                            }

                            moveInfo.overrideBlendingOut = UFEEditorGUILayout.Toggle("Override Blending (Out)", moveInfo.overrideBlendingOut, moveInfo);
                            if (moveInfo.overrideBlendingOut)
                            {
                                moveInfo._blendingOut = UFEEditorGUILayout.Fix64Field("Blend Out Duration:", (float)moveInfo._blendingOut, moveInfo);
                            }
                            EditorGUILayout.Space();


                            UFEGUILayout.SubGroupTitle("Orientation");
                            EditorGUIUtility.labelWidth = 230;
                            moveInfo.forceMirrorLeft = UFEEditorGUILayout.Toggle("Mirror Animation (Left)", moveInfo.forceMirrorLeft, moveInfo);
                            moveInfo.invertRotationLeft = UFEEditorGUILayout.Toggle("Rotate Character (Left)", moveInfo.invertRotationLeft, moveInfo);

                            EditorGUILayout.Space();
                            moveInfo.forceMirrorRight = UFEEditorGUILayout.Toggle("Mirror Animation (Right)", moveInfo.forceMirrorRight, moveInfo);
                            moveInfo.invertRotationRight = UFEEditorGUILayout.Toggle("Rotate Character (Right)", moveInfo.invertRotationRight, moveInfo);
                            EditorGUILayout.Space();


                            UFEGUILayout.SubGroupTitle("Preview");
                            EditorGUIUtility.labelWidth = 180;

                            moveInfo.characterPrefabStorage = (PrefabStorageType)UFEEditorGUILayout.EnumPopup("Loading Method:", moveInfo.characterPrefabStorage, moveInfo);
                            if (moveInfo.characterPrefabStorage == PrefabStorageType.ResourcesFolder)
                            {
                                moveInfo.prefabResourcePath = UFEEditorGUILayout.TextField("Prefab Path:", moveInfo.prefabResourcePath, moveInfo);
                            }
                            else
                            {
                                moveInfo.characterPrefab = (GameObject)UFEEditorGUILayout.ObjectField("Character Prefab:", moveInfo.characterPrefab, typeof(UnityEngine.GameObject), moveInfo);
                            }

                            moveInfo.rotationPreview = UFEEditorGUILayout.Vector3Field("Rotation Preview:", moveInfo.rotationPreview, moveInfo);

                            if (characterPrefab == null)
                            {
                                if (UFEGUILayout.StyledButton("Animation Preview"))
                                {
                                    EditorWindow.FocusWindowIfItsOpen<SceneView>();

                                    GameObject selectedCharacterPrefab = null;
                                    if (moveInfo.characterPrefabStorage == PrefabStorageType.ResourcesFolder)
                                    {
                                        selectedCharacterPrefab = Resources.Load<GameObject>(moveInfo.prefabResourcePath);
                                    }
                                    else
                                    {
                                        selectedCharacterPrefab = moveInfo.characterPrefab;
                                    }

                                    if (selectedCharacterPrefab != null)
                                    {
                                        if (EditorApplication.isPlayingOrWillChangePlaymode)
                                        {
                                            characterWarning = true;
                                            errorMsg = "You can't preview animations while in play mode.";
                                        }
                                        else if (PrefabUtility.GetPrefabAssetType(selectedCharacterPrefab) != PrefabAssetType.Regular)
                                        {
                                            characterWarning = true;
                                            errorMsg = "This character is not a prefab.";
                                            selectedCharacterPrefab = null;
                                        }
                                        else if (selectedCharacterPrefab.GetComponent<HitBoxesScript>() == null)
                                        {
                                            characterWarning = true;
                                            errorMsg = "This character doesn't have hitboxes.\n Please add the HitboxScript component to the prefab and try again.";
                                            selectedCharacterPrefab = null;
                                        }
                                        else
                                        {
                                            characterWarning = false;
                                            errorMsg = "";
                                            UFEGUILayout.ResetSceneView();

                                            characterPrefab = (GameObject)PrefabUtility.InstantiatePrefab(selectedCharacterPrefab);
                                            characterPrefab.transform.position = new Vector3(0, 0, 0);
                                            characterPrefab.transform.rotation = Quaternion.Euler(moveInfo.rotationPreview);

                                            // AnimationSampler(characterPrefab, moveInfo.animData.clip, 0, true, true, moveInfo.forceMirrorLeft, moveInfo.invertRotationLeft);
                                        }
                                    }
                                    else
                                    {
                                        characterWarning = true;
                                        errorMsg = "Character Prefab not found.";
                                    }
                                }

                                if (characterWarning)
                                {
                                    GUILayout.BeginHorizontal("GroupBox");
                                    GUILayout.FlexibleSpace();
                                    GUILayout.Label(errorMsg, "CN EntryWarn");
                                    GUILayout.FlexibleSpace();
                                    GUILayout.EndHorizontal();
                                }
                            }

                            if (characterPrefab != null)
                            {
                                UFEEditorUtilities.AnimationSlider(ref smoothPreview, ref animFrame, 0, maxCastingFrame);

                                EditorGUILayout.Space();

                                if (cameraOptions)
                                {
                                    GUILayout.BeginHorizontal("GroupBox");
                                    GUILayout.Label("You must close 'Cinematic Options' first.", "CN EntryError");
                                    GUILayout.EndHorizontal();
                                }

                                smoothPreview = UFEEditorGUILayout.Toggle("Smooth Preview", smoothPreview, moveInfo);
                                AnimationSampler(characterPrefab, moveInfo.animData.clip, 0, true, true, moveInfo.forceMirrorLeft, moveInfo.invertRotationLeft);

                                EditorGUILayout.LabelField("Current Speed:", currentSpeed.ToString());

                                EditorGUILayout.Space();

                                EditorGUILayout.BeginHorizontal();
                                {
                                    if (UFEGUILayout.StyledButton("Reset Scene View"))
                                    {
                                        UFEGUILayout.ResetSceneView();
                                    }
                                    if (UFEGUILayout.StyledButton("Close Preview")) Clear(true, true);
                                }
                                EditorGUILayout.EndHorizontal();

                                EditorGUILayout.Space();
                            }
                        }
                        EditorGUI.indentLevel -= 1;
                        EditorGUIUtility.labelWidth = 150;

                    }
                    EditorGUILayout.EndVertical();
                }
                else if (characterPrefab != null && !cameraOptions)
                {
                    Clear(true, true);
                }

            }
            EditorGUILayout.EndVertical();
        }
    }
}
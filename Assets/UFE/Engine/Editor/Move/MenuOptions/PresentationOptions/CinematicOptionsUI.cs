using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class CinematicOptionsUI
    {
        public static void Edit(
            ref bool cameraOptions,
            ref float animTime,
            ref float animFrame,
            ref float camTime,
            ref float prevCamTime,
            ref float initialFieldOfView,
            ref Vector3 initialCamPosition,
            ref Quaternion initialCamRotation,
            ref bool characterWarning,
            ref string errorMsg,
            int maxCastingFrame,
            bool animationOptions,
            Rect position,
            ref GameObject characterPrefab,
            ref GameObject emulatedPlayer,
            ref GameObject emulatedCamera,
            MoveInfo moveInfo,
            ref GlobalInfo globalInfo,
            Action<GameObject, AnimationClip, int, bool, bool, bool, bool> AnimationSampler,
            Action<bool, bool> Clear
        )
        {
            // Cinematic Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    cameraOptions = UFEEditorGUILayout.Foldout(cameraOptions, "Cinematic Options (" + moveInfo.cameraMovements.Length + ")", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(moveInfo, moveInfo.cameraMovements,
                            delegate (CinematicCamera[] newElement)
                            {
                                moveInfo.cameraMovements = newElement;
                            },
                            "move:cinematics"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (cameraOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUI.indentLevel += 1;
                        List<int> castingValues = new List<int>();
                        foreach (CinematicCamera cameraMovement in moveInfo.cameraMovements)
                            castingValues.Add(cameraMovement.castingFrame);
                        UFEGUILayout.StyledMarker("Casting Timeline", castingValues.ToArray(), maxCastingFrame, EditorGUI.indentLevel, position);

                        for (int i = 0; i < moveInfo.cameraMovements.Length; i++)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                            {
                                EditorGUILayout.Space();
                                EditorGUILayout.BeginHorizontal();
                                {
                                    moveInfo.cameraMovements[i].castingFrame = UFEEditorGUILayout.IntSlider("Casting Frame:", moveInfo.cameraMovements[i].castingFrame, 0, maxCastingFrame, moveInfo);
                                    if (GUILayout.Button("", "PaneOptions"))
                                    {
                                        UFEGUILayout.PaneOptions<CinematicCamera>(moveInfo, moveInfo.cameraMovements, moveInfo.cameraMovements[i], delegate (CinematicCamera[] newElement) { moveInfo.cameraMovements = newElement; });
                                    }
                                }
                                EditorGUILayout.EndHorizontal();

                                Camera sceneCam = GameObject.FindFirstObjectByType<Camera>();

                                EditorGUILayout.Space();
                                moveInfo.cameraMovements[i]._duration = UFEEditorGUILayout.Fix64Field("Duration (seconds):", (float)moveInfo.cameraMovements[i]._duration, moveInfo);
                                if (moveInfo.cameraMovements[i]._duration <= 0) moveInfo.cameraMovements[i]._duration = .1;
                                moveInfo.cameraMovements[i].freezePhysics = UFEEditorGUILayout.Toggle("Freeze Physics", moveInfo.cameraMovements[i].freezePhysics, moveInfo);
                                EditorGUIUtility.labelWidth = 210;
                                moveInfo.cameraMovements[i]._myAnimationSpeed = UFEEditorGUILayout.Slider("Character Animation Speed (%):", (float)moveInfo.cameraMovements[i]._myAnimationSpeed, 0, 999, moveInfo);
                                moveInfo.cameraMovements[i]._opAnimationSpeed = UFEEditorGUILayout.Slider("Opponent Animation Speed (%):", (float)moveInfo.cameraMovements[i]._opAnimationSpeed, 0, 999, moveInfo);
                                moveInfo.cameraMovements[i].invertOnRightSide = UFEEditorGUILayout.Toggle("Invert Motion On Right Side", moveInfo.cameraMovements[i].invertOnRightSide, moveInfo);
                                EditorGUIUtility.labelWidth = 150;

                                EditorGUILayout.Space();
                                int animationWindow = Mathf.RoundToInt((float)(moveInfo.cameraMovements[i]._duration * moveInfo.fps) * (float)(moveInfo.cameraMovements[i]._myAnimationSpeed * 0.01));
                                EditorGUILayout.LabelField("Animation Window:", animationWindow + (animationWindow == 1 ? " frame" : " frames"));

                                CinematicType typeTemp = moveInfo.cameraMovements[i].cinematicType;
                                moveInfo.cameraMovements[i].cinematicType = (CinematicType)UFEEditorGUILayout.EnumPopup("Cinematic Type:", moveInfo.cameraMovements[i].cinematicType, moveInfo);
                                EditorGUILayout.Space();

                                if (typeTemp != moveInfo.cameraMovements[i].cinematicType) Clear(true, true);

                                if (moveInfo.cameraMovements[i].cinematicType == CinematicType.CameraEditor)
                                {
                                    EditorGUILayout.Space();
                                    UFEGUILayout.SubGroupTitle("Camera Editor");
                                    EditorGUILayout.Space();

                                    moveInfo.cameraMovements[i].keyFramesToggle = UFEEditorGUILayout.Foldout(moveInfo.cameraMovements[i].keyFramesToggle, "Motion Key Frames (" + moveInfo.cameraMovements[i].keyFrames.Length + ")", moveInfo);
                                    if (moveInfo.cameraMovements[i].keyFramesToggle)
                                    {
                                        EditorGUI.indentLevel += 1;
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                        {
                                            float initialTime = moveInfo.cameraMovements[i].castingFrame / (float)moveInfo.fps;

                                            for (int y = 0; y < moveInfo.cameraMovements[i].keyFrames.Length; y++)
                                            {
                                                float totalTime = initialTime + (float)moveInfo.cameraMovements[i]._duration;
                                                float maxTime = totalTime;
                                                float minTime = initialTime;
                                                if (y > 0)
                                                    minTime = (float)moveInfo.cameraMovements[i].keyFrames[y - 1].time;

                                                if (y < moveInfo.cameraMovements[i].keyFrames.Length - 1)
                                                    maxTime = (float)moveInfo.cameraMovements[i].keyFrames[y + 1].time;

                                                EditorGUILayout.Space();
                                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                                {
                                                    EditorGUILayout.Space();
                                                    EditorGUILayout.BeginHorizontal();
                                                    {
                                                        moveInfo.cameraMovements[i].keyFrames[y].time = (float)UFEEditorGUILayout.Slider("Casting Time:", moveInfo.cameraMovements[i].keyFrames[y].time, initialTime, totalTime, moveInfo);
                                                        if (moveInfo.cameraMovements[i].keyFrames[y].time < minTime) moveInfo.cameraMovements[i].keyFrames[y].time = minTime;
                                                        if (moveInfo.cameraMovements[i].keyFrames[y].time > maxTime && maxTime > 0) moveInfo.cameraMovements[i].keyFrames[y].time = maxTime;

                                                        if (GUILayout.Button("", "PaneOptions"))
                                                        {
                                                            UFEGUILayout.PaneOptions<CameraKeyFrame>(moveInfo, moveInfo.cameraMovements[i].keyFrames, moveInfo.cameraMovements[i].keyFrames[y], delegate (CameraKeyFrame[] newElement) { moveInfo.cameraMovements[i].keyFrames = newElement; });
                                                        }
                                                    }
                                                    EditorGUILayout.EndHorizontal();

                                                    int approxAnimFrame = moveInfo.cameraMovements[i].castingFrame + Mathf.FloorToInt((float)(moveInfo.cameraMovements[i].keyFrames[y].time * moveInfo.fps) * (float)(moveInfo.cameraMovements[i]._myAnimationSpeed * 0.01));
                                                    EditorGUILayout.LabelField("Approx. Frame:", approxAnimFrame.ToString());

                                                    EditorGUILayout.Space();
                                                    EditorGUIUtility.labelWidth = 170;
                                                    moveInfo.cameraMovements[i].keyFrames[y].position = UFEEditorGUILayout.Vector3Field("Move To:", moveInfo.cameraMovements[i].keyFrames[y].position, moveInfo);
                                                    moveInfo.cameraMovements[i].keyFrames[y].rotation = UFEEditorGUILayout.Vector3Field("Rotate To:", moveInfo.cameraMovements[i].keyFrames[y].rotation, moveInfo);
                                                    moveInfo.cameraMovements[i].keyFrames[y].fieldOfView = (float)UFEEditorGUILayout.Slider("Field of View:", moveInfo.cameraMovements[i].keyFrames[y].fieldOfView, 1, 179, moveInfo);
                                                    EditorGUIUtility.labelWidth = 150;

                                                    EditorGUILayout.Space();
                                                    EditorGUILayout.Space();
                                                    EditorGUILayout.BeginHorizontal();
                                                    {
                                                        if (UFEGUILayout.StyledButton("Use Initial Preview Values", moveInfo))
                                                        {
                                                            moveInfo.cameraMovements[i].keyFrames[y].fieldOfView = initialFieldOfView;
                                                            moveInfo.cameraMovements[i].keyFrames[y].position = initialCamPosition;
                                                            moveInfo.cameraMovements[i].keyFrames[y].rotation = initialCamRotation.eulerAngles;
                                                        }

                                                        if (UFEGUILayout.StyledButton("Snap Current Camera Info", moveInfo))
                                                        {
                                                            moveInfo.cameraMovements[i].keyFrames[y].fieldOfView = sceneCam.fieldOfView;
                                                            if (emulatedPlayer != null)
                                                            {
                                                                moveInfo.cameraMovements[i].keyFrames[y].position = emulatedPlayer.transform.InverseTransformPoint(sceneCam.transform.position);
                                                            }
                                                            else
                                                            {
                                                                moveInfo.cameraMovements[i].keyFrames[y].position = sceneCam.transform.position;
                                                            }
                                                            moveInfo.cameraMovements[i].keyFrames[y].rotation = sceneCam.transform.localRotation.eulerAngles;
                                                        }
                                                    }
                                                    EditorGUILayout.EndHorizontal();
                                                    EditorGUILayout.Space();
                                                }
                                                EditorGUILayout.EndVertical();
                                            }

                                            if (UFEGUILayout.StyledButton("New Key Frame", moveInfo))
                                                moveInfo.cameraMovements[i].keyFrames = UFEGUILayout.AddElement<CameraKeyFrame>(moveInfo.cameraMovements[i].keyFrames, new CameraKeyFrame());
                                            EditorGUILayout.Space();
                                        }
                                        EditorGUILayout.EndVertical();
                                        EditorGUI.indentLevel -= 1;
                                    }
                                }
                                else if (moveInfo.cameraMovements[i].cinematicType == CinematicType.LegacyCameraEditor)
                                {
                                    EditorGUILayout.Space();
                                    UFEGUILayout.SubGroupTitle("Camera Editor (Legacy)");
                                    EditorGUILayout.Space();

                                    moveInfo.cameraMovements[i].camSpeed = (float)UFEEditorGUILayout.Slider("Movement Speed:", moveInfo.cameraMovements[i].camSpeed, 1, 100, moveInfo);
                                    moveInfo.cameraMovements[i].position = UFEEditorGUILayout.Vector3Field("Final Position:", moveInfo.cameraMovements[i].position, moveInfo);
                                    moveInfo.cameraMovements[i].rotation = UFEEditorGUILayout.Vector3Field("Final Rotation:", moveInfo.cameraMovements[i].rotation, moveInfo);
                                    moveInfo.cameraMovements[i].fieldOfView = (float)UFEEditorGUILayout.Slider("Final Field of View:", moveInfo.cameraMovements[i].fieldOfView, 1, 179, moveInfo);

                                    if (UFEGUILayout.StyledButton("Snap Current Camera Info", moveInfo))
                                    {
                                        moveInfo.cameraMovements[i].fieldOfView = sceneCam.fieldOfView;
                                        if (emulatedPlayer != null)
                                        {
                                            moveInfo.cameraMovements[i].position = emulatedPlayer.transform.InverseTransformPoint(sceneCam.transform.position);
                                        }
                                        else
                                        {
                                            moveInfo.cameraMovements[i].position = sceneCam.transform.position;
                                        }
                                        moveInfo.cameraMovements[i].rotation = sceneCam.transform.localRotation.eulerAngles;
                                    }
                                    EditorGUILayout.Space();
                                }
                                else if (moveInfo.cameraMovements[i].cinematicType == CinematicType.AnimationFile)
                                {
                                    EditorGUILayout.Space();
                                    UFEGUILayout.SubGroupTitle("Animation File");
                                    EditorGUILayout.Space();

                                    moveInfo.cameraMovements[i].animationClip = (AnimationClip)UFEEditorGUILayout.ObjectField("Animation Clip:", moveInfo.cameraMovements[i].animationClip, typeof(UnityEngine.AnimationClip), moveInfo);
                                    moveInfo.cameraMovements[i].animationState = UFEEditorGUILayout.TextField("Animation State:", moveInfo.cameraMovements[i].animationState, moveInfo);
                                    moveInfo.cameraMovements[i].camAnimationSpeed = Mathf.Clamp((float)UFEEditorGUILayout.Fix64Field("Animation Speed:", moveInfo.cameraMovements[i].camAnimationSpeed, moveInfo), .1f, 99999);

                                    moveInfo.cameraMovements[i].gameObjectPosition = UFEEditorGUILayout.Vector3Field("Parent Game Object Position:", moveInfo.cameraMovements[i].gameObjectPosition, moveInfo);
                                    moveInfo.cameraMovements[i].position = UFEEditorGUILayout.Vector3Field("Child Camera Position (relative):", moveInfo.cameraMovements[i].position, moveInfo);
                                    moveInfo.cameraMovements[i].rotation = UFEEditorGUILayout.Vector3Field("Child Camera Rotation:", moveInfo.cameraMovements[i].rotation, moveInfo);
                                    moveInfo.cameraMovements[i].fieldOfView = (float)UFEEditorGUILayout.Slider("Field of View:", moveInfo.cameraMovements[i].fieldOfView, 1, 179, moveInfo);
                                    moveInfo.cameraMovements[i].blendSpeed = (float)UFEEditorGUILayout.Slider("Blend Speed:", moveInfo.cameraMovements[i].blendSpeed, 1, 100, moveInfo);

                                    if (moveInfo.cameraMovements[i].animationClip != null && moveInfo.cameraMovements[i].camAnimationSpeed != 0)
                                    {
                                        moveInfo.cameraMovements[i]._duration = moveInfo.cameraMovements[i].animationClip.length / moveInfo.cameraMovements[i].camAnimationSpeed;
                                    }
                                }
                                else if (moveInfo.cameraMovements[i].cinematicType == CinematicType.Prefab)
                                {
                                    EditorGUILayout.Space();
                                    UFEGUILayout.SubGroupTitle("Prefab");
                                    EditorGUILayout.Space();

                                    moveInfo.cameraMovements[i].prefab = (GameObject)UFEEditorGUILayout.ObjectField("Prefab:", moveInfo.cameraMovements[i].prefab, typeof(UnityEngine.GameObject), moveInfo);
                                }

                                EditorGUILayout.Space();
                                UFEGUILayout.SubGroupTitle("Preview");
                                EditorGUILayout.Space();

                                InitialCameraStatus(ref initialFieldOfView, ref initialCamPosition, ref initialCamRotation, moveInfo, ref globalInfo);

                                if (characterPrefab == null && !moveInfo.cameraMovements[i].previewToggle && moveInfo.cameraMovements[i].cinematicType != CinematicType.Prefab)
                                {
                                    if (UFEGUILayout.StyledButton("Motion Preview"))
                                    {
                                        bool otherPreviewsOpen = false;
                                        foreach (CinematicCamera camMove in moveInfo.cameraMovements)
                                            if (camMove.previewToggle) otherPreviewsOpen = true;

                                        characterPrefab = null;
                                        if (moveInfo.characterPrefabStorage == PrefabStorageType.ResourcesFolder)
                                        {
                                            characterPrefab = Resources.Load<GameObject>(moveInfo.prefabResourcePath);
                                        }
                                        else
                                        {
                                            characterPrefab = moveInfo.characterPrefab;
                                        }

                                        if (characterPrefab == null)
                                        {
                                            characterWarning = true;
                                            errorMsg = "You must have a character assigned under Animation -> Character Prefab.";
                                        }
                                        else if (EditorApplication.isPlayingOrWillChangePlaymode)
                                        {
                                            characterPrefab = null;
                                            characterWarning = true;
                                            errorMsg = "You can't preview animations while in play mode.";
                                        }
                                        else if (moveInfo.cameraMovements[i].cinematicType == CinematicType.AnimationFile &&
                                                 moveInfo.cameraMovements[i].animationClip == null)
                                        {
                                            characterPrefab = null;
                                            characterWarning = true;
                                            errorMsg = "No animation assigned.";
                                        }
                                        else if (otherPreviewsOpen)
                                        {
                                            characterWarning = true;
                                            errorMsg = "You can open only one camera preview at the time.";
                                        }
                                        else
                                        {
                                            characterWarning = false;

                                            System.Reflection.Assembly assembly = typeof(UnityEditor.EditorWindow).Assembly;
                                            System.Type type = assembly.GetType("UnityEditor.GameView");
                                            EditorWindow gameview = EditorWindow.GetWindow(type);
                                            gameview.Focus();
                                            //EditorCamera.SetPosition(Vector3.up * 4);
                                            //EditorCamera.SetRotation(Quaternion.identity);
                                            //EditorCamera.SetOrthographic(true);
                                            //EditorCamera.SetSize(8);

                                            characterPrefab = (GameObject)PrefabUtility.InstantiatePrefab(characterPrefab);
                                            emulatedPlayer = new GameObject();
                                            emulatedPlayer.name = "Emulated Player";
                                            emulatedPlayer.transform.position = new Vector3(0, 0, 0);
                                            characterPrefab.transform.parent = emulatedPlayer.transform;

                                            camTime = 0;
                                            moveInfo.cameraMovements[i].previewToggle = true;
                                        }
                                    }

                                    if (characterWarning)
                                    {
                                        GUILayout.BeginHorizontal("GroupBox");
                                        GUILayout.Label(errorMsg, "CN EntryWarn");
                                        GUILayout.EndHorizontal();
                                    }
                                }
                                else if (emulatedPlayer != null && moveInfo.cameraMovements[i].previewToggle)
                                {
                                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                    {
                                        EditorGUILayout.Space();

                                        EditorGUI.indentLevel += 1;

                                        if (animFrame == 0) animFrame = moveInfo.cameraMovements[i].castingFrame;

                                        if (moveInfo.cameraMovements[i].cinematicType == CinematicType.CameraEditor)
                                        {
                                            camTime = (float)UFEEditorGUILayout.Slider("Timeline", camTime, 0, (float)moveInfo.cameraMovements[i]._duration, moveInfo);

                                            string keyFrameIndex = "None";
                                            CameraKeyFrame currentKeyFrame = null;
                                            CameraKeyFrame nextKeyFrame = null;
                                            float duration = (float)moveInfo.cameraMovements[i]._duration;
                                            for (int y = 0; y < moveInfo.cameraMovements[i].keyFrames.Length; y++)
                                            {
                                                if (y == 0 && moveInfo.cameraMovements[i].keyFrames[y].time > 0)
                                                {
                                                    currentKeyFrame = new CameraKeyFrame();
                                                    currentKeyFrame.position = initialCamPosition;
                                                    currentKeyFrame.rotation = initialCamRotation.eulerAngles;
                                                    currentKeyFrame.fieldOfView = initialFieldOfView;
                                                    duration = moveInfo.cameraMovements[i].keyFrames[y].time;
                                                    nextKeyFrame = currentKeyFrame;
                                                }
                                                if (camTime >= moveInfo.cameraMovements[i].keyFrames[y].time)
                                                {
                                                    keyFrameIndex = y.ToString();
                                                    currentKeyFrame = moveInfo.cameraMovements[i].keyFrames[y];

                                                    if (y < moveInfo.cameraMovements[i].keyFrames.Length - 1)
                                                    {
                                                        duration = moveInfo.cameraMovements[i].keyFrames[y + 1].time - moveInfo.cameraMovements[i].keyFrames[y].time;
                                                        nextKeyFrame = moveInfo.cameraMovements[i].keyFrames[y + 1];
                                                    }
                                                    else
                                                    {
                                                        duration = (float)moveInfo.cameraMovements[i]._duration - moveInfo.cameraMovements[i].keyFrames[y].time;
                                                        nextKeyFrame = currentKeyFrame;
                                                    }
                                                }
                                            }

                                            EditorGUILayout.LabelField("Key Frame: ", keyFrameIndex);

                                            if (currentKeyFrame != null)
                                            {
                                                Vector3 initialPos = emulatedPlayer.transform.TransformPoint(currentKeyFrame.position);
                                                Vector3 targetPos = emulatedPlayer.transform.TransformPoint(nextKeyFrame.position);
                                                Quaternion initialRot = Quaternion.Euler(currentKeyFrame.rotation);
                                                Quaternion targetRot = Quaternion.Euler(nextKeyFrame.rotation);

                                                float initialFoV = currentKeyFrame.fieldOfView;
                                                float targetFoV = nextKeyFrame.fieldOfView;

                                                float camTimeSpeedModifier = camTime - currentKeyFrame.time;
                                                float journey = camTimeSpeedModifier / duration;
                                                if (journey > 1 || journey is float.NaN) journey = 1;

                                                if (sceneCam != null && prevCamTime != camTime)
                                                {
                                                    sceneCam.transform.position = Vector3.Lerp(initialPos, targetPos, journey);
                                                    sceneCam.transform.localRotation = Quaternion.Slerp(initialRot, targetRot, journey);
                                                    sceneCam.fieldOfView = Mathf.Lerp(initialFoV, targetFoV, journey);
                                                }
                                            }
                                        }
                                        else if (moveInfo.cameraMovements[i].cinematicType == CinematicType.LegacyCameraEditor)
                                        {
                                            camTime = (float)UFEEditorGUILayout.Slider("Timeline", camTime, 0, (float)moveInfo.cameraMovements[i]._duration, moveInfo);

                                            Vector3 targetPos = emulatedPlayer.transform.TransformPoint(moveInfo.cameraMovements[i].position);
                                            Quaternion targetRot = Quaternion.Euler(moveInfo.cameraMovements[i].rotation);
                                            float targetFoV = moveInfo.cameraMovements[i].fieldOfView;
                                            float camTimeSpeedModifier = camTime * moveInfo.cameraMovements[i].camSpeed;
                                            float journey = camTimeSpeedModifier / (float)moveInfo.cameraMovements[i]._duration;
                                            if (journey > 1) journey = 1;

                                            if (sceneCam != null && prevCamTime != camTime)
                                            {
                                                sceneCam.transform.position = Vector3.Lerp(initialCamPosition, targetPos, journey);
                                                sceneCam.transform.localRotation = Quaternion.Slerp(initialCamRotation, targetRot, journey);
                                                sceneCam.fieldOfView = Mathf.Lerp(initialFieldOfView, targetFoV, journey);
                                            }
                                        }
                                        else if (moveInfo.cameraMovements[i].cinematicType == CinematicType.AnimationFile)
                                        {
                                            if (emulatedCamera == null)
                                            {
                                                Clear(true, true);
                                                return;
                                            }
                                            sceneCam.fieldOfView = moveInfo.cameraMovements[i].fieldOfView;
                                            camTime = (float)UFEEditorGUILayout.Slider("Timeline", camTime, 0, moveInfo.cameraMovements[i].animationClip.length, moveInfo);
                                            AnimationSamplerOverload(moveInfo, ref animTime, animFrame, emulatedCamera, moveInfo.cameraMovements[i].animationClip, moveInfo.cameraMovements[i].castingFrame, moveInfo.cameraMovements[i].camAnimationSpeed);
                                        }
                                        prevCamTime = camTime;

                                        /*if (moveInfo.cameraMovements[i].freezeAnimation) {
                                            animFrame = moveInfo.cameraMovements[i].castingFrame;
                                        }else{
                                            animFrame = moveInfo.cameraMovements[i].castingFrame + Mathf.Floor(camTime * moveInfo.fps);
                                        }*/
                                        animFrame = moveInfo.cameraMovements[i].castingFrame + (Mathf.Floor(camTime * moveInfo.fps) *
                                                                                                ((float)moveInfo.cameraMovements[i]._myAnimationSpeed / 100));
                                        AnimationSampler(characterPrefab, moveInfo.animData.clip, 0, true, true, moveInfo.forceMirrorLeft, moveInfo.invertRotationLeft);



                                        if (UFEGUILayout.StyledButton("Close Preview"))
                                        {
                                            Clear(true, true);
                                            EditorWindow.FocusWindowIfItsOpen<SceneView>();
                                        }

                                        EditorGUI.indentLevel -= 1;
                                        EditorGUILayout.Space();

                                    }
                                    EditorGUILayout.EndVertical();
                                }
                                EditorGUILayout.Space();
                            }
                            EditorGUILayout.EndVertical();
                        }
                        if (UFEGUILayout.StyledButton("New Cinematic", moveInfo))
                            moveInfo.cameraMovements = UFEGUILayout.AddElement<CinematicCamera>(moveInfo.cameraMovements, new CinematicCamera());
                        EditorGUILayout.Space();

                        EditorGUI.indentLevel -= 1;
                    }
                    EditorGUILayout.EndVertical();

                }
                else if (!animationOptions && characterPrefab != null)
                {
                    Clear(true, true);
                }

            }
            EditorGUILayout.EndVertical();
        }

        private static void InitialCameraStatus(ref float initialFieldOfView, ref Vector3 initialCamPosition, ref Quaternion initialCamRotation, MoveInfo moveInfo, ref GlobalInfo globalInfo)
        {
            if (globalInfo != null)
            {
                initialFieldOfView = globalInfo.cameraOptions.initialFieldOfView;
                if (moveInfo.gameplayType == GameplayType._2DFighter)
                {
                    initialCamPosition = globalInfo.cameraOptions.initialDistance;
                    initialCamRotation = Quaternion.Euler(globalInfo.cameraOptions.initialRotation);
                }
                else
                {
                    initialCamPosition = new Vector3(0, globalInfo.cameraOptions.height3d, -globalInfo.cameraOptions.distance3d);
                    initialCamRotation = Quaternion.identity;
                }
            }
            initialCamPosition = UFEEditorGUILayout.Vector3Field("Estimated Initial Position:", initialCamPosition, moveInfo);
            initialCamRotation = Quaternion.Euler(UFEEditorGUILayout.Vector3Field("Estimated Initial Rotation:", initialCamRotation.eulerAngles, moveInfo));
            initialFieldOfView = (float)UFEEditorGUILayout.Slider("Initial Field of View:", initialFieldOfView, 1, 179, moveInfo);
            EditorGUILayout.Space();
            globalInfo = (GlobalInfo)UFEEditorGUILayout.ObjectField("Copy from a file:", globalInfo, typeof(GlobalInfo), moveInfo, GUILayout.ExpandWidth(true));
            EditorGUI.BeginDisabledGroup(globalInfo == null);
            {
                if (UFEGUILayout.StyledButton("Clear")) globalInfo = null;
            }
            EditorGUI.EndDisabledGroup();
        }

        private static void AnimationSamplerOverload(MoveInfo moveInfo, ref float animTime, float animFrame, GameObject targetObj, AnimationClip animationClip, int castingFrame, float speed)
        {
            //float tempAnimFrame = animFrame > 0 ? animFrame - 1 : animFrame;
            animTime = (animFrame - castingFrame) / moveInfo.fps * speed;
            if (animTime < 0) animTime = 0;

            if (animFrame > castingFrame) animationClip.SampleAnimation(targetObj, animTime);
        }

    }
}

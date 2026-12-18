using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class CameraOptionsUI
    {
        public static void Edit(
            ref bool showCameraOptions,
            GlobalInfo globalInfo
        )
        {
            // Camera Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showCameraOptions = UFEEditorGUILayout.Foldout(showCameraOptions, "Camera Options", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.cameraOptions,
                            delegate (CameraOptions newElement)
                            {
                                globalInfo.cameraOptions = newElement;
                            },
                            "global:camera"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showCameraOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;
                        EditorGUIUtility.labelWidth = 200;

                        if (globalInfo.gameplayType == GameplayType._2DFighter)
                        {
                            globalInfo.cameraOptions.initialDistance = UFEEditorGUILayout.Vector3Field("Initial Distance:", globalInfo.cameraOptions.initialDistance, globalInfo);
                            globalInfo.cameraOptions.initialRotation = UFEEditorGUILayout.Vector3Field("Initial Rotation:", globalInfo.cameraOptions.initialRotation, globalInfo);
                            globalInfo.cameraOptions.leftBoundary = (float)UFEEditorGUILayout.Fix64Field("Left Boundary:", globalInfo.cameraOptions.leftBoundary, globalInfo);
                            globalInfo.cameraOptions.rightBoundary = (float)UFEEditorGUILayout.Fix64Field("Right Boundary:", globalInfo.cameraOptions.rightBoundary, globalInfo);
                            globalInfo.cameraOptions.verticalPriority = (VerticalPriority)UFEEditorGUILayout.EnumPopup("Vertical Follow:", globalInfo.cameraOptions.verticalPriority, globalInfo);
                            if (globalInfo.cameraOptions.verticalPriority != VerticalPriority.Disabled)
                                globalInfo.cameraOptions.verticalThreshold = (float)UFEEditorGUILayout.Fix64Field("-Minimum Height:", globalInfo.cameraOptions.verticalThreshold, globalInfo);
                        }
#if !UFE_LITE && !UFE_BASIC
                        else if (globalInfo.gameplayType == GameplayType._3DFighter)
                        {
                            globalInfo.cameraOptions.distance3d = (float)UFEEditorGUILayout.Fix64Field("Default Distance:", globalInfo.cameraOptions.distance3d, globalInfo);
                            globalInfo.cameraOptions.height3d = (float)UFEEditorGUILayout.Fix64Field("Height:", globalInfo.cameraOptions.height3d, globalInfo);
                            globalInfo.cameraOptions.dollyAngle = (float)UFEEditorGUILayout.Fix64Field("Dolly Angle:", globalInfo.cameraOptions.dollyAngle, globalInfo);
                            globalInfo.cameraOptions.stabilizeDolly = UFEEditorGUILayout.Toggle("Stabilize Dolly", globalInfo.cameraOptions.stabilizeDolly, globalInfo);
                        }
                        else
                        {
                            globalInfo.cameraOptions.initialDistance = UFEEditorGUILayout.Vector3Field("Initial Position:", globalInfo.cameraOptions.initialDistance, globalInfo);
                            globalInfo.cameraOptions.initialRotation = UFEEditorGUILayout.Vector3Field("Initial Rotation:", globalInfo.cameraOptions.initialRotation, globalInfo);
                            globalInfo.cameraOptions.followCharacters = UFEEditorGUILayout.Toggle("Follow Characters", globalInfo.cameraOptions.followCharacters, globalInfo);
                        }
#endif
                        globalInfo.cameraOptions.enableLookAt = UFEEditorGUILayout.Toggle("Enable LookAt", globalInfo.cameraOptions.enableLookAt, globalInfo);
                        if (globalInfo.cameraOptions.enableLookAt)
                        {
                            globalInfo.cameraOptions.rotationSpeed = (float)UFEEditorGUILayout.Fix64Field("- Rotation Speed:", globalInfo.cameraOptions.rotationSpeed, globalInfo);
                            globalInfo.cameraOptions.rotationOffSet = UFEEditorGUILayout.Vector3Field("- Rotation Offset:", globalInfo.cameraOptions.rotationOffSet, globalInfo);
                            globalInfo.cameraOptions.motionSensor = (MotionSensor)UFEEditorGUILayout.EnumPopup("- Motion Sensor:", globalInfo.cameraOptions.motionSensor, globalInfo);
                            if (globalInfo.cameraOptions.motionSensor != MotionSensor.None)
                                globalInfo.cameraOptions.motionSensibility = (float)UFEEditorGUILayout.Fix64Field("-- Sensibility", globalInfo.cameraOptions.motionSensibility, globalInfo);
                        }

                        EditorGUILayout.Space();

                        globalInfo.cameraOptions.initialFieldOfView = (float)UFEEditorGUILayout.Slider("Field of View:", globalInfo.cameraOptions.initialFieldOfView, 1, 179, globalInfo);
                        globalInfo.cameraOptions.movementSpeed = (float)UFEEditorGUILayout.Fix64Field("Camera Move Speed:", globalInfo.cameraOptions.movementSpeed, globalInfo);

                        globalInfo.cameraOptions.enableZoom = UFEEditorGUILayout.Toggle("Enable Zoom", globalInfo.cameraOptions.enableZoom, globalInfo);
                        if (globalInfo.cameraOptions.enableZoom)
                        {
                            globalInfo.cameraOptions.minZoom = (float)UFEEditorGUILayout.Fix64Field("Minimum Zoom:", globalInfo.cameraOptions.minZoom, globalInfo);
                            globalInfo.cameraOptions.maxZoom = (float)UFEEditorGUILayout.Fix64Field("Maximum Zoom:", globalInfo.cameraOptions.maxZoom, globalInfo);
                        }


                        globalInfo.cameraOptions._maxDistance = UFEEditorGUILayout.Fix64Field("Maximum Players Distance:", (float)globalInfo.cameraOptions._maxDistance, globalInfo);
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
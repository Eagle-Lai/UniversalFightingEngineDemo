using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class NetworkOptionsUI
    {
        public static void Edit(
            ref bool showNetworkOptions,
            GlobalInfo globalInfo,
            NetworkOptions networkOptions
        )
        {
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showNetworkOptions = UFEEditorGUILayout.Foldout(showNetworkOptions, "Network Options", null);

                    if (GUILayout.Button("", "PaneOptions"))
                    {
                        UFEGUILayout.PaneOptions(globalInfo, globalInfo.networkOptions,
                            delegate (NetworkOptions newElement)
                            {
                                globalInfo.networkOptions = newElement;
                            },
                            "global:network"
                        );
                    }
                }
                EditorGUILayout.EndHorizontal();

                if (showNetworkOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        UFEGUILayout.SubGroupTitle("Online Service");
                        EditorGUIUtility.labelWidth = 200;
                        networkOptions.networkService = (NetworkService)UFEEditorGUILayout.EnumPopup("Network Service:", networkOptions.networkService, globalInfo);

                        if (networkOptions.networkService == NetworkService.Photon)
                        {
                            if (UFE.IsPhotonInstalled)
                            {
                                networkOptions.photonHostingService = (PhotonHostingService)UFEEditorGUILayout.EnumPopup("Photon Service:", networkOptions.photonHostingService, globalInfo);
                            }
                            else
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                EditorGUILayout.LabelField("Photon Unity Networking Required.");
                                GUILayout.EndHorizontal();
                            }
                        }

                        EditorGUILayout.Space();

                        if (UFE.IsBluetoothAddonInstalled)
                        {
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                            {
                                EditorGUILayout.LabelField("Bluetooth installed.");
                            }
                            EditorGUILayout.EndVertical();
                        }

                        EditorGUILayout.Space();

                        UFEGUILayout.SubGroupTitle("LAN Options");
                        if (!UFE.IsMirrorInstalled)
                        {
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                            {
                                EditorGUILayout.LabelField("Mirror Networking Required.");
                            }
                            EditorGUILayout.EndVertical();
                        }
                        EditorGUI.BeginDisabledGroup(!UFE.IsMirrorInstalled);
                        networkOptions.networkManager = (GameObject)UFEEditorGUILayout.ObjectField("Network Manager:", networkOptions.networkManager, typeof(GameObject), globalInfo);
                        networkOptions.networkAddress = UFEEditorGUILayout.TextField("Network Address:", networkOptions.networkAddress, globalInfo);
                        networkOptions.networkPort = (ushort)UFEEditorGUILayout.IntField("Network Port:", networkOptions.networkPort, globalInfo);
                        EditorGUI.EndDisabledGroup();

                        EditorGUILayout.Space();

                        UFEGUILayout.SubGroupTitle("Particle Control");
                        EditorGUIUtility.labelWidth = 220;
                        networkOptions.controlParticles = UFEEditorGUILayout.Toggle("Control Spawned Particles", networkOptions.controlParticles, globalInfo);

                        EditorGUI.BeginDisabledGroup(!networkOptions.controlParticles);
                        networkOptions.particleRandomSeed = UFEEditorGUILayout.Toggle("Sync Random Seed", networkOptions.particleRandomSeed, globalInfo);
                        networkOptions.particleSimulatedSpeed = UFEEditorGUILayout.Toggle("Override Simulated Speed", networkOptions.particleSimulatedSpeed, globalInfo);
                        EditorGUI.EndDisabledGroup();

                        EditorGUILayout.Space();

                        EditorGUI.BeginDisabledGroup(networkOptions.networkService == NetworkService.Disabled || (!UFE.IsNetworkAddonInstalled && !UFE.IsBluetoothAddonInstalled));

                        UFEGUILayout.SubGroupTitle("Animation Control");
                        EditorGUIUtility.labelWidth = 200;
                        networkOptions.forceAnimationControl = UFEEditorGUILayout.Toggle("Force UFE Animation Control", networkOptions.forceAnimationControl, globalInfo);
                        networkOptions.disableRootMotion = UFEEditorGUILayout.Toggle("Disable Root Motion", networkOptions.disableRootMotion, globalInfo);
                        networkOptions.disableBlending = UFEEditorGUILayout.Toggle("Disable Blending", networkOptions.disableBlending, globalInfo);
                        networkOptions.disableRotationBlend = UFEEditorGUILayout.Toggle("Disable Rotation Blend", networkOptions.disableRotationBlend, globalInfo);

                        EditorGUILayout.Space();

                        UFEGUILayout.SubGroupTitle("Package Options");
                        EditorGUIUtility.labelWidth = 200;
                        networkOptions.networkMessageSize = (NetworkMessageSize)UFEEditorGUILayout.EnumPopup("Network Message Size", networkOptions.networkMessageSize, globalInfo);
                        networkOptions.inputMessageFrequency = (NetworkInputMessageFrequency)UFEEditorGUILayout.EnumPopup("Input Message Frequency", networkOptions.inputMessageFrequency, globalInfo);
                        networkOptions.onlySendInputChanges = UFEEditorGUILayout.Toggle("Only Send Input Changes", networkOptions.onlySendInputChanges, globalInfo);

                        EditorGUILayout.Space();

                        UFEGUILayout.SubGroupTitle("Rollback Netcode");
                        EditorGUIUtility.labelWidth = 220;
#if UFE_LITE || UFE_BASIC || UFE_STANDARD
                        networkOptions.allowRollBacks = false;
#else
                        networkOptions.allowRollBacks = UFEEditorGUILayout.Toggle("Enable Rollback", networkOptions.allowRollBacks, globalInfo);
#endif
                        EditorGUI.BeginDisabledGroup(!networkOptions.allowRollBacks);
                        {
                            //networkOptions.ufeTrackers = UFEEditorGUILayout.Toggle("Track UFE Variables: ", networkOptions.ufeTrackers, globalInfo);
                            networkOptions.maxFastForwards = Mathf.Max(0, UFEEditorGUILayout.IntField("Max Fast-Forwards Per Frame", networkOptions.maxFastForwards, globalInfo));
                            networkOptions.maxBufferSize = UFEEditorGUILayout.IntField("Input Buffer Size: ", networkOptions.maxBufferSize, globalInfo);
                            networkOptions.spawnBuffer = Mathf.Max(1, UFEEditorGUILayout.IntField("Spawn Buffer Size: ", networkOptions.spawnBuffer, globalInfo));
                            networkOptions.rollbackBalancing = (NetworkRollbackBalancing)UFEEditorGUILayout.EnumPopup("Rollback Balancing", networkOptions.rollbackBalancing, globalInfo);

                        }
                        EditorGUI.EndDisabledGroup();

                        EditorGUILayout.Space();

                        UFEGUILayout.SubGroupTitle("Frame Delay Netcode");
                        EditorGUIUtility.labelWidth = 200;
                        networkOptions.frameDelayType = (NetworkFrameDelay)UFEEditorGUILayout.EnumPopup("Frame Delay Type", networkOptions.frameDelayType, globalInfo);

                        EditorGUI.BeginDisabledGroup(networkOptions.frameDelayType == NetworkFrameDelay.Disabled);
                        {
                            if (networkOptions.frameDelayType != NetworkFrameDelay.Auto)
                            {
                                networkOptions.defaultFrameDelay = UFEEditorGUILayout.IntSlider(
                                    "Default Frame Delay: ",
                                    networkOptions.defaultFrameDelay,
                                    0,
                                    60,
                                    globalInfo
                                );
                            }

                            if (networkOptions.frameDelayType != NetworkFrameDelay.Fixed)
                            {
                                networkOptions.minFrameDelay = Mathf.Clamp(
                                    UFEEditorGUILayout.IntField("Min Frame Delay: ", networkOptions.minFrameDelay, globalInfo),
                                    0,
                                    networkOptions.maxFrameDelay
                                );

                                networkOptions.maxFrameDelay = Mathf.Clamp(
                                    UFEEditorGUILayout.IntField("Max Frame Delay: ", networkOptions.maxFrameDelay, globalInfo),
                                    networkOptions.minFrameDelay,
                                    60
                                );
                            }

                            networkOptions.applyFrameDelayOffline = UFEEditorGUILayout.Toggle("Apply Frame Delay Offline", networkOptions.applyFrameDelayOffline, globalInfo);

                        }
                        EditorGUI.EndDisabledGroup();

                        if (networkOptions.frameDelayType == NetworkFrameDelay.Disabled)
                        {
                            networkOptions.defaultFrameDelay = 0;
                        }

                        EditorGUILayout.Space();


                        UFEGUILayout.SubGroupTitle("Synchronization Test");
                        EditorGUIUtility.labelWidth = 200;

                        networkOptions.player1AI = UFEEditorGUILayout.Toggle("Set Host As AI", networkOptions.player1AI, globalInfo);
                        networkOptions.player2AI = UFEEditorGUILayout.Toggle("Set Client As AI", networkOptions.player2AI, globalInfo);
                        networkOptions.synchronizationAction = (NetworkSynchronizationAction)UFEEditorGUILayout.EnumPopup("Desync Action", networkOptions.synchronizationAction, globalInfo);
                        EditorGUI.BeginDisabledGroup(networkOptions.synchronizationAction == NetworkSynchronizationAction.Disabled);
                        {
                            networkOptions.floatDesynchronizationThreshold = (float)UFEEditorGUILayout.Slider("Float Desync Threshold", networkOptions.floatDesynchronizationThreshold, 0f, 1f, globalInfo);
                            networkOptions.synchronizationMessageFrequency = (NetworkInputMessageFrequency)UFEEditorGUILayout.EnumPopup("Sync Check Frequency", networkOptions.synchronizationMessageFrequency, globalInfo);

                            EditorGUI.BeginDisabledGroup(networkOptions.synchronizationAction == NetworkSynchronizationAction.Disconnect);
                            {
                                networkOptions.logSyncMsg = UFEEditorGUILayout.Toggle("Log Sync Messages (Console)", networkOptions.logSyncMsg, globalInfo);
                                networkOptions.postRollbackRecording = UFEEditorGUILayout.Toggle("Record Post-Rollback Frames", networkOptions.postRollbackRecording, globalInfo);

                                networkOptions.generateVariableLog = UFEEditorGUILayout.Toggle("Generate Variable Log", networkOptions.generateVariableLog, globalInfo);
                                if (networkOptions.generateVariableLog)
                                    networkOptions.textFilePath = UFEEditorGUILayout.TextField("Exported File Path: ", networkOptions.textFilePath, globalInfo);

                                networkOptions.recordingBuffer = Mathf.Max(0, UFEEditorGUILayout.IntField("Recording Buffer", networkOptions.recordingBuffer, globalInfo));
                            }
                            EditorGUI.EndDisabledGroup();
                        }
                        EditorGUI.EndDisabledGroup();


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
using FPLibrary;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public class MoveEditorWindow : UFEEditorWindow
    {
        public static MoveEditorWindow window;
        public static MoveInfo sentMoveInfo;

        private bool autoSave;
        private MoveInfo moveInfo;
        private int fpsTemp;

        private GameObject characterPrefab;
        private GameObject opCharacterPrefab;
        private GameObject projectilePrefab;
        private int totalFramesTemp;
        private int totalFramesGlobal;
        private int totalFramesOriginal;
        private int maxCastingFrame;
        private float animFrame;
        private float currentSpeed;
        private float animTime;
        private bool smoothPreview;
        private GlobalInfo globalInfo = null;
        private int minProjCastingFrame;
        private int maxProjCastingFrame;

        private float camTime;
        private float prevCamTime;
        public Vector3 initialCamPosition;
        public Quaternion initialCamRotation;
        public float initialFieldOfView;

        private bool previousMovesToggle;
        private bool nextMovesToggle;
        private bool blockableAreaToggle;
        private bool hitsToggle;
        private bool bodyPartsToggle;

        private bool presentationOptions;
        private bool bodyPartVisibilityOptions;
        private bool behaviourOptions;
        private bool gaugeOptions;
        private bool animationOptions;
        private bool opOverrideOptions;
        private bool charAssistOptions;
        private bool inputOptions;
        private bool moveLinksOptions;
        private bool particleEffectsOptions;
        private bool selfAppliedForceOptions;
        private bool opAppliedForceOptions;
        private bool slowMoOptions;
        private bool soundOptions;
        private bool stanceOptions;
        private bool teleportOptions;
        private bool textWarningOptions;
        private bool cameraOptions;
        private bool activeFramesOptions;
        private bool lockOnOptions;
        private bool switchCharOptions;
        private bool sortOrderOptions;
        private bool stateOverrideOptions;
        private bool invincibleFramesOptions;
        private bool armorOptions;
        private bool classificationOptions;
        private bool playerConditions;
        private bool projectileOptions;

        private bool characterWarning;
        private string errorMsg;

        private GameObject emulatedPlayer;
        private GameObject emulatedCamera;


        [MenuItem("Window/UFE/Move Editor", false, 3)]
        public static void Initialize()
        {
            Initialize(true);
        }

        public static void Initialize(bool newWindow)
        {
            if (newWindow)
                window = EditorWindow.CreateInstance<MoveEditorWindow>();
            else
                window = EditorWindow.GetWindow<MoveEditorWindow>(false, "Move Editor", true);

            window.Show();
            window.Populate();

            Camera sceneCam = GameObject.FindFirstObjectByType<Camera>();
            if (sceneCam != null)
            {
                window.initialFieldOfView = sceneCam.fieldOfView;
                window.initialCamPosition = sceneCam.transform.position;
                window.initialCamRotation = sceneCam.transform.rotation;
            }
        }

        void OnSelectionChange()
        {
            Populate();
            Repaint();
            Clear(false, false);
        }

        void OnDisable()
        {
            Clear(true, true, true, true, true);
        }

        void OnDestroy()
        {
            Clear(true, true, true, true, true);
        }

        void Clear(bool destroyChar, bool resetCam)
        {
            Clear(destroyChar, resetCam, true, false);
        }

        void Clear(bool destroyChar, bool resetCam, bool p1, bool p2)
        {
            Clear(destroyChar, resetCam, p1, p2, false);
        }

        void Clear(bool destroyChar, bool resetCam, bool p1, bool p2, bool projectile)
        {
            if (moveInfo == null) return;
            if (destroyChar)
            {
                if (p1 && characterPrefab != null)
                {
                    Editor.DestroyImmediate(characterPrefab);
                    characterPrefab = null;
                    Editor.DestroyImmediate(emulatedPlayer);
                    emulatedPlayer = null;
                }
                if (p2 && opCharacterPrefab != null)
                {
                    Editor.DestroyImmediate(opCharacterPrefab);
                    opCharacterPrefab = null;
                }
                if (emulatedCamera != null)
                {
                    Camera sceneCam = GameObject.FindFirstObjectByType<Camera>();
                    if (sceneCam.transform.parent == emulatedCamera.transform) sceneCam.transform.parent = sceneCam.transform.parent.parent;
                    Editor.DestroyImmediate(emulatedCamera);
                    emulatedCamera = null;
                }
                if (moveInfo.cameraMovements != null && moveInfo.cameraMovements.Length > 0)
                    foreach (CinematicCamera camMove in moveInfo.cameraMovements) camMove.previewToggle = false;

                totalFramesGlobal = 0;
            }

            if (projectile && projectilePrefab != null)
            {
                Editor.DestroyImmediate(projectilePrefab);
                projectilePrefab = null;
            }

            if (resetCam)
            {
                Camera sceneCam = GameObject.FindFirstObjectByType<Camera>();
                if (sceneCam != null)
                {
                    sceneCam.fieldOfView = initialFieldOfView;
                    sceneCam.transform.position = initialCamPosition;
                    sceneCam.transform.rotation = sceneCam.transform.rotation;
                }
            }
        }

        void Update()
        {
            if (EditorApplication.isPlayingOrWillChangePlaymode)
            {
                if (characterPrefab != null)
                {
                    Editor.DestroyImmediate(characterPrefab);
                    characterPrefab = null;
                }
                if (opCharacterPrefab != null)
                {
                    Editor.DestroyImmediate(opCharacterPrefab);
                    opCharacterPrefab = null;
                }
                if (emulatedCamera != null)
                {
                    Editor.DestroyImmediate(emulatedCamera);
                    emulatedCamera = null;
                }
                if (projectilePrefab != null)
                {
                    Editor.DestroyImmediate(projectilePrefab);
                    projectilePrefab = null;
                }
            }
        }

        public override void Populate()
        {
            base.Populate();

            if (sentMoveInfo != null)
            {
                ExcelConfig.Select(sentMoveInfo);
                moveInfo = sentMoveInfo;
                sentMoveInfo = null;

                if (lockSelection && moveInfo != null)
                    MoveEditorWindow.Initialize(true);
            }

            if (lockSelection && moveInfo != null)
                return;

            this.titleContent = new GUIContent("Move", (Texture)Resources.Load("Icons/Move"));

#if UFE_LITE
			UFE.IsAiAddonInstalled = false;
#else
            UFE.IsAiAddonInstalled = UFE.IsInstalled("RuleBasedAI");
#endif

            GameConfig.ConfigRecord[] selection = ExcelConfig.Filter(typeof(MoveInfo), SelectionMode.Assets);
            if (selection.Length > 0 && selection[0] != null)
            {
                moveInfo = (MoveInfo)selection[0];
                fpsTemp = moveInfo.fps;
                totalFramesTemp = maxProjCastingFrame = moveInfo.totalFrames;
            }

        }

        public override void OnGUI()
        {
            base.OnGUI();
            if (moveInfo == null)
            {
                GUILayout.BeginHorizontal("GroupBox");
                GUILayout.Label("Select a move file first\nor create a new move.", UFEEditorUIStyle.LabelStyle);
                GUILayout.EndHorizontal();
                EditorGUILayout.Space();
                if (GUILayout.Button("Create new move"))
                    ExcelConfig.Create<MoveInfo>();

                moveInfo = (MoveInfo)ExcelConfig.Field("Or open an existing one:", moveInfo, typeof(MoveInfo), false);
                return;
            }

            moveInfo = (MoveInfo)UFEGUILayout.EditorHeader(moveInfo, ref autoSave);

            EditorGUILayout.BeginVertical(UFEEditorUIStyle.TitleStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
#if !UFE_LITE && !UFE_BASIC
                    EditorGUILayout.LabelField("", moveInfo.moveName == "" ? "New Move" : moveInfo.moveName + " " + (moveInfo.gameplayType == GameplayType._2DFighter ? "(2D)" : "(3D)"), UFEEditorUIStyle.TitleGUIStyle, GUILayout.Height(32));
#else
					EditorGUILayout.LabelField("", moveInfo.moveName == ""? "New Move" : moveInfo.moveName, UFEEditorUIStyle.TitleGUIStyle, GUILayout.Height(32));
#endif
                    UFEGUILayout.PaneOptions("move:start");
                    lockSelection = GUILayout.Toggle(lockSelection, GUIContent.none, UFEEditorUIStyle.LockButtonStyle);
                }
                EditorGUILayout.EndHorizontal();
            }
            EditorGUILayout.EndVertical();

            if (moveInfo.animData.clip != null)
            {
                totalFramesOriginal = (int)Mathf.Abs(Mathf.Floor(moveInfo.fps * moveInfo.animData.clip.length / (float)moveInfo._animationSpeed));
                if (moveInfo.totalFrames == 0) moveInfo.totalFrames = totalFramesOriginal;
                if (moveInfo.totalFrames > totalFramesGlobal) totalFramesGlobal = moveInfo.totalFrames;
                maxCastingFrame = moveInfo.totalFrames - 1;
            }

            scrollPos = EditorGUILayout.BeginScrollView(scrollPos);
            {
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
                {
#if !UFE_LITE && !UFE_BASIC
                    EditorGUIUtility.labelWidth = 120;
                    moveInfo.gameplayType = (GameplayType)UFEEditorGUILayout.EnumPopup("Gameplay Type:", moveInfo.gameplayType, moveInfo);
                    EditorGUIUtility.labelWidth = 150;
#endif
                    EditorGUILayout.BeginHorizontal();
                    {
                        moveInfo.moveName = UFEEditorGUILayout.TextField("Move Name:", moveInfo.moveName, moveInfo, GUILayout.ExpandWidth(true));
                        if (GUILayout.Button("Use File Name", GUILayout.Width(97)))
                        {
                            if (moveInfo.moveName != moveInfo.name)
                            {
                                ExcelConfig.Record(moveInfo, "Use File Name");
                                moveInfo.moveName = moveInfo.name;
                                ExcelConfig.Dirty(moveInfo);
                            }
                        }
                    }
                    EditorGUILayout.EndHorizontal();
                    moveInfo.description = UFEEditorGUILayout.TextField("Move Description:", moveInfo.description, moveInfo);

                    EditorGUILayout.BeginHorizontal();
                    {
                        EditorGUI.BeginDisabledGroup(true);
                        EditorGUILayout.TextField("GUID:", moveInfo.id, GUILayout.ExpandWidth(true));
                        EditorGUI.EndDisabledGroup();

                        if (GUILayout.Button("Copy", GUILayout.Width(45)))
                        {
                            TextEditor te = new TextEditor();
                            te.text = moveInfo.id;
                            te.SelectAll();
                            te.Copy();
                        }
                    }
                    EditorGUILayout.EndHorizontal();

                }
                EditorGUILayout.EndVertical();


                // Behaviour Options
                MoveBehaviourOptionsUI.Edit(
                    ref behaviourOptions,
                    ref fpsTemp,
                    maxCastingFrame,
                    moveInfo
                );


                // Animation Options
                MoveAnimationOptionsUI.Edit(
                    ref animationOptions,
                    ref smoothPreview,
                    ref characterWarning,
                    ref errorMsg,
                    ref totalFramesTemp,
                    ref animFrame,
                    totalFramesOriginal,
                    maxCastingFrame,
                    cameraOptions,
                    currentSpeed,
                    position,
                    moveInfo,
                    ref characterPrefab,
                    AnimationSampler,
                    Clear
                );


                // Presentation Options
                PresentationOptionsUI.Edit(
                    ref presentationOptions,
                    ref cameraOptions,
                    ref animTime,
                    ref animFrame,
                    ref camTime,
                    ref prevCamTime,
                    ref initialFieldOfView,
                    ref initialCamPosition,
                    ref initialCamRotation,
                    ref characterWarning,
                    ref errorMsg,
                    maxCastingFrame,
                    animationOptions,
                    position,
                    ref characterPrefab,
                    ref emulatedPlayer,
                    ref emulatedCamera,
                    ref globalInfo,
                    AnimationSampler,
                    Clear,
                    ref slowMoOptions,
                    ref particleEffectsOptions,
                    ref totalFramesGlobal,
                    ref soundOptions,
                    ref textWarningOptions,
                    ref sortOrderOptions,
                    ref bodyPartVisibilityOptions,
                    moveInfo
                );


                // Hit Options
                ActiveFramesOptionsUI.Edit(
                    ref activeFramesOptions,
                    ref hitsToggle,
                    ref blockableAreaToggle,
                    maxCastingFrame,
                    totalFramesGlobal,
                    position,
                    moveInfo
                );


                // Input Options
                MoveInputOptionsUI.Edit(
                    ref inputOptions,
                    moveInfo
                );


                // Player Conditions
                PlayerConditionsOptionsUI.Edit(
                    ref playerConditions,
                    position,
                    moveInfo
                );


                // Meter Adjustments Options
                MoveMeterSettingsUI.Edit(
                    ref gaugeOptions,
                    maxCastingFrame,
                    position,
                    moveInfo
                );


                // Opponent Override Options
                OpponentOverrideOptionsUI.Edit(
                    ref opOverrideOptions,
                    ref characterWarning,
                    ref errorMsg,
                    ref smoothPreview,
                    ref totalFramesGlobal,
                    ref animFrame,
                    maxCastingFrame,
                    cameraOptions,
                    position,
                    moveInfo,
                    ref opCharacterPrefab,
                    ref characterPrefab,
                    AnimationSampler,
                    Clear
                );


#if !UFE_LITE && !UFE_BASIC
                // Character Assist Options
                CharacterAssistOptionsUI.Edit(
                    ref charAssistOptions,
                    maxCastingFrame,
                    position,
                    moveInfo
                );
#endif


                // Move Link Options
                MoveLinkOptionsUI.Edit(
                    ref moveLinksOptions,
                    ref previousMovesToggle,
                    ref nextMovesToggle,
                    maxCastingFrame,
                    position,
                    moveInfo
                );


                // Teleport Options
                TeleportOptionsUI.Edit(
                    ref teleportOptions,
                    maxCastingFrame,
                    position,
                    moveInfo
                );


                // Self Applied Force Options
                SelfAppliedForcesOptionsUI.Edit(
                    ref selfAppliedForceOptions,
                    maxCastingFrame,
                    position,
                    moveInfo
                );


                // Opponent Applied Force Options
                OpponentAppliedForcesOptionsUI.Edit(
                    ref opAppliedForceOptions,
                    maxCastingFrame,
                    position,
                    moveInfo
                );


                // Invincible Frames Options
                InvincibleFramesOptionsUI.Edit(
                    ref invincibleFramesOptions,
                    ref bodyPartsToggle,
                    maxCastingFrame,
                    position,
                    moveInfo
                );


                // Stance Changes Options
                StanceChangesOptionsUI.Edit(
                    ref stanceOptions,
                    maxCastingFrame,
                    position,
                    moveInfo
                );


                // State Override Options
                StateOverrideOptionsUI.Edit(
                    ref stateOverrideOptions,
                    maxCastingFrame,
                    position,
                    moveInfo
                );


                // Armor Options
                ArmorOptionsUI.Edit(
                    ref armorOptions,
                    ref bodyPartsToggle,
                    maxCastingFrame,
                    position,
                    moveInfo
                );


                if (moveInfo.gameplayType != GameplayType._2DFighter)
                {
                    // Lock-On Options
                    MoveLockOnOptionsUI.Edit(
                    ref lockOnOptions,
                    maxCastingFrame,
                    position,
                    moveInfo
                    );
                }


                /*
                // Switch Character Options
                SwitchCharacterOptionsUI.Edit(
                    ref switchCharOptions,
                    maxCastingFrame,
                    position,
                    moveInfo
                );
                */


                // Projectile Options
                ProjectilesOptionsUI.Edit(
                    ref projectileOptions,
                    ref characterWarning,
                    ref errorMsg,
                    ref minProjCastingFrame,
                    ref maxProjCastingFrame,
                    maxCastingFrame,
                    totalFramesGlobal,
                    position,
                    moveInfo,
                    projectilePrefab,
                    ProjectileSampler
                );


                if (UFE.IsAiAddonInstalled)
                {
                    // AI Definitions
                    AIDefinitionsOptionsUI.Edit(
                        ref classificationOptions,
                        moveInfo
                    );
                }
            }
            EditorGUILayout.EndScrollView();


            Repaint();

            if (GUI.changed)
                ExcelConfig.Changed(moveInfo,autoSave);
        }

        public void ProjectileSampler(GameObject prefab, Projectile projectile)
        {
            ProjectileMoveScript projectileMoveScript = prefab.AddComponent<ProjectileMoveScript>();

            projectileMoveScript.data = projectile;
            projectileMoveScript.hit = projectile.hitInfo;
            projectileMoveScript.hurtBoxes = projectile.hitInfo.hurtBoxes;
            projectileMoveScript.blockableArea = projectile.blockableArea;
            projectileMoveScript.UpdateRenderer();

            projectilePrefab = prefab;
        }

        public void AnimationSampler(GameObject targetChar, AnimationClip animationClip, int castingFrame, bool loadHitBoxes, bool loadHurtBoxes, bool mirror, bool invertRotation)
        {
            currentSpeed = (float)moveInfo._animationSpeed;
            animTime = (animFrame - castingFrame) / moveInfo.fps * currentSpeed;

            if (!moveInfo.fixedSpeed && animationClip == moveInfo.animData.clip)
            {
                animTime = 0;
                for (int frameCounter = 0; frameCounter < animFrame; frameCounter++)
                {
                    foreach (AnimSpeedKeyFrame speedKeyFrame in moveInfo.animSpeedKeyFrame)
                    {
                        if (frameCounter > speedKeyFrame.castingFrame)
                        {
                            currentSpeed = (float)moveInfo._animationSpeed * (float)speedKeyFrame._speed;
                        }
                    }
                    animTime += (float)1 / moveInfo.fps * currentSpeed;
                };
            }

            if (currentSpeed < 0) animTime += animationClip.length;
            if (animTime < 0) animTime = 0;

            EditorGUILayout.LabelField("Animation Time:", animTime + " (" + Mathf.Floor(animFrame / maxCastingFrame * 100) + "%)");
            EditorGUILayout.LabelField("Frame:", animFrame.ToString());

            HitBoxesScript hitBoxesScript = targetChar.GetComponent<HitBoxesScript>();
            hitBoxesScript.previewAllBoxes = true;
            if (loadHitBoxes)
            {
                if (moveInfo.animData.customHitBoxDefinition != null && moveInfo.animData.hitBoxDefinitionType == HitBoxDefinitionType.Custom)
                {
                    hitBoxesScript.hitBoxes = hitBoxesScript.GenerateHitBoxes((int)animFrame, moveInfo.animData.customHitBoxDefinition);
                }
                else
                {
                    hitBoxesScript.UpdateRenderer();

                    // BEGIN INVERT ROTATION AND MIRROR OPTIONS
                    if (invertRotation && !hitBoxesScript.previewInvertRotation)
                    {
                        hitBoxesScript.previewInvertRotation = true;

                        Vector3 rotationDirection = targetChar.transform.rotation.eulerAngles;
                        rotationDirection.y += 180;
                        targetChar.transform.rotation = Quaternion.Euler(rotationDirection);
                    }
                    else if (!invertRotation && hitBoxesScript.previewInvertRotation)
                    {
                        hitBoxesScript.previewInvertRotation = false;

                        Vector3 rotationDirection = targetChar.transform.rotation.eulerAngles;
                        rotationDirection.y -= 180;
                        targetChar.transform.rotation = Quaternion.Euler(rotationDirection);
                    }

                    if (hitBoxesScript.previewMirror != mirror)
                    {
                        hitBoxesScript.previewMirror = mirror;
                        targetChar.transform.localScale = new Vector3(-targetChar.transform.localScale.x, targetChar.transform.localScale.y, targetChar.transform.localScale.z);
                    }

                    hitBoxesScript.animationMaps = null;
                    // END INVERT ROTATION AND MIRROR OPTIONS
                }

                if (loadHurtBoxes)
                {
                    foreach (Hit hit in moveInfo.hits)
                    {
                        if (animFrame >= hit.activeFramesBegin && animFrame <= hit.activeFramesEnds)
                        {
                            if (hit.hurtBoxes.Length > 0)
                            {
                                foreach (HurtBox hurtBox in hit.hurtBoxes)
                                {
                                    if (moveInfo.animData.hitBoxDefinitionType == HitBoxDefinitionType.Custom && moveInfo.animData.customHitBoxDefinition != null)
                                    {
                                        CustomHitBox hitboxDef = moveInfo.animData.customHitBoxDefinition.customHitBoxes[hurtBox.hitBoxDefinitionIndex];
                                        int animFrameInt = (int)animFrame;

                                        hurtBox.shape = hitboxDef.shape;
                                        hurtBox._radius = hitboxDef.activeFrames[animFrameInt].radius;
                                        hurtBox._rect = new FPRect(0, 0, hitboxDef.activeFrames[animFrameInt].cubeWidth, hitboxDef.activeFrames[animFrameInt].cubeHeight);
                                        hurtBox.position = hitboxDef.activeFrames[animFrameInt].position;
                                        hurtBox._offSet = FPVector.zero;
                                    }
                                    else
                                    {
                                        hurtBox.position = hitBoxesScript.GetPosition(hurtBox.bodyPart);
                                        hurtBox.rendererBounds = hitBoxesScript.GetBounds();
                                    }
                                }

                                hitBoxesScript.hitConfirmType = hit.hitConfirmType;
                                hitBoxesScript.activeHurtBoxes = hit.hurtBoxes;
                            }
                            break;
                        }
                        else
                        {
                            hitBoxesScript.activeHurtBoxes = null;
                        }
                    }

                    if (animFrame >= moveInfo.blockableArea.activeFramesBegin && animFrame < moveInfo.blockableArea.activeFramesEnds)
                    {
                        hitBoxesScript.blockableArea = moveInfo.blockableArea;
                        if (moveInfo.animData.hitBoxDefinitionType == HitBoxDefinitionType.Custom && moveInfo.animData.customHitBoxDefinition != null)
                        {

                            CustomHitBox hitboxDef = moveInfo.animData.customHitBoxDefinition.customHitBoxes[hitBoxesScript.blockableArea.hitBoxDefinitionIndex];
                            int animFrameInt = (int)animFrame;

                            hitBoxesScript.blockableArea.shape = hitboxDef.shape;
                            hitBoxesScript.blockableArea._radius = hitboxDef.activeFrames[animFrameInt].radius;
                            hitBoxesScript.blockableArea._rect = new FPRect(0, 0, hitboxDef.activeFrames[animFrameInt].cubeWidth, hitboxDef.activeFrames[animFrameInt].cubeHeight);
                            hitBoxesScript.blockableArea.rect = hitBoxesScript.blockableArea._rect.ToRect();
                            hitBoxesScript.blockableArea.position = hitboxDef.activeFrames[animFrameInt].position;
                            hitBoxesScript.blockableArea._offSet = FPVector.zero;
                        }
                        else
                        {
                            hitBoxesScript.blockableArea.position = hitBoxesScript.GetPosition(moveInfo.blockableArea.bodyPart);
                        }
                    }
                    else
                    {
                        hitBoxesScript.blockableArea = null;
                    }

                    foreach (InvincibleBodyParts invincibleBodyPart in moveInfo.invincibleBodyParts)
                    {
                        if (animFrame >= invincibleBodyPart.activeFramesBegin && animFrame < invincibleBodyPart.activeFramesEnds)
                        {
                            if (invincibleBodyPart.completelyInvincible)
                            {
                                hitBoxesScript.HideHitBoxes(true);
                            }
                            else
                            {
                                if (invincibleBodyPart.bodyParts != null && invincibleBodyPart.bodyParts.Length > 0)
                                    hitBoxesScript.HideHitBoxes(hitBoxesScript.GetHitBoxes(invincibleBodyPart.bodyParts), true);
                            }
                            break;
                        }
                        else
                        {
                            if (invincibleBodyPart.completelyInvincible)
                            {
                                hitBoxesScript.HideHitBoxes(false);
                            }
                            else
                            {
                                if (invincibleBodyPart.bodyParts != null && invincibleBodyPart.bodyParts.Length > 0)
                                    hitBoxesScript.HideHitBoxes(hitBoxesScript.GetHitBoxes(invincibleBodyPart.bodyParts), false);
                            }
                        }
                    }
                }

                if (animFrame == 0 || animFrame == moveInfo.totalFrames) hitBoxesScript.HideHitBoxes(false);
            }

            //if ((int)animFrame != castingFrame)
            animationClip.SampleAnimation(targetChar, animTime);

            targetChar.transform.rotation = Quaternion.Euler(moveInfo.rotationPreview);
        }
    }
}

using FPLibrary;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace UFE3D
{
    public class ControlsScript : MonoBehaviour
    {
        #region trackable definitions
        public Fix64 afkTimer;
        public int airJuggleHits;
        public AirRecoveryType airRecoveryType;
        public bool applyRootMotion;
        public bool blockStunned;
        public Fix64 comboDamage;
        public Fix64 comboHitDamage;
        public int comboHits;
        public int consecutiveCrumple;
        public BasicMoveReference currentBasicMoveReference;
        public string currentHitAnimation;
        public PossibleStates currentState;
        public SubStates currentSubState;

        public MoveInfo enterMove;
        public MoveInfo exitMove;
        public bool firstHit;
        public GaugeInfo[] gaugeInfos;
        public bool hitDetected;
        public Fix64 hitAnimationSpeed;
        public bool isAirRecovering;
        public bool isAssist;
        public bool isBlocking;
        public bool isCrouching;
        public bool isDead;
        public bool isHoldingBlockButton;
        public bool isDelayStanding = false;
        public bool isQuickStanding = false;
        public bool ignoreCollisionMass;
        public MeterInfo lifeInfo;
        public bool lit;
        public ControlsScript target;
        public bool lockXMotion = false;
        public bool lockYMotion = false;
        public bool lockZMotion = false;
        public UFE3D.CharacterInfo myInfo;
        public int mirror;
        public Fix64 normalizedDistance;
        public Fix64 normalizedJumpArc;
        public bool outroPlayed;
        public bool potentialBlock;
        public Fix64 potentialParry;
        public bool roundMsgCasted;
        public int roundsWon;
        public bool shakeCamera;
        public bool shakeCharacter;
        public Fix64 shakeDensity;
        public Fix64 shakeCameraDensity;
        public bool staggered;
        public StandUpOptions standUpOverride;
        public Fix64 standardYRotation;
        public Fix64 storedMoveTime;
        public Fix64 stunTime;
        public Fix64 dizzyTime;

        public PullIn activePullIn;
        public Hit currentHit;
        public MoveInfo currentMove;
        public MoveInfo storedMove;

        public PhysicsScript Physics { get { return this.myPhysicsScript; } set { myPhysicsScript = value; } }
        [System.NonSerialized] public HarborFighter harbor;
        public MoveSetScript MoveSet { get { return this.myMoveSetScript; } set { myMoveSetScript = value; } }
        public HitBoxesScript HitBoxes { get { return this.myHitBoxesScript; } set { myHitBoxesScript = value; } }

        public Dictionary<ButtonPress, Fix64> inputHeldDown = new Dictionary<ButtonPress, Fix64>();
        public List<ProjectileMoveScript> projectiles = new List<ProjectileMoveScript>();
        public List<ControlsScript> assists = new List<ControlsScript>();

        public FPVector initialRoundPosition;
        public FPTransform worldTransform;
        public FPTransform localTransform;

        public List<string> inputName;
        public List<Fix64> axisRaw;
        public List<bool> buttonP;
        #endregion

        public Shader[] normalShaders;
        public Color[] normalColors;

        public HeadLookScript headLookScript;
        public GameObject emulatedCam;
        public CameraScript cameraScript;

        public Text debugger;
        public string aiDebugger { get; set; }
        public CharacterDebugInfo debugInfo;
        public int playerNum;
        public bool isAlt;
        public int selectedCostume = 0;

        [HideInInspector] public GameObject character;
        [HideInInspector] public UFE3D.CharacterInfo opInfo;
        [HideInInspector] public ControlsScript opControlsScript;
        [HideInInspector] public ControlsScript leader { get { return isAssist ? _owner : this; } set { _owner = value; } }


        private PhysicsScript myPhysicsScript;
        private MoveSetScript myMoveSetScript;
        private HitBoxesScript myHitBoxesScript;
        public SpriteRenderer mySpriteRenderer;
        private ControlsScript _owner;

        public void Init()
        {
            // Set Input Recording
            foreach (ButtonPress bp in System.Enum.GetValues(typeof(ButtonPress)))
            {
                inputHeldDown.Add(bp, 0);
            }

#if UFE_LITE || UFE_BASIC || UFE_STANDARD
            myInfo.useAnimationMaps = false;
#endif

            // Set Alternative Costume
            if (!isAssist)
            {
                if (isAlt)
                {
                    if (myInfo.alternativeCostumes[selectedCostume].enableColorMask)
                    {
                        Renderer[] charRenders = character.GetComponentsInChildren<Renderer>();
                        foreach (Renderer charRender in charRenders)
                        {
                            charRender.material.color = myInfo.alternativeCostumes[selectedCostume].colorMask;
                        }
                    }
                }

                Renderer[] charRenderers = character.GetComponentsInChildren<Renderer>();
                List<Shader> shaderList = new List<Shader>();
                List<Color> colorList = new List<Color>();
                foreach (Renderer char_rend in charRenderers)
                {
                    shaderList.Add(char_rend.material.shader);
                    if (char_rend.material.HasProperty("_Color")) colorList.Add(char_rend.material.color);
                }
                normalShaders = shaderList.ToArray();
                normalColors = colorList.ToArray();
            }


            // Head Movement
            if (myInfo.headLook.enabled)
            {
                character.AddComponent<HeadLookScript>();
                headLookScript = character.GetComponent<HeadLookScript>();
                headLookScript.segments = myInfo.headLook.segments;
                headLookScript.nonAffectedJoints = myInfo.headLook.nonAffectedJoints;
                headLookScript.effect = myInfo.headLook.effect;
                headLookScript.overrideAnimation = !myInfo.headLook.overrideAnimation;

                foreach (BendingSegment segment in headLookScript.segments)
                {
                    segment.firstTransform = myHitBoxesScript.GetTransform(segment.bodyPart).parent.transform;
                    segment.lastTransform = myHitBoxesScript.GetTransform(segment.bodyPart);
                }

                foreach (NonAffectedJoints nonAffectedJoint in headLookScript.nonAffectedJoints)
                    nonAffectedJoint.joint = myHitBoxesScript.GetTransform(nonAffectedJoint.bodyPart);
            }


            // Rotate or Lock-on target
            target = opControlsScript;
#if !UFE_LITE && !UFE_BASIC
            if (UFE.config.gameplayType == GameplayType._3DFighter)
            {
                ValidateRotation(true);

                if (playerNum == 2)
                {
                    standardYRotation = -standardYRotation;
                    if (UFE.config.characterRotationOptions.autoMirror)
                    {
                        ForceMirror(true);
                        myHitBoxesScript.inverted = true;
                    }
                }
            }
            else if (UFE.config.gameplayType == GameplayType._3DArena)
            {
                target = null;

                if (playerNum == 1)
                    worldTransform.rotation = FPQuaternion.Euler(UFE.config.roundOptions._p1XRotation);
                else if (playerNum == 2)
                    worldTransform.rotation = FPQuaternion.Euler(UFE.config.roundOptions._p2XRotation);
            }
            else if (playerNum == 2)
            {
                TestCharacterRotation(0, true);
            }
#else
        if (playerNum == 2)
        {
            TestCharacterRotation(0, true);
        }
#endif
            // Play Idle Animation
            myMoveSetScript.PlayBasicMove(BasicMoveReference.Idle);
        }

        public void ForceMirror(bool toggle)
        {
            //if (UFE.config.characterRotationOptions.alwaysLookAtOpponent) return;
            if (myInfo.animationType == AnimationType.Legacy)
            {
                ScaleFlip(toggle);
            }
            else if (myInfo.animationType == AnimationType.Mecanim2D)
            {
                if (myInfo.useScaleFlip)
                {
                    ScaleFlip(toggle);
                }
                else
                {
                    if (myMoveSetScript.SpriteRenderer != null) myMoveSetScript.SpriteRenderer.flipX = toggle;
                }
            }
            else
            {
                if (myInfo.useScaleFlip)
                {
                    ScaleFlip(toggle);
                }
                else
                {
                    myMoveSetScript.SetMecanimMirror(toggle);
                    if (!myInfo.useAnimationMaps) myHitBoxesScript.InvertHitBoxes(toggle);
                }
            }
        }

        private void ScaleFlip(bool toggle)
        {
            float xScale = Mathf.Abs(character.transform.localScale.x) * (toggle ? -1 : 1);
            character.transform.localScale = new Vector3(xScale, character.transform.localScale.y, character.transform.localScale.z);
        }

        public void InvertRotation(int newMirror = 0)
        {
            mirror = newMirror != 0 ? newMirror : mirror *= -1;
            standardYRotation = FPMath.Abs(standardYRotation) * -mirror;
        }

        private void TestCharacterRotation()
        {
            TestCharacterRotation(0, false);
        }

        private void TestCharacterRotation(Fix64 rotationSpeed, bool forceMirror = false)
        {

            if (!UFE.config.characterRotationOptions.alwaysFaceOpponent && !forceMirror)
            {
                if (Physics.moveDirection != 0 && mirror != -(int)Physics.moveDirection)
                {
                    potentialBlock = false;
                    InvertRotation(-(int)Physics.moveDirection);
                    if (UFE.config.characterRotationOptions.autoMirror) ForceMirror(mirror > 0);
                    myHitBoxesScript.inverted = mirror > 0;
                    UFE.FireSideSwitch(mirror, this);
                }
            }
            else
            {
                Fix64 myX = worldTransform.position.x;
                Fix64 opX = opControlsScript.worldTransform.position.x;

#if !UFE_LITE && !UFE_BASIC
                if (UFE.config.gameplayType == GameplayType._3DFighter && IsSideSwitchEnabled())
                {
                    myX = Camera.main.transform.InverseTransformDirection(worldTransform.position.ToVector() - Camera.main.transform.position).x;
                    opX = Camera.main.transform.InverseTransformDirection(opControlsScript.worldTransform.position.ToVector() - Camera.main.transform.position).x;
                }
                else if (UFE.config.gameplayType != GameplayType._2DFighter)
                {
                    return;
                }
#endif

                if ((mirror == -1 || forceMirror) && myX > opX)
                {
                    potentialBlock = false;
                    InvertRotation(1);
                    if (UFE.config.characterRotationOptions.autoMirror) ForceMirror(true);
                    if (UFE.config.characterRotationOptions.autoMirror || UFE.config.gameplayType == GameplayType._2DFighter) myHitBoxesScript.inverted = true;
                    UFE.FireSideSwitch(mirror, this);

                }
                else if ((mirror == 1 || forceMirror) && myX < opX)
                {
                    potentialBlock = false;
                    InvertRotation(-1);
                    if (UFE.config.characterRotationOptions.autoMirror) ForceMirror(false);
                    if (UFE.config.characterRotationOptions.autoMirror || UFE.config.gameplayType == GameplayType._2DFighter) myHitBoxesScript.inverted = false;
                    UFE.FireSideSwitch(mirror, this);
                }
            }

            if (rotationSpeed == 0 || !UFE.config.characterRotationOptions.smoothRotation ||
                (UFE.config.networkOptions.disableRotationBlend && (UFE.IsConnected || UFE.config.debugOptions.emulateNetwork)))
            {
                FixCharacterRotation();

            }
            else
            {
                FPQuaternion newRotation = FPQuaternion.Slerp(
                    localTransform.rotation,
                    FPQuaternion.AngleAxis(standardYRotation, FPVector.up),
                    UFE.fixedDeltaTime * rotationSpeed
                );

                if (newRotation.ToString() != new FPQuaternion(0, 0, 0, 0).ToString()) localTransform.rotation = newRotation;
            }
        }

        private void FixCharacterRotation()
        {
            if (currentState == PossibleStates.Down) return;

            FPQuaternion fixedRotation = FPQuaternion.AngleAxis(standardYRotation, FPVector.up);
            localTransform.rotation = fixedRotation;
        }

        private void ValidateRotation(bool byPass = false)
        {
            if (!myPhysicsScript.IsGrounded() || myPhysicsScript.freeze || currentMove != null) FixCharacterRotation();

            if (!byPass)
            {
                if (isDead) return;
                if (dizzyTime > 0) return;
                if (myPhysicsScript.freeze) return;
                if (currentState == PossibleStates.Down) return;
                if (currentMove != null) return;
                if (myPhysicsScript.IsJumping() && !UFE.config.characterRotationOptions.rotateWhileJumping) return;
                if (currentSubState == SubStates.Stunned && !UFE.config.characterRotationOptions.fixRotationWhenStunned) return;
                if (isBlocking && !UFE.config.characterRotationOptions.fixRotationWhenBlocking) return;
                if (UFE.config.characterRotationOptions.rotateOnMoveOnly && myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.Idle)) return;
            }

            if (UFE.config.gameplayType == GameplayType._2DFighter)
            {
                TestCharacterRotation(UFE.config.characterRotationOptions._rotationSpeed);
            }
#if !UFE_LITE && !UFE_BASIC
            else
            {
                LookAtTarget();
                if (UFE.config.gameplayType == GameplayType._3DFighter && IsSideSwitchEnabled())
                    TestCharacterRotation(UFE.config.characterRotationOptions._rotationSpeed);
            }
#endif
        }

        private bool IsSideSwitchEnabled()
        {
            if (UFE.config.characterRotationOptions.allowAirBorneSideSwitch && (Physics.IsGrounded() || opControlsScript.Physics.IsGrounded())) return true;
            return false;
        }

        public void LookAtTarget(ControlsScript newTarget, bool save = false)
        {
            target = newTarget;
            LookAtTarget();
            if (!save) target = null;
        }

        public void LookAtTarget()
        {
            if (target == null) return;
            FPVector lookPos = target.worldTransform.position;
            lookPos.y = worldTransform.position.y;
            worldTransform.LookAt(lookPos);
        }

        public void DoFixedUpdate(
            IDictionary<InputReferences, InputEvents> previousInputs,
            IDictionary<InputReferences, InputEvents> currentInputs
        )
        {
            // Update Input Lists
            inputName = new List<string>();
            axisRaw = new List<Fix64>();
            buttonP = new List<bool>();
            foreach (InputReferences inputRef in currentInputs.Keys)
            {
                inputName.Add(inputRef.inputButtonName);
                axisRaw.Add(currentInputs[inputRef].axisRaw);
                buttonP.Add(currentInputs[inputRef].button);
            }


            // Update opControlsScript Reference if Needed
            if (!opControlsScript.gameObject.activeInHierarchy)
                opControlsScript = UFE.GetControlsScript(playerNum == 1 ? 2 : 1);


            // Apply Meter Settings
            UpdateMeterInfo(lifeInfo);
            foreach (MeterInfo gauge in gaugeInfos)
                UpdateMeterInfo(gauge);


            // Check if character should be on idle/stand state
            CheckStandState();


            // Resolve move (current or buffer)
            ResolveMove();


            // Check Inputs
            if (!isAssist && (UFE.p1ControlsScript == this || UFE.p2ControlsScript == this))
                TranslateInputs(previousInputs, currentInputs);


            // If the last time pressed is over the maximum execution timming, clear recorded sequences
            if ((UFE.currentFrame / (Fix64)UFE.config.fps) - MoveSet.lastTimePress > myInfo._executionTiming)
                MoveSet.ClearLastButtonSequence();


            // Cast Input and Display Input Viewer
            string inputDebugger = InputViewer(currentInputs);


            // Apply Root Motion
            ApplyRootMotion();


            // Apply Camera and Character Impact Shakes
            ApplyImpactShakes();


            // Validate Parry
            if (!isAssist && potentialParry > 0)
            {
                potentialParry -= UFE.fixedDeltaTime;
                if (potentialParry <= 0) potentialParry = 0;
            }


            // Update head movement
            if (!myPhysicsScript.freeze && !cameraScript.cinematicFreeze && headLookScript != null && opControlsScript.HitBoxes != null)
            {
                headLookScript.target = opControlsScript.HitBoxes.GetTransformPosition(myInfo.headLook.target);
            }


            // Run UI Debugger
            RunDebugger(inputDebugger);


            // Execute Move
            if (currentMove != null)
            {
                ReadMove(currentMove);
            }
            else
            {
                target = opControlsScript;
                myHitBoxesScript.activeHurtBoxes = null;
#if !UFE_LITE && !UFE_BASIC
                if (UFE.config.gameplayType == GameplayType._3DArena) target = null;
#endif
            }


            // Validate rotation
            ValidateRotation();


            // Apply Stun
            if ((currentSubState == SubStates.Stunned || blockStunned) && stunTime > 0 && !myPhysicsScript.freeze)
            {
                ApplyStun(previousInputs, currentInputs);
            }


            // Apply Dizzy
            if (dizzyTime > 0 && !myPhysicsScript.freeze && !isDead)
            {
                ApplyDizzy();
            }


            // Apply Forces
            if (GetActive()) myPhysicsScript.ApplyForces(currentMove);


            // Assist - Play Enter Move
            if (isAssist && enterMove != null)
            {
                CastMove(enterMove, true);
                enterMove = null;
            }


            // Assist - Play Exit Move after Enter Move
            if (stunTime == 0 && currentState == PossibleStates.Stand && currentMove == null && enterMove == null && exitMove != null)
            {
                CastMove(exitMove, true);
            }


            // Set Normalized Distance
            normalizedDistance = FPMath.Clamp(FPVector.Distance(opControlsScript.worldTransform.position, worldTransform.position) / UFE.config.cameraOptions._maxDistance, 0, 1);


            // Update Unity Transforms with Fixed Point Transforms
            transform.position = worldTransform.position.ToVector();
            character.transform.localPosition = localTransform.position.ToVector();

            if (UFE.config.gameplayType == GameplayType._2DFighter)
            {
                character.transform.rotation = localTransform.rotation.ToQuaternion();
            }
            else
            {
                transform.rotation = worldTransform.rotation.ToQuaternion();
            }
        }
        private string InputViewer(IDictionary<InputReferences, InputEvents> currentInputs)
        {
            // Input Viewer
            string inputDebugger = "";
            if (!isAssist && (UFE.p1ControlsScript == this || UFE.p2ControlsScript == this))
            {
                List<InputReferences> inputList = new List<InputReferences>();
                Texture2D lastIconAdded = null;
                foreach (InputReferences inputRef in currentInputs.Keys)
                {
                    ButtonPress engineRelatedButton = GetEngineRelatedButton(inputRef, currentInputs[inputRef].axisRaw);
                    if (debugger != null && UFE.config.debugOptions.debugMode && debugInfo.inputs)
                    {
                        inputDebugger += inputRef.inputButtonName + " - " + inputHeldDown[engineRelatedButton] + " (" + currentInputs[inputRef].axisRaw + ")\n";
                    }
                    if (inputHeldDown[engineRelatedButton] == UFE.fixedDeltaTime)
                    {
                        if (lastIconAdded != inputRef.activeIcon)
                        {
                            inputList.Add(inputRef);
                            UFE.FireButton(engineRelatedButton, this);
                            lastIconAdded = inputRef.activeIcon;
                        }
                    }
                }
                UFE.CastInput(inputList.ToArray(), playerNum);
            }

            return inputDebugger;
        }

        private void ApplyRootMotion()
        {
            // Apply Root Motion
            if (applyRootMotion)
            {
                FPVector newPosition = worldTransform.position;
                Fix64 speedModifier = myMoveSetScript.animationPaused ? myMoveSetScript.GetNormalizedSpeed() : 1;
                if (UFE.config.gameplayType == GameplayType._2DFighter)
                {
                    if (!lockXMotion) newPosition.x += myHitBoxesScript.GetDeltaPosition().x * speedModifier * UFE.timeScale;
                    if (!lockYMotion) newPosition.y += myHitBoxesScript.GetDeltaPosition().y * speedModifier * UFE.timeScale;
                    if (!lockZMotion) newPosition.z += myHitBoxesScript.GetDeltaPosition().z * speedModifier * UFE.timeScale;
                }
#if !UFE_LITE && !UFE_BASIC
                else
                {
                    FPVector target = (FPQuaternion.Euler(0, transform.rotation.eulerAngles.y - 90, 0) * new FPVector(30, 0, 0)) + worldTransform.position;

                    FPVector newDelta = myHitBoxesScript.GetDeltaPosition() * speedModifier * UFE.timeScale;

                    if (myInfo.useAnimationMaps)
                    {
                        newDelta.x *= -mirror;
                        newPosition = (FPQuaternion.Euler(0, transform.rotation.eulerAngles.y - 90, 0) * newDelta) + worldTransform.position;
                    }
                    else
                    {
                        newPosition = FPVector.MoveTowards(worldTransform.position, worldTransform.position + newDelta, 1);
                    }
                }
#endif
                worldTransform.position = newPosition;
            }
            else
            {
                if (UFE.config.lockZAxis && !isAssist)
                {
                    FPVector newPosition = worldTransform.position;
                    newPosition.z = 0;
                    worldTransform.position = newPosition;
                }
                localTransform.position = new FPVector(0, 0, 0);
            }
        }

        private void ApplyImpactShakes()
        {
            // Shake character
            if (shakeDensity > 0)
            {
                shakeDensity -= UFE.fixedDeltaTime;
                if (myHitBoxesScript.isHit && myPhysicsScript.freeze)
                {
                    if (shakeCharacter) shake();
                }
            }
            else if (shakeDensity < 0)
            {
                shakeDensity = 0;
                shakeCharacter = false;
            }

            // Shake camera
            if (!isAssist)
            {
                if (shakeCameraDensity > 0)
                {
                    shakeCameraDensity -= UFE.fixedDeltaTime * 3;
                    if (shakeCamera) shakeCam();
                    if (UFE.config.groundBounceOptions.shakeCamOnBounce && myPhysicsScript.isGroundBouncing) shakeCam();
                    if (UFE.config.wallBounceOptions.shakeCamOnBounce && myPhysicsScript.isWallBouncing) shakeCam();
                }
                else if (shakeCameraDensity < 0)
                {
                    shakeCameraDensity = 0;
                    shakeCamera = false;
                }
            }
        }

        private void CheckStandState()
        {
            // Check if character is standing
            if (myPhysicsScript.IsGrounded()
                && (myInfo.customControls.disableCrouch || inputHeldDown[myInfo.customControls.crouchButton] == 0)
                && !myHitBoxesScript.isHit
                && currentMove == null
                && currentSubState != SubStates.Stunned)
            {
                currentState = PossibleStates.Stand;
            }

            // Check for standing from crouchging or possible auto blocking
            if (!myPhysicsScript.freeze
                && !isDead
                && dizzyTime == 0
                && currentSubState != SubStates.Stunned
                && myPhysicsScript.IsGrounded()
                && !myPhysicsScript.IsMoving()
                && currentMove == null
                && !myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.Intro)
                && !myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.RoundWon)
                && !myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.TimeOut)
                && !myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.GameWon)
                && !myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.Idle)
                && !myPhysicsScript.isTakingOff
                && !myPhysicsScript.isLanding
                && (UFE.MatchManager.lockMovements || currentState != PossibleStates.Crouch))
            {
                currentSubState = SubStates.Resting;
                isCrouching = false;

                if (!blockStunned)
                {
                    if (myMoveSetScript.AnimationExists(BasicMoveReference.Crouching, 2) &&
                        (myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.Crouching, 0) || myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.Crouching, 1)))
                    {
                        myMoveSetScript.PlayBasicMove(BasicMoveReference.Crouching, 2, false);
                        myMoveSetScript.OverrideWrapMode(WrapMode.ClampForever);
                    }

                    if (!isBlocking)
                    {
                        if (!myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.Crouching, 2) || myMoveSetScript.AnimationTimesPlayed(BasicMoveReference.Crouching, 2) >= 1)
                        {
                            myMoveSetScript.PlayBasicMove(BasicMoveReference.Idle);
                        }
                    }
                    else
                    {
                        myMoveSetScript.PlayBasicMove(myMoveSetScript.basicMoves.blockingHighPose, false);
                    }
                }
            }

            // Play resting clip when idle for too long
            if (myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.Idle, 0)
                && !UFE.MatchManager.lockInputs
                && !UFE.MatchManager.lockMovements
                && !myPhysicsScript.freeze)
            {
                afkTimer += UFE.fixedDeltaTime;
                if (afkTimer >= myMoveSetScript.basicMoves.idle._restingClipInterval)
                {
                    afkTimer = 0;
                    int clipNum = FPRandom.Range(2, 6);
                    if (myMoveSetScript.AnimationExists(BasicMoveReference.Idle, clipNum) && !myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.Idle, clipNum))
                    {
                        myMoveSetScript.PlayBasicMove(BasicMoveReference.Idle, clipNum, false);
                    }
                }
            }
            else
            {
                afkTimer = 0;
            }
        }

        public bool IsAxisRested(IDictionary<InputReferences, InputEvents> currentInputs)
        {
            if (currentState == PossibleStates.Down) return true;
            //if (UFE.config.lockMovements) return true;
            if (UFE.MatchManager.lockInputs) return true;
            if (myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.Idle)) return true;
            foreach (InputReferences inputRef in currentInputs.Keys)
            {
                if (inputRef.inputType == InputType.Button) continue;
                if (currentInputs[inputRef].axisRaw != 0) return false;
            }
            return true;
        }

        private void RunDebugger(string inputDebugger)
        {
            // Run Debugger
            if (!isAssist && debugger != null && UFE.config.debugOptions.debugMode)
            {
                debugger.text = "";
                if (UFE.config.debugOptions.debugMode &&
                    (!UFE.config.debugOptions.trainingModeDebugger || UFE.gameMode == GameMode.TrainingMode))
                {
                    debugger.text += "FPS: " + (1.0f / UFE.fixedDeltaTime) + "\n";
                    debugger.text += "-----Character Info-----\n";
                    if (debugInfo.lifePoints) debugger.text += "Life Points: " + lifeInfo.currentValue + "\n";
                    if (debugInfo.gaugePoints) debugger.text += "Gauge Points: " + GetGaugeValue(0) + "\n";
                    if (debugInfo.position) debugger.text += "Position: " + worldTransform.position + "\n";
                    if (debugInfo.currentState) debugger.text += "Basic Move: " + currentBasicMoveReference + "\n";
                    if (debugInfo.currentState) debugger.text += "State: " + currentState + "\n";
                    if (debugInfo.currentSubState) debugger.text += "Sub State: " + currentSubState + "\n";
                    if (debugInfo.currentState) debugger.text += "Potential Block: " + potentialBlock + "\n";
                    if (debugInfo.currentState) debugger.text += "Taking Off: " + myPhysicsScript.isTakingOff + "\n";
                    if (debugInfo.currentState) debugger.text += "Is Blocking: " + isBlocking + "\n";
                    if (debugInfo.currentState) debugger.text += "Is Crouching: " + isCrouching + "\n";
                    if (debugInfo.currentState) debugger.text += "Is Staggered: " + staggered + "\n";
                    if (debugInfo.stunTime && stunTime > 0)
                    {
                        debugger.text += "Stun (Frames): " + (long)(stunTime * UFE.fps) + "\n";
                        debugger.text += "Stun (Seconds): " + stunTime + "\n";
                    }
                    if (debugInfo.stunTime && dizzyTime > 0)
                    {
                        debugger.text += "Dizzy (Seconds): " + dizzyTime + "\n";
                    }
                    if (opControlsScript != null && opControlsScript.comboHits > 0)
                    {
                        debugger.text += "Current Combo\n";
                        if (debugInfo.comboHits) debugger.text += "- Total Hits: " + opControlsScript.comboHits + "\n";
                        if (debugInfo.comboDamage)
                        {
                            debugger.text += "- Total Damage: " + opControlsScript.comboDamage + "\n";
                            debugger.text += "- Hit Damage: " + opControlsScript.comboHitDamage + "\n";
                        }
                    }

                    // Other uses
                    if (potentialParry > 0) debugger.text += "Parry Window: " + potentialParry + "\n";
                    //debugger.text += "Air Jumps: "+ myPhysicsScript.currentAirJumps + "\n";
                    //debugger.text += "Horizontal Force: "+ myPhysicsScript.horizontalForce + "\n";
                    //debugger.text += "Vertical Force: "+ myPhysicsScript.verticalForce + "\n";

                    if (debugInfo.currentMove && currentMove != null)
                    {
                        debugger.text += "-----Move Info-----\n";
                        debugger.text += "Move: " + currentMove.moveName + "\n";
                        debugger.text += "Frames: " + currentMove.currentFrame.ToString() + "/" + (currentMove.totalFrames - 1) + "\n";
                        debugger.text += "Animation Speed: " + myMoveSetScript.GetAnimationSpeed() + "\n";
                    }
                }
                if (inputDebugger != "") debugger.text += inputDebugger;
                if (aiDebugger != null && debugInfo.aiWeightList) debugger.text += aiDebugger;
            }
        }

        private bool testMoveExecution(ButtonPress buttonPress)
        {
            return testMoveExecution(new ButtonPress[] { buttonPress });
        }

        private bool testMoveExecution(ButtonPress[] buttonPresses)
        {
            MoveInfo tempMove = myMoveSetScript.GetMove(buttonPresses, 0, currentMove, false);
            if (tempMove != null)
            {
                storedMove = tempMove;
                storedMoveTime = UFE.config.executionBufferTime / (Fix64)UFE.config.fps;
                return true;
            }
            return false;
        }

        private void ResolveMove()
        {
            if (myPhysicsScript.freeze) return;
            if (storedMoveTime > 0) storedMoveTime -= UFE.fixedDeltaTime;
            if (storedMoveTime <= 0 && storedMove != null)
            {
                storedMoveTime = 0;
                if (UFE.config.executionBufferType != ExecutionBufferType.NoBuffer) storedMove = null;
            }

            if (currentMove != null && !opControlsScript.isDead)
                myMoveSetScript.GetNextMove(currentMove, ref storedMove);

            if (storedMove != null && (currentMove == null || myMoveSetScript.SearchMove(storedMove.id, currentMove.frameLinks)))
            {
                bool confirmQueue = false;
                bool ignoreConditions = false;
                if (currentMove != null && UFE.config.executionBufferType == ExecutionBufferType.OnlyMoveLinks)
                {
                    foreach (FrameLink frameLink in currentMove.frameLinks)
                    {
                        if (frameLink.cancelable)
                        {
                            confirmQueue = true;
                        }

                        if (frameLink.ignorePlayerConditions)
                        {
                            ignoreConditions = true;
                        }

                        if (confirmQueue)
                        {
                            if (frameLink.useCharacterMoves)
                            {
                                foreach (CharacterSpecificMoves csMoves in frameLink.characterSpecificMoves)
                                {
                                    if (csMoves.characterName == myInfo.characterName && storedMove.id == csMoves.move.id)
                                    {
                                        storedMove.overrideStartupFrame = frameLink.nextMoveStartupFrame - 1;
                                    }
                                }
                            }
                            else
                            {
                                foreach (MoveInfo move in frameLink.linkableMoves)
                                {
                                    if (move == null) Debug.LogError("Null reference found under move " + currentMove.moveName + "'s chain moves.");

                                    if (storedMove.id == move.id)
                                    {
                                        storedMove.overrideStartupFrame = frameLink.nextMoveStartupFrame - 1;
                                    }
                                }
                            }
                        }
                    }
                }
                else if (UFE.config.executionBufferType == ExecutionBufferType.AnyMove
                        || (currentMove == null
                            && storedMoveTime >= ((UFE.config.executionBufferTime - 2) / (Fix64)UFE.config.fps)))
                {
                    confirmQueue = true;
                }

                if (confirmQueue && (ignoreConditions || myMoveSetScript.ValidateMoveStances(storedMove.selfConditions, this)))
                {
                    KillCurrentMove();
                    this.SetMove(storedMove);

                    storedMove = null;
                    storedMoveTime = 0;
                }
            }
        }

        private ButtonPress GetEngineRelatedButton(InputReferences inputRef, Fix64 axisRaw)
        {
            if (inputRef.inputType == InputType.HorizontalAxis)
            {
                if ((axisRaw > 0 && mirror == 1) || (axisRaw < 0 && mirror == -1))
                {
                    return ButtonPress.Back;
                }
                else
                {
                    return ButtonPress.Forward;
                }
            }
            else if (inputRef.inputType == InputType.VerticalAxis)
            {
                if (axisRaw > 0)
                {
                    return ButtonPress.Up;
                }
                else
                {
                    return ButtonPress.Down;
                }
            }
            else
            {
                return inputRef.engineRelatedButton;
            }
        }


        private void TranslateInputs(
            IDictionary<InputReferences, InputEvents> previousInputs,
            IDictionary<InputReferences, InputEvents> currentInputs
        )
        {
            if (UFE.MatchManager.lockInputs && !UFE.config.roundOptions.allowMovementStart) return;
            if (UFE.MatchManager.lockMovements) return;
            if (harbor && !UFE.MatchManager.lockInputs)
            {
                var requested=harbor.Read(previousInputs,currentInputs);
                if (requested!=null)
                {
                    var parsed=harbor.ParseInput(requested);
                    if(parsed!=null)
                    {
                        storedMove=parsed;
                        storedMoveTime=(Fix64)UFE.config.executionBufferTime/UFE.config.fps;
                    }
                }
            }

            FPVector lookDirection = FPVector.zero;
            int remainingInputs = currentInputs.Count;
            foreach (InputReferences inputRef in currentInputs.Keys)
            {
                InputEvents ev = currentInputs[inputRef];
                ButtonPress engineRelatedButton = GetEngineRelatedButton(inputRef, ev.axisRaw);
                ButtonPress prevEngineRelatedButton = ButtonPress.Back;
                Fix64 prevAxisRaw = 0;
                if (previousInputs.ContainsKey(inputRef))
                {
                    prevAxisRaw = previousInputs[inputRef].axisRaw;
                    prevEngineRelatedButton = GetEngineRelatedButton(inputRef, prevAxisRaw);
                }

                // On Axis Release
                bool axisRelease = false;
                if (inputRef.inputType != InputType.Button
                    && ev.axisRaw == 0
                    && prevAxisRaw != 0
                    && inputHeldDown[prevEngineRelatedButton] != 0)
                {
                    axisRelease = true;

                    if (inputRef.inputType == InputType.HorizontalAxis && UFE.config.blockOptions.blockType == BlockType.HoldBack)
                        potentialBlock = false;

                    // Move Execution
                    MoveInfo tempMove = myMoveSetScript.GetMove(new ButtonPress[] { prevEngineRelatedButton }, inputHeldDown[prevEngineRelatedButton], currentMove, true);

                    // Pressure Sensitive Jump
                    if (!myInfo.customControls.disableJump && tempMove == null && Physics.currentPhysicsData.pressureSensitiveJump && prevEngineRelatedButton == myInfo.customControls.jumpButton)
                        ExecuteJump(prevEngineRelatedButton, true);

                    inputHeldDown[prevEngineRelatedButton] = 0;
                    if (tempMove != null)
                    {
                        storedMove = tempMove;
                        storedMoveTime = (Fix64)UFE.config.executionBufferTime / UFE.config.fps;
                        return;
                    }

                    // Cast Axis to input viewer if diagonal was released
                    foreach (InputReferences inputRef2 in currentInputs.Keys)
                    {
                        InputEvents ev2 = currentInputs[inputRef2];
                        ButtonPress engineRelatedButton2 = GetEngineRelatedButton(inputRef2, ev2.axisRaw);
                        if (ev2.axisRaw != 0 && inputHeldDown[engineRelatedButton2] > UFE.fixedDeltaTime && inputRef2.inputType != InputType.Button && inputRef.inputType != inputRef2.inputType)
                        {
                            inputRef2.activeIcon = ev2.axisRaw > 0 ? inputRef2.inputViewerIcon1 : inputRef2.inputViewerIcon2;
                            UFE.CastInput(new InputReferences[] { inputRef2 }, playerNum);
                            break;
                        }
                    }
                }

                // Set Active Icon for axis
                if (ev.axisRaw != 0 && inputRef.inputType != InputType.Button)
                {
                    inputRef.activeIcon = ev.axisRaw > 0 ? inputRef.inputViewerIcon1 : inputRef.inputViewerIcon2;

                    if (!axisRelease)
                    {
                        foreach (InputReferences inputRef2 in currentInputs.Keys)
                        {
                            InputEvents ev2 = currentInputs[inputRef2];
                            if (ev2.axisRaw != 0 && inputRef2.inputType != InputType.Button && inputRef.inputType != inputRef2.inputType)
                            {
                                if (inputRef.inputType == InputType.VerticalAxis)
                                {
                                    // Vertical POV - Pulls the references from the Horizontal definitions.
                                    inputRef.activeIcon = ev.axisRaw > 0 ? (ev2.axisRaw > 0 ? inputRef2.inputViewerIcon3 : inputRef2.inputViewerIcon4) : (ev2.axisRaw > 0 ? inputRef2.inputViewerIcon5 : inputRef2.inputViewerIcon6);
                                }
                                else
                                {
                                    // Horizontal POV
                                    inputRef.activeIcon = ev.axisRaw > 0 ? (ev2.axisRaw > 0 ? inputRef.inputViewerIcon3 : inputRef.inputViewerIcon5) : (ev2.axisRaw > 0 ? inputRef.inputViewerIcon4 : inputRef.inputViewerIcon6);
                                }
                                break;
                            }
                        }
                    }
                }
                else if (inputHeldDown[engineRelatedButton] == 0)
                {
                    inputRef.activeIcon = inputRef.inputViewerIcon1;
                }

                // On Axis Press
                if (inputRef.inputType != InputType.Button && ev.axisRaw != 0)
                {
                    if (inputRef.inputType == InputType.HorizontalAxis)
                    {
                        // Horizontal Movements
                        lookDirection.x = ev.axisRaw;

                        if (ev.axisRaw > 0) // Right
                        {
                            if (mirror == 1)
                            {
                                inputHeldDown[ButtonPress.Forward] = 0;
                                engineRelatedButton = ButtonPress.Back;
                            }
                            else
                            {
                                inputHeldDown[ButtonPress.Back] = 0;
                                engineRelatedButton = ButtonPress.Forward;
                            }

                            inputHeldDown[engineRelatedButton] += UFE.fixedDeltaTime;
                            if (inputHeldDown[engineRelatedButton] == UFE.fixedDeltaTime && testMoveExecution(engineRelatedButton)) return;

#if !UFE_LITE && !UFE_BASIC
                            if (UFE.config.gameplayType != GameplayType._3DArena && CanWalk() && inputHeldDown[engineRelatedButton] > Physics.currentPhysicsData._horizontalMovementDelay)
                                myPhysicsScript.MoveX(-mirror, ev.axisRaw);
#else
                        if (CanWalk()) myPhysicsScript.MoveX(-mirror, ev.axisRaw);
#endif
                        }
                        else if (ev.axisRaw < 0) // Left
                        {
                            if (mirror == 1)
                            {
                                inputHeldDown[ButtonPress.Back] = 0;
                                engineRelatedButton = ButtonPress.Forward;
                            }
                            else
                            {
                                inputHeldDown[ButtonPress.Forward] = 0;
                                engineRelatedButton = ButtonPress.Back;
                            }

                            inputHeldDown[engineRelatedButton] += UFE.fixedDeltaTime;
                            if (inputHeldDown[engineRelatedButton] == UFE.fixedDeltaTime && testMoveExecution(engineRelatedButton)) return;

#if !UFE_LITE && !UFE_BASIC
                            if (UFE.config.gameplayType != GameplayType._3DArena && CanWalk() && inputHeldDown[engineRelatedButton] > Physics.currentPhysicsData._horizontalMovementDelay)
                                myPhysicsScript.MoveX(mirror, ev.axisRaw);
#else
                        if (CanWalk()) myPhysicsScript.MoveX(mirror, ev.axisRaw);
#endif
                        }

                        // Check for potential blocking
                        if (!myPhysicsScript.isTakingOff
                            && myMoveSetScript.basicMoves.blockEnabled
                            && engineRelatedButton == ButtonPress.Back
                            && UFE.config.blockOptions.blockType == BlockType.HoldBack)
                        {
                            potentialBlock = true;
                        }

                        // Check for potential parry
                        if (((engineRelatedButton == ButtonPress.Back && UFE.config.blockOptions.parryType == ParryType.TapBack) ||
                             (engineRelatedButton == ButtonPress.Forward && UFE.config.blockOptions.parryType == ParryType.TapForward))
                            && (potentialParry == 0 || UFE.config.blockOptions.easyParry)
                            && inputHeldDown[engineRelatedButton] == UFE.fixedDeltaTime
                            && currentMove == null
                            && !isBlocking
                            && !myPhysicsScript.isTakingOff
                            && currentSubState != SubStates.Stunned
                            && dizzyTime == 0
                            && !blockStunned
                            && myMoveSetScript.basicMoves.parryEnabled)
                        {
                            potentialParry = UFE.config.blockOptions._parryTiming;
                        }
                    }
                    else
                    {
                        // Vertical Movements
                        lookDirection.z = ev.axisRaw;

                        if (ev.axisRaw > 0) // Up
                        {
                            engineRelatedButton = ButtonPress.Up;
                            inputHeldDown[ButtonPress.Down] = 0;
                            inputHeldDown[engineRelatedButton] += UFE.fixedDeltaTime;

                            if (inputHeldDown[engineRelatedButton] == UFE.fixedDeltaTime && testMoveExecution(engineRelatedButton)) return;

#if !UFE_LITE && !UFE_BASIC
                            if (UFE.config.gameplayType == GameplayType._3DFighter && myInfo.customControls.zAxisMovement && CanWalk())
                                if (engineRelatedButton != myInfo.customControls.jumpButton || !myPhysicsScript.IsMoving())
                                    myPhysicsScript.MoveZ(mirror, ev.axisRaw);
#endif
                        }
                        else if (ev.axisRaw < 0) // Down
                        {
                            inputRef.engineRelatedButton = ButtonPress.Down;
                            inputHeldDown[ButtonPress.Up] = 0;
                            inputHeldDown[engineRelatedButton] += UFE.fixedDeltaTime;

                            if (inputHeldDown[engineRelatedButton] == UFE.fixedDeltaTime && testMoveExecution(engineRelatedButton)) return;

#if !UFE_LITE && !UFE_BASIC
                            if (UFE.config.gameplayType == GameplayType._3DFighter && myInfo.customControls.zAxisMovement && CanWalk())
                                if (engineRelatedButton != myInfo.customControls.jumpButton || !myPhysicsScript.IsMoving())
                                    myPhysicsScript.MoveZ(mirror, ev.axisRaw);
#endif
                        }
                    }

                    // Diagonal Input Injection
                    foreach (InputReferences inputRef2 in currentInputs.Keys)
                    {
                        InputEvents ev2 = currentInputs[inputRef2];
                        InputEvents p2;
                        if (!previousInputs.TryGetValue(inputRef2, out p2))
                        {
                            p2 = InputEvents.Default;
                        }
                        bool button2Down = ev2.button && !p2.button;

                        if (inputRef2 != inputRef && button2Down)
                        {
                            // Check if there is another axis being held
                            if (inputRef2.inputType != InputType.Button)
                            {
                                ButtonPress newInputRefValue = engineRelatedButton;
                                if (inputRef2.inputType == InputType.HorizontalAxis)
                                {
                                    ButtonPress b2Press = ButtonPress.Back;
                                    if ((ev2.axisRaw > 0 && mirror == -1) || (ev2.axisRaw < 0 && mirror == 1))
                                    {
                                        b2Press = ButtonPress.Forward;
                                    }
                                    else if ((ev2.axisRaw < 0 && mirror == -1) || (ev2.axisRaw > 0 && mirror == 1))
                                    {
                                        b2Press = ButtonPress.Back;
                                    }

                                    if (engineRelatedButton == ButtonPress.Down && b2Press == ButtonPress.Back)
                                    {
                                        newInputRefValue = ButtonPress.DownBack;
                                    }
                                    else if (engineRelatedButton == ButtonPress.Up && b2Press == ButtonPress.Back)
                                    {
                                        newInputRefValue = ButtonPress.UpBack;
                                    }
                                    else if (engineRelatedButton == ButtonPress.Down && b2Press == ButtonPress.Forward)
                                    {
                                        newInputRefValue = ButtonPress.DownForward;
                                    }
                                    else if (engineRelatedButton == ButtonPress.Up && b2Press == ButtonPress.Forward)
                                    {
                                        newInputRefValue = ButtonPress.UpForward;
                                    }
                                }
                                else if (inputRef2.inputType == InputType.VerticalAxis)
                                {
                                    ButtonPress b2Press = ev2.axisRaw > 0 ? ButtonPress.Up : ButtonPress.Down;

                                    if (engineRelatedButton == ButtonPress.Back && b2Press == ButtonPress.Down)
                                    {
                                        newInputRefValue = ButtonPress.DownBack;
                                    }
                                    else if (engineRelatedButton == ButtonPress.Forward && b2Press == ButtonPress.Down)
                                    {
                                        newInputRefValue = ButtonPress.DownForward;
                                    }
                                    else if (engineRelatedButton == ButtonPress.Back && b2Press == ButtonPress.Up)
                                    {
                                        newInputRefValue = ButtonPress.UpBack;
                                    }
                                    else if (engineRelatedButton == ButtonPress.Forward && b2Press == ButtonPress.Up)
                                    {
                                        newInputRefValue = ButtonPress.UpForward;
                                    }
                                }

                                // If the value has changed, send the new axis input
                                if (newInputRefValue != engineRelatedButton)
                                {
                                    MoveInfo tempMove = myMoveSetScript.GetMove(
                                        new ButtonPress[] { newInputRefValue }, 0, currentMove, false, false);

                                    if (tempMove != null)
                                    {
                                        storedMove = tempMove;
                                        storedMoveTime = (Fix64)UFE.config.executionBufferTime / UFE.config.fps;
                                        return;
                                    }
                                }
                            }
                        }
                    }

                    // Test regular jump if axis is the same as jump button
                    if (!myInfo.customControls.disableJump && engineRelatedButton == myInfo.customControls.jumpButton)
                    {
                        ExecuteJump(engineRelatedButton, false);
                    }
                    // Test crouch if axis is the same as crouch button
                    else if (!myInfo.customControls.disableCrouch && engineRelatedButton == myInfo.customControls.crouchButton)
                    {
                        ExecuteCrouch();
                    }
                }

                // Button Press
                if (inputRef.inputType == InputType.Button && !UFE.MatchManager.lockInputs)
                {
                    if (!previousInputs.TryGetValue(inputRef, out InputEvents p))
                    {
                        p = InputEvents.Default;
                    }
                    bool buttonDown = ev.button && !p.button;
                    bool buttonUp = !ev.button && p.button;

                    if (ev.button)
                    {
                        if (UFE.config.blockOptions.blockType != BlockType.HoldBack
                            && UFE.config.blockOptions.blockType != BlockType.AutoBlock
                            && myMoveSetScript.CompareBlockButtons(engineRelatedButton)
                            && (currentSubState != SubStates.Stunned || staggered)
                            && dizzyTime == 0
                            && !myPhysicsScript.isTakingOff
                            && !blockStunned
                            && myMoveSetScript.basicMoves.blockEnabled)
                        {
                            if (!staggered)
                            {
                                CheckBlocking(true);
                            }
                            potentialBlock = true;
                            isHoldingBlockButton = true;
                        }

                        if (myMoveSetScript.CompareParryButtons(engineRelatedButton)
                            && inputHeldDown[engineRelatedButton] == 0
                            && potentialParry == 0
                            && currentMove == null
                            && !isBlocking
                            && currentSubState != SubStates.Stunned
                            && dizzyTime == 0
                            && !myPhysicsScript.isTakingOff
                            && !blockStunned
                            && myMoveSetScript.basicMoves.parryEnabled)
                        {
                            potentialParry = UFE.config.blockOptions._parryTiming;
                        }

                        inputHeldDown[engineRelatedButton] += UFE.fixedDeltaTime;

                        // Plinking
                        if (buttonDown && inputHeldDown[engineRelatedButton] <= ((Fix64)UFE.config.plinkingDelay / UFE.config.fps))
                        {
                            foreach (InputReferences inputRef2 in currentInputs.Keys)
                            {
                                InputEvents ev2 = currentInputs[inputRef2];
                                ButtonPress engineRelatedButton2 = GetEngineRelatedButton(inputRef2, ev2.axisRaw);
                                InputEvents p2;
                                if (!previousInputs.TryGetValue(inputRef2, out p2))
                                {
                                    p2 = InputEvents.Default;
                                }
                                bool button2Down = ev2.button && !p2.button;

                                if (inputRef2 != inputRef && (inputRef2.inputType == InputType.Button && button2Down || inputHeldDown[engineRelatedButton2] > 0))
                                {
                                    inputHeldDown[engineRelatedButton2] += UFE.fixedDeltaTime;
                                    MoveInfo tempMove = myMoveSetScript.GetMove(
                                        new ButtonPress[] { engineRelatedButton, engineRelatedButton2 }, 0, currentMove, false, inputRef.inputType == InputType.Button && inputRef2.inputType == InputType.Button);

                                    if (tempMove != null)
                                    {
                                        if (myMoveSetScript.CanPlink(currentMove, tempMove))
                                            KillCurrentMove();

                                        storedMove = tempMove;
                                        storedMoveTime = (Fix64)UFE.config.executionBufferTime / UFE.config.fps;
                                    }
                                }
                            }
                        }
                    }


                    if (buttonDown)
                    {
                        MoveInfo tempMove = myMoveSetScript.GetMove(new ButtonPress[] { engineRelatedButton }, 0, currentMove, false);
                        if (tempMove != null)
                        {
                            // If plinking occured and input sequence is higher then the plinked move, override it
                            if (storedMove == null || tempMove.defaultInputs.buttonSequence.Length > storedMove.defaultInputs.buttonSequence.Length)
                            {
                                storedMove = tempMove;
                                storedMoveTime = UFE.config.executionBufferTime / (Fix64)UFE.config.fps;
                            }
                            return;
                        }

                        // Test regular jump if input type is button
                        if (!myInfo.customControls.disableJump && engineRelatedButton == myInfo.customControls.jumpButton)
                        {
                            ExecuteJump(engineRelatedButton, false);
                        }
                        // Test crouch if input type is button
                        else if (!myInfo.customControls.disableCrouch && engineRelatedButton == myInfo.customControls.crouchButton)
                        {
                            ExecuteCrouch();
                        }
                    }

                    if (buttonUp)
                    {
                        MoveInfo tempMove = myMoveSetScript.GetMove(new ButtonPress[] { engineRelatedButton }, inputHeldDown[engineRelatedButton], currentMove, true);

                        // Test pressure sensitive jump if input type is button
                        if (!myInfo.customControls.disableJump && tempMove == null && Physics.currentPhysicsData.pressureSensitiveJump && engineRelatedButton == myInfo.customControls.jumpButton)
                            ExecuteJump(engineRelatedButton, true);

                        inputHeldDown[engineRelatedButton] = 0;

                        if (tempMove != null)
                        {
                            storedMove = tempMove;
                            storedMoveTime = (Fix64)UFE.config.executionBufferTime / UFE.config.fps;
                            return;
                        }

                        if (UFE.config.blockOptions.blockType != BlockType.HoldBack
                            && UFE.config.blockOptions.blockType != BlockType.AutoBlock
                            && myMoveSetScript.CompareBlockButtons(engineRelatedButton)
                            && !myPhysicsScript.isTakingOff)
                        {
                            isHoldingBlockButton = false;
                            potentialBlock = false;
                            CheckBlocking(false);
                        }
                    }
                }
#if !UFE_LITE && !UFE_BASIC
                // Commit the composed XZ vector once after both mobile axes and block were read.
                if (MobileHome.Active && --remainingInputs > 0) continue;
                if (UFE.config.gameplayType == GameplayType._3DArena && CanWalk() && lookDirection != FPVector.zero)
                {
                    FPQuaternion newRotation = FPQuaternion.LookRotation(lookDirection);
                    if (UFE.config.characterRotationOptions.smoothRotation && UFE.config.characterRotationOptions._rotationSpeed > 0)
                    {
                        FPQuaternion prevRotation = worldTransform.rotation;
                        worldTransform.rotation = FPQuaternion.Slerp(worldTransform.rotation, newRotation, UFE.config.characterRotationOptions._rotationSpeed / 100);

                        if (worldTransform.rotation.ToString() == new FPQuaternion(0, 0, 0, 0).ToString())
                            worldTransform.rotation = prevRotation;
                    }
                    else
                    {
                        worldTransform.rotation = newRotation;
                    }

                    transform.rotation = worldTransform.rotation.ToQuaternion();
                    myPhysicsScript.Move(MobileHome.Active && playerNum == 1 ? (Fix64)1 : FPMath.Abs(lookDirection.magnitude));
                }
#endif
            }

            // Test if block is possible if auto block is enabled
            if (UFE.config.blockOptions.blockType == BlockType.AutoBlock && myMoveSetScript.basicMoves.blockEnabled)
                potentialBlock = true;
        }

        public bool CanWalk()
        {
            if (currentState == PossibleStates.Stand
                && !isBlocking
                && !myPhysicsScript.isTakingOff
                && !myPhysicsScript.isLanding
                && currentSubState != SubStates.Stunned
                && dizzyTime == 0
                && !blockStunned
                && currentMove == null
                && myMoveSetScript.basicMoves.moveEnabled)
                return true;
            return false;
        }

        public bool AreInputsDown(ButtonPress[] buttonPresses)
        {
            if (buttonPresses.Length == 0) return false;

            foreach (ButtonPress buttonPress in buttonPresses)
            {
                if (inputHeldDown[buttonPress] == 0) return false;
            }
            return true;
        }

        public void ExecuteCrouch()
        {
            if (!myPhysicsScript.freeze
                && myPhysicsScript.IsGrounded()
                && currentMove == null
                && currentSubState != SubStates.Stunned
                && dizzyTime == 0
                && !myPhysicsScript.isTakingOff
                && myMoveSetScript.basicMoves.crouchEnabled)
            {
                if (currentState != PossibleStates.Crouch)
                    isCrouching = false;

                currentState = PossibleStates.Crouch;

                if (blockStunned) return;

                if (!isBlocking)
                {
                    if (!isCrouching)
                    {
                        if (myMoveSetScript.AnimationExists(BasicMoveReference.Crouching, 1))
                        {
                            myMoveSetScript.PlayBasicMove(BasicMoveReference.Crouching, 1, true);
                            myMoveSetScript.OverrideWrapMode(WrapMode.ClampForever);
                        }
                    }

                    if (myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.BlockingCrouchingPose) ||
                        myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.BlockingCrouchingHit) ||
                        myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.ParryCrouching) ||
                        myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.HitCrouching) ||
                        (myMoveSetScript.AnimationExists(BasicMoveReference.Crouching, 1) && myMoveSetScript.AnimationTimesPlayed(BasicMoveReference.Crouching, 1) >= 1) ||
                        (!myMoveSetScript.AnimationExists(BasicMoveReference.Crouching, 1) && isCrouching))
                    {
                        myMoveSetScript.PlayBasicMove(BasicMoveReference.Crouching, false);
                    }
                }
                else
                {
                    myMoveSetScript.PlayBasicMove(BasicMoveReference.BlockingCrouchingPose, false);
                }

                isCrouching = true;
            }
        }

        public void ExecuteJump(ButtonPress engineRelatedButton, bool pressureSensitive)
        {
            if (pressureSensitive)
            {
                // Pressure Sensitive Jump
                if (myPhysicsScript.IsGrounded()
                    && myPhysicsScript.isTakingOff
                    && !myPhysicsScript.IsJumping())
                {
                    UFE.FindAndRemoveDelaySynchronizedAction(myPhysicsScript.Jump);

                    Fix64 minJumpDelaySeconds = Physics.currentPhysicsData.minJumpDelay / (Fix64)UFE.config.fps;
                    if (inputHeldDown[engineRelatedButton] < minJumpDelaySeconds)
                    {
                        Fix64 deltaDelaySeconds = minJumpDelaySeconds - inputHeldDown[engineRelatedButton];
                        UFE.DelaySynchronizedAction(myPhysicsScript.MinJump, deltaDelaySeconds);
                    }
                    else
                    {
                        Fix64 jumpDelaySeconds = (Fix64)Physics.currentPhysicsData.jumpDelay / UFE.config.fps;
                        Fix64 pressurePercentage = FPMath.Min(inputHeldDown[engineRelatedButton] / jumpDelaySeconds, 1);
                        Fix64 newJumpForce = Physics.currentPhysicsData._jumpForce * pressurePercentage;
                        if (newJumpForce < Physics.currentPhysicsData._minJumpForce) newJumpForce = Physics.currentPhysicsData._minJumpForce;
                        myPhysicsScript.Jump(newJumpForce);
                    }
                }
            }
            else
            {
                if (!myPhysicsScript.isTakingOff && !myPhysicsScript.isLanding)
                {
                    // Double/Multi Jumps
                    if (inputHeldDown[engineRelatedButton] == UFE.fixedDeltaTime && !myPhysicsScript.IsGrounded() && Physics.currentPhysicsData.canJump && Physics.currentPhysicsData.multiJumps > 1)
                        myPhysicsScript.Jump();

                    // Standard Jump
                    if (!myPhysicsScript.freeze
                        && !myPhysicsScript.IsJumping()
                        && storedMove == null
                        && currentMove == null
                        && currentState == PossibleStates.Stand
                        && currentSubState != SubStates.Stunned
                        && dizzyTime == 0
                        && !isBlocking
                        && Physics.currentPhysicsData.canJump
                        && !blockStunned
                        && myMoveSetScript.basicMoves.jumpEnabled)
                    {
                        myPhysicsScript.isTakingOff = true;
                        potentialBlock = false;
                        potentialParry = 0;

                        Fix64 jumpDelaySeconds = (Fix64)Physics.currentPhysicsData.jumpDelay / UFE.config.fps;
                        UFE.DelaySynchronizedAction(myPhysicsScript.Jump, jumpDelaySeconds);

                        if (myMoveSetScript.AnimationExists(BasicMoveReference.TakeOff, 0))
                        {
                            myMoveSetScript.PlayBasicMove(BasicMoveReference.TakeOff);

                            if (myMoveSetScript.basicMoves.GetBasicMoveInfo(BasicMoveReference.TakeOff).autoSpeed)
                            {
                                string takeOffAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.TakeOff, 0);
                                myMoveSetScript.SetAnimationSpeed(takeOffAnimation, myMoveSetScript.GetAnimationLength(takeOffAnimation) / jumpDelaySeconds);
                            }
                        }
                    }
                }
            }
        }

        public void ApplyStun(
            IDictionary<InputReferences, InputEvents> previousInputs,
            IDictionary<InputReferences, InputEvents> currentInputs
        )
        {
            if (airRecoveryType == AirRecoveryType.DontRecover
                && !myPhysicsScript.IsGrounded()
                && currentSubState == SubStates.Stunned
                && currentState != PossibleStates.Down)
            {
                stunTime = 1;
            }
            else
            {
                stunTime -= UFE.fixedDeltaTime;
            }

            BasicMoveReference? standUpBasicMoveRef = null;
            Fix64 standUpTime = UFE.config.knockDownOptions.air._standUpTime;
            SubKnockdownOptions knockdownOption = null;
            if (currentMove == null && myPhysicsScript.IsGrounded())
            {
                // Knocked Down
                if (myMoveSetScript.basicMoves.standUpFromAirHit.animData[0].clip != null &&
                    (currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.HitAirJuggle, 0)
                    || currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.FallDownFromAirJuggle, 0)
                    || currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.FallDownFromAirJuggle, 1)
                    || standUpOverride == StandUpOptions.AirJuggleClip))
                {
                    knockdownOption = UFE.config.knockDownOptions.air;
                    if (stunTime <= UFE.config.knockDownOptions.air._standUpTime)
                    {
                        standUpBasicMoveRef = BasicMoveReference.StandUpFromAirJuggle;
                        standUpTime = UFE.config.knockDownOptions.air._standUpTime;
                    }
                }
                else if (myMoveSetScript.basicMoves.standUpFromKnockBack.animData[0].clip != null &&
                    (currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.HitKnockBack, 0)
                    || currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.HitKnockBack, 1)
                    || standUpOverride == StandUpOptions.KnockBackClip))
                {
                    knockdownOption = UFE.config.knockDownOptions.air;
                    if (stunTime <= UFE.config.knockDownOptions.air._standUpTime)
                    {
                        standUpBasicMoveRef = BasicMoveReference.StandUpFromKnockBack;
                        standUpTime = UFE.config.knockDownOptions.air._standUpTime;
                    }
                }
                else if (myMoveSetScript.basicMoves.standUpFromStandingHighHit.animData[0].clip != null &&
                    (currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.HitStandingHighKnockdown, 0)
                    || currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.HitStandingHighKnockdown, 1)
                    || standUpOverride == StandUpOptions.HighKnockdownClip))
                {
                    knockdownOption = UFE.config.knockDownOptions.high;
                    if (stunTime <= UFE.config.knockDownOptions.high._standUpTime)
                    {
                        standUpBasicMoveRef = BasicMoveReference.StandUpFromStandingHighHit;
                        standUpTime = UFE.config.knockDownOptions.high._standUpTime;
                    }
                }
                else if (myMoveSetScript.basicMoves.standUpFromStandingMidHit.animData[0].clip != null &&
                    (currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.HitStandingMidKnockdown, 0)
                    || currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.HitStandingMidKnockdown, 1)
                    || standUpOverride == StandUpOptions.LowKnockdownClip))
                {
                    knockdownOption = UFE.config.knockDownOptions.highLow;
                    if (stunTime <= UFE.config.knockDownOptions.highLow._standUpTime)
                    {
                        standUpBasicMoveRef = BasicMoveReference.StandUpFromStandingMidHit;
                        standUpTime = UFE.config.knockDownOptions.highLow._standUpTime;
                    }
                }
                else if (myMoveSetScript.basicMoves.standUpFromSweep.animData[0].clip != null &&
                    (currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.HitSweep, 0)
                    || currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.HitSweep, 1)
                    || standUpOverride == StandUpOptions.SweepClip))
                {
                    knockdownOption = UFE.config.knockDownOptions.sweep;
                    if (stunTime <= UFE.config.knockDownOptions.sweep._standUpTime)
                    {
                        standUpBasicMoveRef = BasicMoveReference.StandUpFromSweep;
                        standUpTime = UFE.config.knockDownOptions.sweep._standUpTime;
                    }
                }
                else if (myMoveSetScript.basicMoves.standUpFromAirWallBounce.animData[0].clip != null &&
                    (currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.StageAirWallBounce, 0)
                    || currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.StageAirWallBounce, 1)
                    || standUpOverride == StandUpOptions.AirWallBounceClip))
                {
                    knockdownOption = UFE.config.knockDownOptions.wallbounce;
                    if (stunTime <= UFE.config.knockDownOptions.wallbounce._standUpTime)
                    {
                        standUpBasicMoveRef = BasicMoveReference.StandUpFromAirWallBounce;
                        standUpTime = UFE.config.knockDownOptions.wallbounce._standUpTime;
                    }
                }
                else if (myMoveSetScript.basicMoves.standUpFromGroundBounce.animData[0].clip != null &&
                    (currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.FallDownFromGroundBounce, 0)
                    || currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.StageGroundBounce, 0)
                    || currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.StageGroundBounce, 1)
                    || standUpOverride == StandUpOptions.GroundBounceClip))
                {
                    knockdownOption = UFE.config.knockDownOptions.air;
                    if (stunTime <= UFE.config.knockDownOptions.air._standUpTime)
                    {
                        standUpBasicMoveRef = BasicMoveReference.StandUpFromGroundBounce;
                        standUpTime = UFE.config.knockDownOptions.air._standUpTime;
                    }
                }
                else if (currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.HitCrumple, 0)
                    || standUpOverride == StandUpOptions.CrumpleClip)
                {
                    knockdownOption = UFE.config.knockDownOptions.crumple;
                    if (stunTime <= UFE.config.knockDownOptions.crumple._standUpTime)
                    {
                        if (myMoveSetScript.basicMoves.standUpFromCrumple.animData[0].clip != null)
                        {
                            standUpBasicMoveRef = BasicMoveReference.StandUpFromCrumple;
                        }
                        else
                        {
                            if (myMoveSetScript.basicMoves.standUp.animData[0].clip == null)
                                Debug.LogError("Stand Up animation not found! Make sure you have it set on Character -> Basic Moves -> Stand Up");

                            standUpBasicMoveRef = BasicMoveReference.StandUpDefault;
                        }
                        standUpTime = UFE.config.knockDownOptions.crumple._standUpTime;
                    }
                }
                else if (currentHitAnimation == myMoveSetScript.GetAnimationString(BasicMoveReference.StageStandingWallBounceKnockdown, 0)
                    || standUpOverride == StandUpOptions.StandingWallBounceClip)
                {
                    knockdownOption = UFE.config.knockDownOptions.wallbounce;
                    if (stunTime <= UFE.config.knockDownOptions.wallbounce._standUpTime)
                    {
                        if (myMoveSetScript.basicMoves.standUpFromStandingWallBounce.animData[0].clip != null)
                        {
                            standUpBasicMoveRef = BasicMoveReference.StandUpFromStandingWallBounce;
                        }
                        else
                        {
                            if (myMoveSetScript.basicMoves.standUp.animData[0].clip == null)
                                Debug.LogError("Stand Up animation not found! Make sure you have it set on Character -> Basic Moves -> Stand Up");

                            standUpBasicMoveRef = BasicMoveReference.StandUpDefault;
                        }
                        standUpTime = UFE.config.knockDownOptions.wallbounce._standUpTime;
                    }
                }
                else if (currentState == PossibleStates.Down)
                {
                    if (myMoveSetScript.basicMoves.standUp.animData[0].clip == null)
                        Debug.LogError("Stand Up animation not found! Make sure you have it set on Character -> Basic Moves -> Stand Up");

                    knockdownOption = UFE.config.knockDownOptions.air;
                    if (stunTime <= UFE.config.knockDownOptions.air._standUpTime)
                    {
                        standUpBasicMoveRef = BasicMoveReference.StandUpDefault;
                        standUpTime = UFE.config.knockDownOptions.air._standUpTime;
                    }
                }
            }

            if (!isDead && standUpBasicMoveRef != null && !myMoveSetScript.IsBasicMovePlaying(standUpBasicMoveRef.Value))
            {
                BasicMoveInfo basicMove = myMoveSetScript.GetBasicAnimationInfo(standUpBasicMoveRef.Value);
                myMoveSetScript.PlayBasicMove(standUpBasicMoveRef.Value);

                if (!basicMove.useMoveFile && basicMove.autoSpeed)
                {
                    string standUpAnimation = myMoveSetScript.GetAnimationString(basicMove, 0);
                    myMoveSetScript.SetAnimationSpeed(standUpAnimation, myMoveSetScript.GetAnimationLength(standUpAnimation) / standUpTime);
                }
                if (knockdownOption != null && knockdownOption.hideHitBoxes) myHitBoxesScript.HideHitBoxes(true);
            }

            if (stunTime > 0 &&
                knockdownOption != null &&
                standUpBasicMoveRef == null &&
                currentState == PossibleStates.Down)
            {
                if (!isQuickStanding && knockdownOption.allowQuickStand && AreInputsDown(knockdownOption.QuickStand.triggerButtons))
                {
                    isQuickStanding = true;
                    isDelayStanding = true;
                    stunTime -= knockdownOption.QuickStand.knockDownTimeModifier;
                    if (stunTime < knockdownOption._standUpTime) stunTime = knockdownOption._standUpTime;
                }

                if (knockdownOption.allowDelayedStand && AreInputsDown(knockdownOption.DelayedStand.triggerButtons))
                {
                    if (knockdownOption.DelayedStand.stayDownOnButtonHeld)
                    {
                        stunTime = knockdownOption.DelayedStand.knockDownTimeModifier;
                    }
                    else if (!isDelayStanding)
                    {
                        stunTime += knockdownOption.DelayedStand.knockDownTimeModifier;
                    }

                    isQuickStanding = true;
                    isDelayStanding = true;
                }
            }

            if (stunTime <= 0)
            {
                ReleaseStun(previousInputs, currentInputs);
            }
        }

        public void ApplyDizzy()
        {
            dizzyTime -= UFE.fixedDeltaTime;

            if (currentMove == null && currentSubState != SubStates.Stunned && !myMoveSetScript.IsBasicMovePlaying(BasicMoveReference.Dizzy))
            {
                myMoveSetScript.PlayBasicMove(BasicMoveReference.Dizzy);
            }

            if (dizzyTime <= 0)
            {
                dizzyTime = 0;
            }
        }

        public void PlayAndPauseOnFirstFrame(BasicMoveReference basicMoveReference)
        {
            MoveSet.PlayBasicMove(basicMoveReference);
            PausePlayAnimation(true);
        }

        public void PlayIntro()
        {
            PausePlayAnimation(false);
            MoveSet.PlayBasicMove(MoveSet.basicMoves.intro);
        }

        public void CastMove(MoveInfo move, bool overrideCurrentMove = false, bool forceGrounded = false, bool castWarning = false)
        {
            if (move == null) return;
            if (castWarning && !myMoveSetScript.HasMove(move.id))
                Debug.LogError("Move '" + move.moveName + "' could not be found under this character's move set.");

            if (overrideCurrentMove)
            {
                KillCurrentMove();
                MoveInfo newMove = myMoveSetScript.InstantiateMove(move);
                SetMove(newMove);
            }
            else
            {
                storedMove = myMoveSetScript.InstantiateMove(move);
            }

            if (forceGrounded) myPhysicsScript.ForceGrounded();
        }

        public void SetMove(MoveInfo move)
        {
            currentMove = move;
            if (currentMove != null)
            {
                if (harbor) harbor.Begin(currentMove);
                if (currentMove.cooldown)
                {
                    if (myMoveSetScript.lastMovesPlayed.ContainsKey(currentMove.id))
                    {
                        myMoveSetScript.lastMovesPlayed[currentMove.id] = UFE.currentFrame;
                    }
                    else
                    {
                        myMoveSetScript.lastMovesPlayed.Add(currentMove.id, UFE.currentFrame);
                    }
                }

                if (move.animData.clip != null && !myMoveSetScript.AnimationExists(move.id))
                {
                    Debug.LogWarning("Animation for move '" + move.moveName + " (" + move.id + ")' not found! Make sure this move is assigned to the character's move set under Character Editor -> Move Sets");
                }

                if (move.disableHeadLook) ToggleHeadLook(false);

                if (myPhysicsScript.IsGrounded())
                {
                    if (myPhysicsScript.isTakingOff)
                    {
                        UFE.FindAndRemoveDelaySynchronizedAction(myPhysicsScript.Jump);
                        myPhysicsScript.isTakingOff = false;
                    }
                    myPhysicsScript.isLanding = false;
                }

                if (currentSubState == SubStates.MovingForward || currentSubState == SubStates.MovingBack)
                    currentSubState = SubStates.Resting;

                if (currentState == PossibleStates.NeutralJump ||
                    currentState == PossibleStates.ForwardJump ||
                    currentState == PossibleStates.BackJump)
                {
                    myMoveSetScript.totalAirMoves++;
                }

                Fix64 normalizedTimeConv = myMoveSetScript.GetAnimationNormalizedTime(move.overrideStartupFrame, move);

                if (move.overrideBlendingIn)
                {
                    myMoveSetScript.PlayAnimation(move.id, move._blendingIn, normalizedTimeConv);
                }
                else
                {
                    myMoveSetScript.PlayAnimation(move.id, myInfo._blendingTime, normalizedTimeConv);
                }

                myHitBoxesScript.HideHitBoxes(false);

                if (move.animData.hitBoxDefinitionType == HitBoxDefinitionType.AutoMap)
                {
                    myHitBoxesScript.customHitBoxes = null;
                    myHitBoxesScript.animationMaps = null;
                    myHitBoxesScript.bakeSpeed = move.fixedSpeed && move.animData.bakeSpeed;

                    if (myInfo.useAnimationMaps)
                    {
                        if (!MoveSet.dicAnimationMap.ContainsKey(move.id))
                        {
                            Debug.LogError("Animation Maps for " + move.moveName + " (" + myMoveSetScript.currentCombatStance + ") not found!");
                        }
                        else
                        {
                            myHitBoxesScript.animationMaps = MoveSet.dicAnimationMap[move.id];
                        }
                    }
                }
                else
                {
                    myHitBoxesScript.customHitBoxes = move.animData.customHitBoxDefinition;
                }

                if (mirror == -1)
                {
                    if (currentMove.invertRotationLeft) InvertRotation();
                    if (currentMove.forceMirrorLeft) ForceMirror(true);
                }
                else if (mirror == 1)
                {
                    if (currentMove.invertRotationRight) InvertRotation();
                    if (currentMove.forceMirrorRight) ForceMirror(false);
                }

                applyRootMotion = move.applyRootMotion;
                lockXMotion = move.lockXMotion;
                lockYMotion = move.lockYMotion;
                lockZMotion = move.lockZMotion;

                move.currentTick = move.overrideStartupFrame;
                move.currentFrame = (int)move.currentTick;

                myMoveSetScript.SetAnimationSpeed(move.id, move._animationSpeed);
                if (move.overrideBlendingOut)
                    myMoveSetScript.overrideNextBlendingValue = move._blendingOut;
            }

            foreach (HitBox hitBox in myHitBoxesScript.hitBoxes)
            {
                if (hitBox != null && hitBox.bodyPart != BodyPart.none && hitBox.position != null)
                {
                    bool visible = hitBox.defaultVisibility;

                    if (move != null && move.bodyPartVisibilityChanges != null)
                    {
                        foreach (BodyPartVisibilityChange visibilityChange in move.bodyPartVisibilityChanges)
                        {
                            if (visibilityChange.castingFrame == 0 && visibilityChange.bodyPart == hitBox.bodyPart)
                            {
                                visible = visibilityChange.visible;
                                visibilityChange.casted = true;
                            }
                        }
                    }

                    hitBox.position.gameObject.SetActive(visible);
                }
            }

            UFE.FireMove(currentMove, this);
        }

        public void ReadMove(MoveInfo move)
        {
            if (move == null) return;
            if (harbor) harbor.Tick(move);

            potentialParry = 0;
            potentialBlock = false;
            //CheckBlocking(false);

            // Test character rotation within frame rotation window
            if (currentMove.autoCorrectRotation && move.currentFrame <= move.frameWindowRotation)
                TestCharacterRotation();


            // Assign Current Frame Data Description
            if (move.currentFrame <= move.startUpFrames)
            {
                move.currentFrameData = CurrentFrameData.StartupFrames;
            }
            else if (move.currentFrame > move.startUpFrames && move.currentFrame <= move.startUpFrames + move.activeFrames)
            {
                move.currentFrameData = CurrentFrameData.ActiveFrames;
            }
            else
            {
                move.currentFrameData = CurrentFrameData.RecoveryFrames;
            }


            // Check Speed Key Frames
            if (!move.fixedSpeed)
            {
                foreach (AnimSpeedKeyFrame speedKeyFrame in move.animSpeedKeyFrame)
                {
                    if (move.currentFrame >= speedKeyFrame.castingFrame
                        && !myPhysicsScript.freeze)
                    {
                        myMoveSetScript.SetAnimationSpeed(move.id, speedKeyFrame._speed * move._animationSpeed);
                    }
                }
            }


            // Release Stun if requested
            foreach (PlayerStateCondition possibleMoveState in move.selfConditions.possibleMoveStates)
            {
                if ((possibleMoveState.stunned || possibleMoveState.blockStunned || (possibleMoveState.possibleState == PossibleStates.Down && currentState == PossibleStates.Down)) && possibleMoveState.resetStunValue && stunTime > 0)
                    ReleaseStun();
            }


            // Check Blockable Area
            if (move.blockableArea.blockableActiveFrames != BlockableActiveFrames.Disabled)
            {
                if (move.currentFrame >= move.blockableArea.activeFramesBegin &&
                    move.currentFrame < move.blockableArea.activeFramesEnds)
                {
                    myHitBoxesScript.blockableArea = (BlockArea)move.blockableArea.Clone();
                    myHitBoxesScript.blockableArea.position = worldTransform.position;
                    if (move.animData.hitBoxDefinitionType == HitBoxDefinitionType.AutoMap &&
                        move.blockableArea.blockableAreaType == BlockableAreaType.Custom &&
                        myHitBoxesScript.blockableArea.bodyPart != BodyPart.none)
                    {
                        myHitBoxesScript.blockableArea.position = myHitBoxesScript.GetPosition(myHitBoxesScript.blockableArea.bodyPart);

                        FPVector offSet = move.blockableArea._offSet;
                        if (myHitBoxesScript.blockableArea.invertOffSetRightSide) offSet.x *= -mirror;
                        myHitBoxesScript.blockableArea.position += offSet;
                    }
                    else if (move.animData.hitBoxDefinitionType == HitBoxDefinitionType.Custom && move.blockableArea.blockableAreaType == BlockableAreaType.Custom)
                    {
                        CustomHitBox hitboxDef = move.animData.customHitBoxDefinition.customHitBoxes[move.blockableArea.hitBoxDefinitionIndex];

                        myHitBoxesScript.blockableArea.shape = hitboxDef.shape;
                        myHitBoxesScript.blockableArea._radius = hitboxDef.activeFrames[move.currentFrame].radius;

                        myHitBoxesScript.blockableArea._rect = new FPRect(0, 0, hitboxDef.activeFrames[move.currentFrame].cubeWidth, hitboxDef.activeFrames[move.currentFrame].cubeHeight);
                        myHitBoxesScript.blockableArea.rect = move.blockableArea._rect.ToRect();

                        FPVector newPosition = hitboxDef.activeFrames[move.currentFrame].position;
                        if (mirror == 1) newPosition.x *= -1;
                        myHitBoxesScript.blockableArea.position = newPosition + worldTransform.position;
                    }
                }
                else
                {
                    myHitBoxesScript.blockableArea = null;
                }
            }


            // Check Projectiles
            int projCount = 0;
            foreach (Projectile projectile in move.projectiles)
            {
                if (
                    !projectile.casted &&
                    projectile.projectilePrefab != null &&
                    move.currentFrame >= projectile.castingFrame
                )
                {
                    projCount++;

                    projectile.casted = true;
                    if(harbor && harbor.RedirectShot(move,projectile))continue;
                    if (move.meterSettings.Length > 0)
                    {
                        projectile.gaugeData = (MeterSettings[])move.meterSettings.Clone();
                    }

                    FPVector newPos = FPVector.zero;
                    if (move.animData.hitBoxDefinitionType == HitBoxDefinitionType.Custom)
                    {
                        CustomHitBox hitboxDef = move.animData.customHitBoxDefinition.customHitBoxes[projectile.hitBoxDefinitionIndex];
                        newPos = hitboxDef.activeFrames[move.currentFrame].position;
                        if (mirror == 1) newPos.x *= -1;
                        newPos += worldTransform.position;
                    }
                    else
                    {
                        newPos = myHitBoxesScript.GetPosition(projectile.bodyPart);
                    }

                    if (projectile.fixedZAxis) newPos.z = 0;
                    long durationFrames = (int)FPMath.Round(projectile.duration * UFE.config.fps);

                    string uniqueId = projectile.projectilePrefab.name + playerNum.ToString() + UFE.currentFrame + projCount;
                    GameObject pTemp = UFE.SpawnGameObject(projectile.projectilePrefab, newPos.ToVector(), Quaternion.identity, durationFrames, true, uniqueId);

                    Vector3 newRotation = projectile.projectilePrefab.transform.rotation.eulerAngles;
                    newRotation.z = projectile.directionAngle;
                    pTemp.transform.rotation = Quaternion.Euler(newRotation);

                    ProjectileMoveScript projectileMoveScript = (ProjectileMoveScript)pTemp.GetComponent(typeof(ProjectileMoveScript));
                    if (projectileMoveScript == null)
                    {
                        projectileMoveScript = pTemp.AddComponent<ProjectileMoveScript>();
                        projectileMoveScript.fpTransform = pTemp.AddComponent<FPTransform>();
                    }

                    projectileMoveScript.fpTransform.position = newPos + new FPVector(projectile.castingOffSet.x * -mirror, projectile.castingOffSet.y, projectile.castingOffSet.z);
                    projectileMoveScript.data = projectile;
                    projectileMoveScript.data.uniqueId = move.id;
                    projectileMoveScript.myControlsScript = this;
                    projectileMoveScript.mirror = mirror;
                    projectileMoveScript.relativeSpawnPosition = newPos - worldTransform.position;
                    projectileMoveScript.transform.position = newPos.ToVector();

                    if (!myPhysicsScript.currentPhysicsData.moveDamageExceptions.Contains(move))
                    {
                        projectileMoveScript.hitDamageMultiplier = myPhysicsScript.currentPhysicsData._moveDamageMultiplier;
                        if (myPhysicsScript.currentPhysicsData.applyOnBlockDamage)
                            projectileMoveScript.blockDamageMultiplier = myPhysicsScript.currentPhysicsData._moveDamageMultiplier;
                    }

                    if (!myPhysicsScript.currentPhysicsData.moveStunExceptions.Contains(move))
                    {
                        projectileMoveScript.hitStunMultiplier = myPhysicsScript.currentPhysicsData._moveStunMultiplier;
                        if (myPhysicsScript.currentPhysicsData.applyOnBlockStun)
                            projectileMoveScript.blockStunMultiplier = myPhysicsScript.currentPhysicsData._moveStunMultiplier;
                    }
                }
            }


            // Check Particle Effects
            int partCount = 0;
            foreach (MoveParticleEffect particleEffect in move.particleEffects)
            {
                if (
                    !particleEffect.casted
                    && particleEffect.particleEffect.prefab != null
                    && move.currentFrame >= particleEffect.castingFrame
                )
                {
                    partCount++;
                    particleEffect.casted = true;
                    UFE.FireParticleEffects(currentMove, this, particleEffect);

                    long frames = particleEffect.particleEffect.destroyOnMoveOver ? (move.totalFrames - move.currentFrame) : Mathf.RoundToInt(particleEffect.particleEffect.duration * UFE.config.fps);
                    Quaternion newRotation = particleEffect.particleEffect.initialRotation != Vector3.zero ? Quaternion.Euler(particleEffect.particleEffect.initialRotation) : Quaternion.identity;
                    string uniqueId = particleEffect.particleEffect.prefab.name + playerNum.ToString() + UFE.currentFrame + partCount;
                    GameObject pTemp = UFE.SpawnGameObject(particleEffect.particleEffect.prefab, Vector3.zero, newRotation, frames, false, uniqueId);
                    if (!particleEffect.particleEffect.overrideRotation)
                        pTemp.transform.rotation = particleEffect.particleEffect.prefab.transform.rotation;

                    pTemp.transform.SetParent(UFE.GameEngine.transform);
                    StickyGameObject stickGO = null;
                    if (particleEffect.particleEffect.stick)
                    {
                        stickGO = pTemp.AddComponent<StickyGameObject>();
                        stickGO.parentTransform = transform;
                        if (particleEffect.particleEffect.followRotation) stickGO.stickRotation = true;
                    }

                    if (move.animData.hitBoxDefinitionType == HitBoxDefinitionType.Custom)
                    {
                        FPVector newPos = move.animData.customHitBoxDefinition.customHitBoxes[particleEffect.particleEffect.hitBoxDefinitionIndex].activeFrames[move.currentFrame].position;

                        if (mirror == 1) newPos.x *= -1;

                        if (stickGO != null)
                        {
                            stickGO.stickPosition = true;
                            stickGO.offSet = newPos.ToVector();
                            stickGO.cScript = this;
                            stickGO.customHitBoxIndex = particleEffect.particleEffect.hitBoxDefinitionIndex;
                        }
                        else
                        {
                            newPos += worldTransform.position;
                            pTemp.transform.position = newPos.ToVector();
                        }
                    }
                    else
                    {
                        if (stickGO != null)
                        {
                            stickGO.stickPosition = false;
                            Transform targetTransform = myHitBoxesScript.GetTransform(particleEffect.particleEffect.bodyPart);
                            pTemp.transform.SetParent(targetTransform);
                            pTemp.transform.position = targetTransform.position;
                        }
                        else
                        {
                            pTemp.transform.position = myHitBoxesScript.GetPosition(particleEffect.particleEffect.bodyPart).ToVector();
                        }
                    }

                    if (particleEffect.particleEffect.mirrorOn2PSide && mirror > 0)
                    {
                        pTemp.transform.localEulerAngles = new Vector3(pTemp.transform.localEulerAngles.x, pTemp.transform.localEulerAngles.y + 180, pTemp.transform.localEulerAngles.z);
                    }

                    if (particleEffect.particleEffect.lockLocalPosition) pTemp.transform.localPosition = Vector3.zero;

                    Vector3 newPosition = Vector3.zero;
                    newPosition.x = particleEffect.particleEffect.positionOffSet.x * -mirror;
                    newPosition.y = particleEffect.particleEffect.positionOffSet.y;
                    newPosition.z = particleEffect.particleEffect.positionOffSet.z;
                    pTemp.transform.localPosition += newPosition;
                }
            }


            // Check Meter Settings
            foreach (MeterSettings meterSetting in move.meterSettings)
            {
                if (!meterSetting.casted && move.currentFrame >= meterSetting.castingFrame)
                {
                    UpdateMeters(new MeterAdjustment[] { meterSetting.meterAdjustment }, this, 1);
                    meterSetting.casted = true;

                    /*
                    ControlsScript target = meterSetting.meterAdjustment.targetCharacter == TargetCharacter.Opponent ? opControlsScript : this;
                    if (meterSetting.meterAdjustment.targetMeter == TargetMeter.Life)
                    {
                        if (meterSetting.meterAdjustment.lifeAdjustmentType == LifeAdjustmentType.Damage)
                        {
                            target.DamageMe(meterSetting.meterAdjustment.deltaAdjustment, meterSetting.meterAdjustment.doesntKill);
                        }
                        else
                        {
                            target.HealMe(meterSetting.meterAdjustment.deltaAdjustment);
                        }

                        if (meterSetting.meterAdjustment.stopPreviousStatuses)
                        {
                            MeterFlowDirection meterFlowDirection = meterSetting.meterAdjustment.lifeAdjustmentType == LifeAdjustmentType.Heal ? MeterFlowDirection.Fill : MeterFlowDirection.Drain;
                            ResetMeterStatus(lifeInfo, meterFlowDirection);
                        }

                        if (meterSetting.meterAdjustment.meterStatus.meterFlowDirection != MeterFlowDirection.None)
                        {
                            List<MeterStatus> statusList = new List<MeterStatus>(lifeInfo.meterStatuses) { meterSetting.meterAdjustment.meterStatus };
                            lifeInfo.meterStatuses = statusList.ToArray();
                        }
                    }
                    else
                    {
                        target.UpdateGauge(meterSetting.meterAdjustment.deltaAdjustment, (int)meterSetting.meterAdjustment.targetGauge);

                        if (meterSetting.meterAdjustment.stopPreviousStatuses)
                        {
                            ResetMeterStatus(GetGaugeInfo((int)meterSetting.meterAdjustment.targetGauge));
                        }

                        if (meterSetting.meterAdjustment.meterStatus.meterFlowDirection != MeterFlowDirection.None)
                        {
                            foreach(GaugeInfo gaugeInfo in target.gaugeInfos)
                            {
                                if (gaugeInfo.gaugeId == meterSetting.meterAdjustment.targetGauge)
                                {
                                    List<MeterStatus> statusList = new List<MeterStatus>(gaugeInfo.meterStatuses) { meterSetting.meterAdjustment.meterStatus };
                                    gaugeInfo.meterStatuses = statusList.ToArray();
                                }
                            }
                        }
                    }

                    meterSetting.casted = true;*/
                }
            }


            // Check Applied Forces
            foreach (AppliedForce addedForce in move.appliedForces)
            {
                if (!addedForce.casted && move.currentFrame >= addedForce.castingFrame)
                {
                    myPhysicsScript.ResetForces(addedForce.resetPreviousHorizontal, addedForce.resetPreviousVertical);
                    myPhysicsScript.AddForce(addedForce._force, GetDirection(), true);
                    addedForce.casted = true;
                }
            }


            // Check Opponent Applied Forces
            foreach (AppliedForce addedForce in move.opAppliedForces)
            {
                if (!addedForce.casted && move.currentFrame >= addedForce.castingFrame)
                {
                    if (addedForce.affectCharacter)
                    {
                        opControlsScript.myPhysicsScript.ResetForces(addedForce.resetPreviousHorizontal, addedForce.resetPreviousVertical);
                        opControlsScript.myPhysicsScript.AddForce(addedForce._force, GetDirection(), true);
                    }
                    if (addedForce.affectAssists)
                    {
                        foreach (ControlsScript assist in opControlsScript.assists)
                        {
                            assist.myPhysicsScript.ResetForces(addedForce.resetPreviousHorizontal, addedForce.resetPreviousVertical);
                            assist.myPhysicsScript.AddForce(addedForce._force, GetDirection(), true);
                        }
                    }
                    addedForce.casted = true;
                }
            }


            // Check Body Part Visibility Changes
            foreach (BodyPartVisibilityChange visibilityChange in move.bodyPartVisibilityChanges)
            {
                if (!visibilityChange.casted && move.currentFrame >= visibilityChange.castingFrame)
                {
                    foreach (HitBox hitBox in myHitBoxesScript.hitBoxes)
                    {
                        if (visibilityChange.bodyPart == hitBox.bodyPart &&
                            ((mirror == -1 && visibilityChange.left) || (mirror == 1 && visibilityChange.right)))
                        {

                            UFE.FireBodyVisibilityChange(currentMove, this, visibilityChange, hitBox);
                            hitBox.position.gameObject.SetActive(visibilityChange.visible);
                            visibilityChange.casted = true;
                        }
                    }
                }
            }


            // Check SlowMo Effects
            foreach (SlowMoEffect slowMoEffect in move.slowMoEffects)
            {
                if (!slowMoEffect.casted && move.currentFrame >= slowMoEffect.castingFrame)
                {
                    UFE.timeScale = slowMoEffect._percentage / 100 * UFE.config._gameSpeed;
                    UFE.DelaySynchronizedAction(UFE.MatchManager.ReturnTimeScale, slowMoEffect._duration);
                    slowMoEffect.casted = true;
                }
            }


            // Check Sound Effects
            foreach (SoundEffect soundEffect in move.soundEffects)
            {
                if (!soundEffect.casted && move.currentFrame >= soundEffect.castingFrame)
                {
                    UFE.PlaySound(soundEffect.sounds);
                    soundEffect.casted = true;
                }
            }


            // Check In Game Alert
            foreach (InGameAlert inGameAlert in move.inGameAlert)
            {
                if (!inGameAlert.casted && move.currentFrame >= inGameAlert.castingFrame)
                {
                    UFE.FireAlert(inGameAlert.alert, this);
                    inGameAlert.casted = true;
                }
            }


            // Check for Sort Order Overrides
            foreach (MoveSortOrder sortOrder in move.sortOrder)
            {
                if (mySpriteRenderer != null && move.currentFrame == sortOrder.castingFrame)
                {
                    mySpriteRenderer.sortingOrder = sortOrder.value;
                }
            }


            // Change Stances
            foreach (StanceChange stanceChange in move.stanceChanges)
            {
                if (!stanceChange.casted && move.currentFrame >= stanceChange.castingFrame)
                {
                    myMoveSetScript.ChangeMoveStances(stanceChange.newStance);
                    stanceChange.casted = true;
                }
            }


            // Check State Override
            foreach (StateOverride stateOverride in move.stateOverride)
            {
                if (!stateOverride.casted && move.currentFrame >= stateOverride.castingFrame)
                {
                    currentState = stateOverride.newState;
                    stateOverride.casted = true;
                }
            }


            // Teleports
            foreach (Teleport teleport in move.teleports)
            {
                if (!teleport.casted && move.currentFrame >= teleport.castingFrame)
                {
                    FPVector offSet = teleport.offSet;
                    if (teleport.invertOffSetRightSide) offSet.x *= -mirror;
                    switch (teleport.locationReference)
                    {
                        case TeleportLocationReference.Opponent:
                            FPVector opPos = worldTransform.position + offSet;
                            if (!teleport.ignoreXPos) opPos.x = opControlsScript.worldTransform.position.x + offSet.x;
                            if (!teleport.ignoreYPos) opPos.y = opControlsScript.worldTransform.position.y + offSet.y;
                            if (!teleport.ignoreZPos) opPos.z = opControlsScript.worldTransform.position.z + offSet.z;
                            worldTransform.position = opPos;
                            break;

                        case TeleportLocationReference.Self:
                            worldTransform.position += offSet;
                            break;

                        case TeleportLocationReference.Stage:
                            worldTransform.position = UFE.config.selectedStage.position;
                            worldTransform.position += offSet;
                            break;
                    }

                    if (teleport.forceGrounded) myPhysicsScript.ForceGrounded();

                    teleport.casted = true;
                }
            }


            // Check Opponent Override
            foreach (OpponentOverride opponentOverride in move.opponentOverride)
            {
                if (!opponentOverride.casted && move.currentFrame >= opponentOverride.castingFrame)
                {
                    if (opponentOverride.stun)
                    {
                        opControlsScript.stunTime = opponentOverride._stunTime / UFE.config.fps;
                        if (opControlsScript.stunTime > 0) opControlsScript.currentSubState = SubStates.Stunned;
                    }

                    opControlsScript.KillCurrentMove();
                    bool received=opControlsScript.harbor && opControlsScript.harbor.Receive(this,move,opponentOverride);
                    if(!received) foreach (CharacterSpecificMoves csMove in opponentOverride.characterSpecificMoves)
                    {
                        if (opInfo.characterName == csMove.characterName)
                        {
                            opControlsScript.CastMove(csMove.move, true);
                            if (opponentOverride.stun) opControlsScript.currentMove.standUpOptions = opponentOverride.standUpOptions;
                            opControlsScript.currentMove.hitAnimationOverride = opponentOverride.overrideHitAnimations;
                        }
                    }
                    if (!received && opControlsScript.currentMove == null && opponentOverride.move != null)
                    {
                        opControlsScript.CastMove(opponentOverride.move, true);
                        if (opponentOverride.stun) opControlsScript.currentMove.standUpOptions = opponentOverride.standUpOptions;
                        opControlsScript.currentMove.hitAnimationOverride = opponentOverride.overrideHitAnimations;
                    }

                    if (opponentOverride.forceGrounded)
                        opControlsScript.Physics.ForceGrounded();

                    if (opponentOverride.moveToPosition)
                    {
                        FPVector relativePos = opponentOverride._position;
                        if (UFE.config.gameplayType == GameplayType._2DFighter)
                        {
                            relativePos.x *= -mirror;
                            opControlsScript.worldTransform.position = worldTransform.position + relativePos;
                            if (opControlsScript.worldTransform.position.x >= UFE.config.selectedStage.rightBoundary)
                            {
                                Fix64 offSet = opControlsScript.worldTransform.position.x - UFE.config.selectedStage.rightBoundary;
                                FPVector newPos = worldTransform.position;
                                newPos.x -= offSet;
                                worldTransform.position = newPos;
                            }
                            else if (opControlsScript.worldTransform.position.x <= UFE.config.selectedStage.leftBoundary)
                            {
                                Fix64 offSet = UFE.config.selectedStage.leftBoundary - opControlsScript.worldTransform.position.x;
                                FPVector newPos = worldTransform.position;
                                newPos.x += offSet;
                                worldTransform.position = newPos;
                            }
                        }
#if !UFE_LITE && !UFE_BASIC
                        else
                        {
                            opControlsScript.worldTransform.position = (FPQuaternion.Euler(0, transform.rotation.eulerAngles.y - 90, 0) * relativePos) + worldTransform.position;
                        }
#endif
                    }

                    if (opponentOverride.resetAppliedForces)
                    {
                        opControlsScript.Physics.ResetForces(true, true);
                        myPhysicsScript.ResetForces(true, true);
                    }

                    opponentOverride.casted = true;
                }
            }

#if !UFE_LITE && !UFE_BASIC
            // Character Assist
            foreach (CharacterAssist charAssist in move.characterAssist)
            {
                if (!charAssist.casted && move.currentFrame >= charAssist.castingFrame)
                {

                    FPVector offSet = charAssist._spawnPosition;
                    offSet.x *= -mirror;
                    ControlsScript assistCharacter = UFE.SpawnCharacter(charAssist.characterInfo, playerNum, -mirror, worldTransform.position + offSet, true, charAssist.enterMove, charAssist.exitMove);

#if !UFE_LITE && !UFE_BASIC
                    if (UFE.config.gameplayType != GameplayType._2DFighter)
                        assistCharacter.LookAtTarget();
#endif

                    charAssist.casted = true;
                }
            }
#endif

            // Check Camera Movements (cinematics)
            foreach (CinematicCamera cameraMovement in move.cameraMovements)
            {
                if (cameraMovement.over) continue;
                if (cameraMovement.casted && !cameraMovement.over && cameraMovement.time >= cameraMovement._duration)
                {
                    cameraMovement.over = true;
                    ReleaseCam();
                }
                if (move.currentFrame >= cameraMovement.castingFrame)
                {
                    if (!cameraMovement.casted)
                    {
                        cameraMovement.time = 0;
                        cameraMovement.casted = true;

                        cameraScript.killCamMove = cameraMovement.keyFrames.Length > 0;
                        cameraScript.SetCameraOwner(gameObject);

                        UFE.freezePhysics = cameraMovement.freezePhysics;
                        cameraScript.cinematicFreeze = cameraMovement.freezePhysics;

                        PausePlayAnimation(true, cameraMovement._myAnimationSpeed * .01);
                        myPhysicsScript.freeze = cameraMovement.freezePhysics;

                        if (UFE.config.SelectedMatchType != MatchType.Singles)
                        {
                            foreach (ControlsScript cScript in UFE.GetAllControlsScripts())
                            {
                                if (cScript == this) continue;
                                cScript.PausePlayAnimation(true, cameraMovement._opAnimationSpeed * .01);
                                cScript.Physics.freeze = cameraMovement.freezePhysics;
                            }
                        }
                        else
                        {
                            foreach (ControlsScript assist in leader.assists)
                            {
                                assist.PausePlayAnimation(true, cameraMovement._opAnimationSpeed * .01);
                                assist.Physics.freeze = cameraMovement.freezePhysics;
                            }
                            foreach (ControlsScript assist in opControlsScript.assists)
                            {
                                assist.PausePlayAnimation(true, cameraMovement._opAnimationSpeed * .01);
                                assist.Physics.freeze = cameraMovement.freezePhysics;
                            }
                        }

                        opControlsScript.PausePlayAnimation(true, cameraMovement._opAnimationSpeed * .01);
                        opControlsScript.Physics.freeze = cameraMovement.freezePhysics;

                        if (isAssist)
                        {
                            leader.PausePlayAnimation(true, cameraMovement._opAnimationSpeed * .01);
                            leader.Physics.freeze = cameraMovement.freezePhysics;
                        }
                    }

                    cameraMovement.time += UFE.fixedDeltaTime;

                    if (cameraMovement.cinematicType == CinematicType.CameraEditor)
                    {
                        CameraKeyFrame currentKeyFrame = null;
                        CameraKeyFrame nextKeyFrame = null;
                        float duration = 0;
                        for (int y = 0; y < cameraMovement.keyFrames.Length; y++)
                        {
                            if (cameraMovement.time >= cameraMovement.keyFrames[y].time)
                            {
                                currentKeyFrame = cameraMovement.keyFrames[y];

                                if (y < cameraMovement.keyFrames.Length - 1)
                                {
                                    duration = cameraMovement.keyFrames[y + 1].time - (float)cameraMovement.keyFrames[y].time;
                                    nextKeyFrame = cameraMovement.keyFrames[y + 1];
                                }
                                else
                                {
                                    duration = (float)cameraMovement._duration - (float)cameraMovement.keyFrames[y].time;
                                    nextKeyFrame = currentKeyFrame;
                                }
                            }
                        }

                        if (currentKeyFrame != null)
                        {
                            Vector3 initialPos = currentKeyFrame.position;
                            if (cameraMovement.invertOnRightSide) initialPos.x *= -mirror;
                            initialPos = transform.TransformPoint(initialPos);

                            Vector3 targetPos = nextKeyFrame.position;
                            if (cameraMovement.invertOnRightSide) targetPos.x *= -mirror;
                            targetPos = transform.TransformPoint(targetPos);

                            Quaternion initialRot = Quaternion.Euler(currentKeyFrame.rotation);
                            if (cameraMovement.invertOnRightSide) initialRot.y *= -mirror;
                            if (cameraMovement.invertOnRightSide) initialRot.z *= -mirror;

                            Quaternion targetRot = Quaternion.Euler(nextKeyFrame.rotation);
                            if (cameraMovement.invertOnRightSide) targetRot.y *= -mirror;
                            if (cameraMovement.invertOnRightSide) targetRot.z *= -mirror;

                            float initialFoV = currentKeyFrame.fieldOfView;
                            float targetFoV = nextKeyFrame.fieldOfView;

                            float currKeyFrameTime = (float)cameraMovement.time - currentKeyFrame.time;
                            float journey = currKeyFrameTime / duration;
                            if (journey > 1) journey = 1;

                            Camera.main.transform.position = Vector3.Lerp(initialPos, targetPos, journey);
                            Camera.main.transform.localRotation = Quaternion.Slerp(initialRot, targetRot, journey);
                            Camera.main.fieldOfView = Mathf.Lerp(initialFoV, targetFoV, journey);
                        }
                    }
                    else if (cameraMovement.cinematicType == CinematicType.LegacyCameraEditor)
                    {
                        if (cameraMovement.time > UFE.fixedDeltaTime) continue;

                        Vector3 targetPosition = cameraMovement.position;
                        if (cameraMovement.invertOnRightSide) targetPosition.x *= -mirror;
                        targetPosition = transform.TransformPoint(targetPosition);

                        Vector3 targetRotation = cameraMovement.rotation;
                        if (cameraMovement.invertOnRightSide) targetRotation.y *= -mirror;
                        if (cameraMovement.invertOnRightSide) targetRotation.z *= -mirror;

                        cameraScript.MoveCameraToLocation(targetPosition,
                                                          targetRotation,
                                                          cameraMovement.fieldOfView,
                                                          cameraMovement.camSpeed, gameObject);
                    }
                    else if (cameraMovement.cinematicType == CinematicType.AnimationFile)
                    {
                        if (cameraMovement.time > UFE.fixedDeltaTime) continue;

                        emulatedCam = new GameObject();
                        emulatedCam.name = "Camera Parent";
                        emulatedCam.transform.parent = transform;
                        emulatedCam.transform.localPosition = cameraMovement.gameObjectPosition;
                        emulatedCam.AddComponent(typeof(Animation));
                        emulatedCam.GetComponent<Animation>().AddClip(cameraMovement.animationClip, cameraMovement.animationState);
                        emulatedCam.GetComponent<Animation>()[cameraMovement.animationState].speed = cameraMovement.camAnimationSpeed;
                        emulatedCam.GetComponent<Animation>().Play(cameraMovement.animationState);

                        Camera.main.transform.parent = emulatedCam.transform;
                        cameraScript.MoveCameraToLocation(cameraMovement.position,
                                                          cameraMovement.rotation,
                                                          cameraMovement.fieldOfView,
                                                          cameraMovement.blendSpeed, gameObject);

                    }
                    else if (cameraMovement.cinematicType == CinematicType.Prefab)
                    {
                        if (cameraMovement.time > UFE.fixedDeltaTime) continue;

                        cameraScript.SetCameraOwner(gameObject);
                        emulatedCam = UFE.SpawnGameObject(cameraMovement.prefab, transform.position, Quaternion.identity, false, cameraMovement._duration);
                    }
                }
            }


#if !UFE_LITE && !UFE_BASIC
            // Check Lock-On Targets
            if (UFE.config.gameplayType != GameplayType._2DFighter)
            {
                foreach (MoveLockOnOptions lockOnTarget in move.lockOnTargets)
                {
                    if (move.currentFrame >= lockOnTarget.activeFramesBegin &&
                        move.currentFrame < lockOnTarget.activeFramesEnds)
                    {
                        if (lockOnTarget.targetSwitchType == TargetSwitchType.CurrentTarget)
                        {
                            LookAtTarget(opControlsScript);
                        }
                        else if (lockOnTarget.targetSwitchType == TargetSwitchType.NearestTarget)
                        {
                            Fix64 closestDistance = Fix64.MaxValue;
                            List<ControlsScript> opTeam = UFE.GetControlsScriptTeam(opControlsScript.playerNum);
                            for (int i = 0; i < opTeam.Count; i++)
                            {
                                if (opTeam[i] != this)
                                {
                                    Fix64 newDistance = FPVector.Distance(opTeam[i].worldTransform.position, worldTransform.position);
                                    if (closestDistance > newDistance)
                                    {
                                        closestDistance = newDistance;
                                        LookAtTarget(opTeam[i]);
                                    }
                                }
                            }
                        }
                        else if (lockOnTarget.targetSwitchType == TargetSwitchType.NextTarget)
                        {
                            int targetNum = 0;
                            List<ControlsScript> opTeam = UFE.GetControlsScriptTeam(opControlsScript.playerNum);
                            for (int i = 0; i < opTeam.Count; i++)
                            {
                                if (opTeam[i] == opControlsScript)
                                {
                                    if (i == opTeam.Count - 1)
                                        targetNum = 0;
                                    else
                                        targetNum = i + 1;

                                    opControlsScript = opTeam[targetNum];
                                    LookAtTarget(opControlsScript);
                                    break;
                                }
                            }
                        }
                        //TODO: Update option to also deal with target rotation and rotation speed
                    }
                }
            }


            // Switch Characters
            foreach (SwitchCharacterOptions switchCharOption in move.switchCharacterOptions)
            {
                if (move.currentFrame >= switchCharOption.castingFrame)
                {
                    if (switchCharOption.characterSwitchType == CharacterSwitchType.NearestCharacter)
                    {
                        Fix64 closestDistance = Fix64.MaxValue;
                        List<ControlsScript> myTeam = UFE.GetControlsScriptTeam(playerNum);
                        for (int i = 0; i < myTeam.Count; i++)
                        {
                            if (myTeam[i] != this)
                            {
                                Fix64 newDistance = FPVector.Distance(myTeam[i].worldTransform.position, worldTransform.position);
                                if (closestDistance > newDistance)
                                {
                                    closestDistance = newDistance;
                                    UFE.SetMainControlsScript(playerNum, i);
                                }
                            }
                        }
                    }
                    else if (switchCharOption.characterSwitchType == CharacterSwitchType.NextCharacter)
                    {
                        int target = 0;
                        List<ControlsScript> myTeam = UFE.GetControlsScriptTeam(playerNum);
                        for (int i = 0; i < myTeam.Count; i++)
                        {
                            if (myTeam[i] == this)
                            {
                                if (i == myTeam.Count - 1)
                                    target = 0;
                                else
                                    target = i + 1;

                                UFE.SetMainControlsScript(playerNum, target);
                                break;
                            }
                        }
                    }
                    else
                    {
                        UFE.SetMainControlsScript(playerNum, (int)switchCharOption.characterSwitchType);
                    }
                }
            }
#endif


            // Check Invincible Body Parts
            if (move.invincibleBodyParts.Length > 0)
            {
                foreach (InvincibleBodyParts invBodyPart in move.invincibleBodyParts)
                {
                    if (move.currentFrame >= invBodyPart.activeFramesBegin &&
                        move.currentFrame < invBodyPart.activeFramesEnds)
                    {
                        if (invBodyPart.completelyInvincible)
                        {
                            myHitBoxesScript.HideHitBoxes(true);
                        }
                        else
                        {
                            myHitBoxesScript.HideHitBoxes(invBodyPart.hitBoxes, true);
                        }
                        ignoreCollisionMass = invBodyPart.ignoreBodyColliders;
                    }
                    if (move.currentFrame >= invBodyPart.activeFramesEnds)
                    {
                        if (invBodyPart.completelyInvincible)
                        {
                            myHitBoxesScript.HideHitBoxes(false);
                        }
                        else
                        {
                            myHitBoxesScript.HideHitBoxes(invBodyPart.hitBoxes, false);
                        }
                        ignoreCollisionMass = false;
                    }
                }
            }


            // Check Frame Links
            foreach (FrameLink frameLink in move.frameLinks)
            {
                if (move.currentFrame >= frameLink.activeFramesBegins &&
                    move.currentFrame <= frameLink.activeFramesEnds)
                {
                    if (frameLink.linkType == LinkType.NoConditions ||
                        (frameLink.linkType == LinkType.HitConfirm &&
                        ((currentMove.hitConfirmOnStrike && frameLink.onStrike) ||
                        (currentMove.hitConfirmOnBlock && frameLink.onBlock) ||
                        (currentMove.hitConfirmOnParry && frameLink.onParry))))
                    {
                        frameLink.cancelable = true;
                    }
                }
                else
                {
                    frameLink.cancelable = false;
                }
            }


            // Kill Move
            if (move.currentFrame >= move.totalFrames - 1)
            {
                KillCurrentMove();

                // Assist - Despawn after Exit Move
                if (exitMove != null && move.id == exitMove.id)
                {
                    exitMove = null;
                    ResetData(true, true);
                    SetActive(false);

                    worldTransform.position = new FPVector(-999, -999, 0);
                    transform.position = worldTransform.position.ToVector();
                }
            }


            // Next Tick
            if (myMoveSetScript.animationPaused)
            {
                move.currentTick += UFE.fixedDeltaTime * UFE.config.fps * myMoveSetScript.GetAnimationSpeed();
            }
            else
            {
                move.currentTick += UFE.fixedDeltaTime * UFE.config.fps;
            }


            // Next Frame
            move.currentFrame = (int)move.currentTick;

            // Get current animation values
            //move.currentTick = MoveSet.GetCurrentClipTick();
            //move.currentFrame = MoveSet.GetCurrentClipFrame();
        }

        public void CheckHits(MoveInfo move, ControlsScript opControlsScript)
        {
            if (!GetActive() || !opControlsScript.GetActive()) return;
            if (move == null) return;

            HurtBox[] activeHurtBoxes = null;
            for (int i = 0; i < move.hits.Length; i++)
            {
                Hit hit = move.hits[i];
                if (move.currentFrame >= hit.activeFramesBegin &&
                    move.currentFrame <= hit.activeFramesEnds &&
                    hit.hurtBoxes.Length > 0)
                {
                    List<HurtBox> activeHurtBoxesList = new();
                    foreach (HurtBox hurtBox in hit.hurtBoxes)
                    {
                        HurtBox newHurtBox = (HurtBox)hurtBox.Clone();

                        if (move.animData.hitBoxDefinitionType == HitBoxDefinitionType.Custom)
                        {
                            CustomHitBox hitboxDef = move.animData.customHitBoxDefinition.customHitBoxes[newHurtBox.hitBoxDefinitionIndex];

                            newHurtBox.shape = hitboxDef.shape;
                            newHurtBox._radius = hitboxDef.activeFrames[move.currentFrame].radius;
                            newHurtBox._rect = new FPRect(0, 0, hitboxDef.activeFrames[move.currentFrame].cubeWidth, hitboxDef.activeFrames[move.currentFrame].cubeHeight);
                            FPVector newPosition = hitboxDef.activeFrames[move.currentFrame].position;
                            newPosition.x *= -mirror;
                            newHurtBox.position = newPosition + worldTransform.position;
                        }
                        else
                        {
                            if (UFE.config.gameplayType == GameplayType._2DFighter)
                            {
                                newHurtBox.position = myHitBoxesScript.GetPosition(newHurtBox.bodyPart);
                                if (newHurtBox.shape == HitBoxShape.circle)
                                {
                                    if (newHurtBox.invertOffSetRightSide) newHurtBox._offSet.x *= -mirror;
                                    newHurtBox.position += newHurtBox._offSet;
                                }
                            }
#if !UFE_LITE && !UFE_BASIC
                            else
                            {
                                newHurtBox.position = myHitBoxesScript.GetPosition(newHurtBox.bodyPart);
                                //hurtBox.position += hurtBox._offSet;
                                //hurtBox.position = (FPQuaternion.Euler(0, transform.rotation.eulerAngles.y - 90, 0) * hurtBox.position) + worldTransform.position;
                            }
#endif

                            newHurtBox.rendererBounds = myHitBoxesScript.GetBounds();
                        }


                        // A previously confirmed throw resolves at the paired landing,
                        // never at the original grab or a second long-range strike.
                        if(harbor && harbor.LandingContact(move,opControlsScript,out var impact))
                            newHurtBox.position=impact;
                        activeHurtBoxesList.Add(newHurtBox);
                    }
                    if(harbor)harbor.PlaceAttack(move,hit,activeHurtBoxesList);
                    activeHurtBoxes = activeHurtBoxesList.ToArray();

                    Fix64 hitDamageMultiplier = 1;
                    Fix64 blockDamageMultiplier = 1;
                    Fix64 hitStunMultiplier = 1;
                    Fix64 blockStunMultiplier = 1;
                    if (!myPhysicsScript.currentPhysicsData.moveDamageExceptions.Contains(move))
                    {
                        hitDamageMultiplier = myPhysicsScript.currentPhysicsData._moveDamageMultiplier;
                        if (myPhysicsScript.currentPhysicsData.applyOnBlockDamage)
                            blockDamageMultiplier = myPhysicsScript.currentPhysicsData._moveDamageMultiplier;
                    }

                    if (!myPhysicsScript.currentPhysicsData.moveStunExceptions.Contains(move))
                    {
                        hitStunMultiplier = myPhysicsScript.currentPhysicsData._moveStunMultiplier;
                        if (myPhysicsScript.currentPhysicsData.applyOnBlockStun)
                            blockStunMultiplier = myPhysicsScript.currentPhysicsData._moveStunMultiplier;
                    }

                    hit.impactList ??= new List<ControlsScript>();

                    if ((opControlsScript.HitBoxes == null)
                    || (!hit.allowMultiHit && opControlsScript.HitBoxes.isHit)
                    || (hit.continuousHit && (hit.hitCounter >= hit.totalHits || opControlsScript.HitBoxes.isHit || move.currentTick < move.currentFrame))
                    || (!hit.continuousHit && hit.impactList.Contains(opControlsScript))
                    || (!opControlsScript.ValidateHit(hit))) continue;

                    FPVector[] collisionVectors = CollisionManager.TestCollision(opControlsScript.HitBoxes.hitBoxes, activeHurtBoxes, hit.hitConfirmType, false, mirror > 0);
                    if (collisionVectors.Length > 0)
                    {
                        // HURTBOX TEST
                        if(harbor)harbor.SaveBeat(collisionVectors[1]);
                        Fix64 newAnimSpeed = GetHitAnimationSpeed(hit.hitStrength);
                        Fix64 freezingTime = GetHitFreezingTime(hit.hitStrength);

                        bool blockConfirm = false;
                        if (hit.overrideBlockCondition)
                        {
                            blockConfirm = opControlsScript.TestBlockStances(hit.newBlockCondition);
                        }
                        else
                        {
                            blockConfirm = opControlsScript.TestBlockStances(hit.hitType);
                        }

                        // Tech Throw
                        if (hit.hitConfirmType == HitConfirmType.Throw
                            && hit.techable
                            && opControlsScript.currentMove != null
                            && opControlsScript.currentMove.IsThrow(true)
                            )
                        {
                            CastMove(hit.techMove, true);
                            opControlsScript.CastMove(opControlsScript.currentMove.GetTechMove(), true);
                            return;

                        }
                        // Throw
                        else if (hit.hitConfirmType == HitConfirmType.Throw)
                        {
                            CastMove(hit.throwMove, true);
                            return;

                        }
                        // Parry
                        else if (opControlsScript.potentialParry > 0
                            && opControlsScript.currentMove == null
                            && hit.hitConfirmType != HitConfirmType.Throw
                            && opControlsScript.TestParryStances(hit.hitType))
                        {
                            opControlsScript.GetHitParry(hit, move.totalFrames - move.currentFrame, collisionVectors, this);

                            move.hitConfirmOnParry = true;

                            myPhysicsScript.ResetForces(hit.resetPreviousHorizontal, hit.resetPreviousVertical, hit.resetPreviousSideways);
                            if (hit.applyDifferentSelfBlockForce)
                                myPhysicsScript.AddForce(hit.appliedForceBlock, GetDirection(), true);
                            else
                                myPhysicsScript.AddForce(hit.appliedForce, GetDirection(), true);
                        }
                        // Block
                        else if (opControlsScript.currentSubState != SubStates.Stunned
                            && opControlsScript.currentMove == null
                            && opControlsScript.isBlocking
                            && blockConfirm
                            && !hit.unblockable)
                        {
                            opControlsScript.GetHitBlocking(hit,
                                move.totalFrames - move.currentFrame,
                                collisionVectors,
                                UFE.config.gameplayType != GameplayType._2DFighter,
                                this,
                                move.meterSettings,
                                blockDamageMultiplier,
                                blockStunMultiplier);

                            move.hitConfirmOnBlock = true;

                            if (hit.overrideHitEffectsBlock)
                            {
                                newAnimSpeed = hit.hitEffectsBlock._animationSpeed;
                                freezingTime = hit.hitEffectsBlock._freezingTime;
                            }

                            myPhysicsScript.ResetForces(hit.resetPreviousHorizontal, hit.resetPreviousVertical, hit.resetPreviousSideways);
                            if (hit.applyDifferentSelfBlockForce)
                                myPhysicsScript.AddForce(hit.appliedForceBlock, GetDirection(), true);
                            else
                                myPhysicsScript.AddForce(hit.appliedForce, GetDirection(), true);
                        }
                        // Hit
                        else
                        {
                            opControlsScript.GetHit(hit,
                                move.totalFrames - move.currentFrame,
                                collisionVectors,
                                false,
                                this,
                                move.meterSettings,
                                hitDamageMultiplier,
                                hitStunMultiplier);

                            if (hit.pullSelfIn.position != FPVector.zero)
                            {
                                activePullIn = new PullIn();
                                FPVector newPos = hit.pullSelfIn.position;
                                newPos.x *= -mirror;
                                activePullIn.position = opControlsScript.worldTransform.position + newPos;
                                activePullIn.speed = hit.pullSelfIn.speed;
                                activePullIn._targetDistance = FPVector.Distance(worldTransform.position, activePullIn.position);
                            }

                            move.hitConfirmOnStrike = true;
                            if(harbor)harbor.Strike(move);

                            if (hit.overrideHitEffects)
                            {
                                newAnimSpeed = hit.hitEffects._animationSpeed;
                                freezingTime = hit.hitEffects._freezingTime;
                            }

                            myPhysicsScript.ResetForces(hit.resetPreviousHorizontal, hit.resetPreviousVertical, hit.resetPreviousSideways);
                            if (hit.applyDifferentSelfAirForce && !opControlsScript.Physics.IsGrounded())
                                myPhysicsScript.AddForce(hit.appliedForceAir, GetDirection(), true);
                            else
                                myPhysicsScript.AddForce(hit.appliedForce, GetDirection(), true);
                        }

                        // Test position boundaries
                        if (UFE.config.gameplayType == GameplayType._2DFighter)
                        {
                            if ((opControlsScript.worldTransform.position.x >= UFE.config.selectedStage.position.x + UFE.config.selectedStage.rightBoundary
                                || opControlsScript.worldTransform.position.x <= UFE.config.selectedStage.position.x + UFE.config.selectedStage.leftBoundary)
                                && myPhysicsScript.IsGrounded() && !UFE.config.comboOptions.neverCornerPush && hit.cornerPush)
                            {
                                myPhysicsScript.ResetForces(hit.resetPreviousHorizontalPush, false);
                                myPhysicsScript.AddForce(
                                    new FPVector(hit.pushForce.x, 0, 0), -GetDirection(), true);
                            }
                        }

                        // Apply freezing effect
                        if (opControlsScript.Physics.freeze)
                        {
                            HitPause(newAnimSpeed * .01);
                            UFE.DelaySynchronizedAction(this.HitUnpause, freezingTime);
                        }
                        hit.impactList.Add(opControlsScript);
                    }

                }
            }

            myHitBoxesScript.activeHurtBoxes = activeHurtBoxes;
        }

        public int GetDirection()
        {
#if !UFE_LITE && !UFE_BASIC
            if (UFE.config.gameplayType == GameplayType._3DArena)
                return 1;
            else
                return -mirror;
#else
        return -mirror;
#endif
        }


        // Imediately cancels any move being executed
        public void KillCurrentMove()
        {
            if (currentMove == null) return;
            if(harbor)harbor.EndMove();
            currentMove.currentFrame = 0;
            currentMove.currentTick = 0;

            myHitBoxesScript.activeHurtBoxes = null;
            myHitBoxesScript.blockableArea = null;

            ignoreCollisionMass = false;
            /*if (UFE.config.blockOptions.blockType == BlockType.HoldBack ||
                UFE.config.blockOptions.blockType == BlockType.AutoBlock)
            {
                opControlsScript.CheckBlocking(false);
            }*/

            if (currentMove.disableHeadLook) ToggleHeadLook(true);

            if (mirror == -1)
            {
                if (currentMove.invertRotationLeft) InvertRotation();
                if (currentMove.forceMirrorLeft) ForceMirror(false);
            }
            else if (mirror == 1)
            {
                if (currentMove.invertRotationRight) InvertRotation();
                if (currentMove.forceMirrorRight) ForceMirror(true);
            }

            FixCharacterRotation();

            if (stunTime > 0)
            {
                standUpOverride = currentMove.standUpOptions;
                if (standUpOverride != StandUpOptions.None) currentState = PossibleStates.Down;
            }

            this.SetMove(null);
            ReleaseCam();
        }

        // Release character to be playable again
        public void ReleaseStun(
            IDictionary<InputReferences, InputEvents> previousInputs = null,
            IDictionary<InputReferences, InputEvents> currentInputs = null
        )
        {
            if (currentSubState != SubStates.Stunned && !blockStunned) return;
            if (!isBlocking && leader.comboHits > 1 && UFE.config.comboOptions.comboDisplayMode == ComboDisplayMode.ShowAfterComboExecution)
            {
                UFE.FireAlert(UFE.config.selectedLanguage.combo, opControlsScript);
            }
            currentHit = null;
            currentSubState = SubStates.Resting;
            blockStunned = false;
            stunTime = 0;
            leader.comboHits = 0;
            comboDamage = 0;
            comboHitDamage = 0;
            airJuggleHits = 0;
            consecutiveCrumple = 0;
            isQuickStanding = false;
            isDelayStanding = false;
            staggered = false;

            CheckBlocking(false);
            activePullIn = null;

            standUpOverride = StandUpOptions.None;

            myPhysicsScript.ResetWeight();
            myPhysicsScript.isWallBouncing = false;
            myPhysicsScript.wallBounceTimes = 0;
            myPhysicsScript.overrideStunAnimation = null;
            myPhysicsScript.overrideAirAnimation = false;

            if (!myPhysicsScript.IsGrounded()) isAirRecovering = true;

            if (!isDead) ToggleHeadLook(true);

            if (currentMove == null && myPhysicsScript.IsGrounded())
            {
                if (isDead && currentState == PossibleStates.Stand && !(UFE.config.roundOptions.allowFinishingMove && !UFE.MatchManager.finisherPlayed))
                {
                    currentState = PossibleStates.Down;
                    if (myMoveSetScript.AnimationExists(BasicMoveReference.FallDownFromStanding, 0))
                        myMoveSetScript.PlayBasicMove(BasicMoveReference.FallDownFromStanding, false);
                    else
                        myMoveSetScript.PlayBasicMove(BasicMoveReference.FallDownDefault, false);
                }
                else
                {
                    if (isCrouching)
                        currentState = PossibleStates.Crouch;
                    else
                        currentState = PossibleStates.Stand;
                }
            }

            UFE.FireStunRelease(this);
        }

        private void ReleaseCam()
        {
            if (cameraScript.GetCameraOwner() != gameObject) return;
            if (outroPlayed && UFE.config.roundOptions.freezeCamAfterOutro) return;
            Camera.main.transform.parent = null;

            if (emulatedCam != null)
            {
                UFE.DestroyGameObject(emulatedCam);
            }

            UFE.freezePhysics = false;
            cameraScript.LockCam();

            PausePlayAnimation(false);
            myPhysicsScript.freeze = false;

            foreach (ControlsScript assist in leader.assists)
            {
                assist.PausePlayAnimation(false);
                assist.Physics.freeze = false;
            }

            foreach (ControlsScript assist in opControlsScript.assists)
            {
                assist.PausePlayAnimation(false);
                assist.Physics.freeze = false;
            }

            opControlsScript.PausePlayAnimation(false);
            opControlsScript.Physics.freeze = false;

            if (isAssist)
            {
                leader.PausePlayAnimation(false);
                leader.Physics.freeze = false;
            }
        }

        public bool TestBlockStances(HitType hitType)
        {
            if (UFE.config.blockOptions.blockType == BlockType.None) return false;
            if ((hitType == HitType.MidLeft || hitType == HitType.MidRight | hitType == HitType.Mid || hitType == HitType.MidKnockdown || hitType == HitType.Launcher) && myPhysicsScript.IsGrounded()) return true;
            if ((hitType == HitType.High || hitType == HitType.HighKnockdown) && currentState == PossibleStates.Crouch) return false;
            if ((hitType == HitType.Sweep || hitType == HitType.Low) && currentState != PossibleStates.Crouch) return false;
            if (!UFE.config.blockOptions.allowAirBlock && !myPhysicsScript.IsGrounded()) return false;
            return true;
        }

        public bool TestBlockStances(BlockStateCondition blockCondition)
        {
            if (blockCondition == BlockStateCondition.High && currentState == PossibleStates.Crouch) return false;
            if (blockCondition == BlockStateCondition.Low && currentState != PossibleStates.Crouch) return false;
            return true;
        }

        public bool TestParryStances(HitType hitType)
        {
            if (UFE.config.blockOptions.parryType == ParryType.None) return false;
            if ((hitType == HitType.Mid || hitType == HitType.MidKnockdown || hitType == HitType.Launcher) && myPhysicsScript.IsGrounded()) return true;
            if ((hitType == HitType.High || hitType == HitType.HighKnockdown) && currentState == PossibleStates.Crouch) return false;
            if ((hitType == HitType.Sweep || hitType == HitType.Low) && currentState != PossibleStates.Crouch) return false;
            if (!UFE.config.blockOptions.allowAirParry && !myPhysicsScript.IsGrounded()) return false;
            return true;
        }

        public bool CheckBlockableAreaContact(BlockArea blockableArea, bool invertArea)
        {
            if (blockableArea == null) return false;
            if (blockableArea.blockableAreaType == BlockableAreaType.Distance)
            {
                int opMirrorAdjust = invertArea ? -1 : 1;
                Fix64 frontDistance = blockableArea.position.x + (opMirrorAdjust * blockableArea.frontDistance);
                Fix64 backDistance = blockableArea.position.x + (opMirrorAdjust * -blockableArea.backDistance);

                if (!invertArea)
                {
                    if (worldTransform.position.x > blockableArea.position.x && worldTransform.position.x < frontDistance) return true;
                    if (worldTransform.position.x < blockableArea.position.x && worldTransform.position.x > backDistance) return true;
                }
                else
                {
                    if (worldTransform.position.x < blockableArea.position.x && worldTransform.position.x > frontDistance) return true;
                    if (worldTransform.position.x > blockableArea.position.x && worldTransform.position.x < backDistance) return true;
                }
                return false;
            }
            return CollisionManager.TestCollision(myHitBoxesScript.hitBoxes, blockableArea, mirror > 0, invertArea).Length > 0;
        }


        public void CheckBlocking(bool isColliding)
        {
            if (myPhysicsScript.freeze) return;
            if (myPhysicsScript.isTakingOff) return;
            if (isColliding)
            {
                if (potentialBlock)
                {
                    if (currentMove != null)
                    {
                        potentialBlock = false;
                        return;
                    }

                    if (!isBlocking)
                    {
                        if (currentState == PossibleStates.Crouch)
                        {
                            if (myMoveSetScript.basicMoves.blockingCrouchingPose.animData[0].clip == null)
                                Debug.LogError("Blocking Crouching Pose animation not found! Make sure you have it set on Character -> Basic Moves -> Blocking Crouching Pose");
                            myMoveSetScript.PlayBasicMove(myMoveSetScript.basicMoves.blockingCrouchingPose, false);
                            isBlocking = true;
                        }
                        else if (currentState == PossibleStates.Stand)
                        {
                            if (myMoveSetScript.basicMoves.blockingHighPose.animData[0].clip == null)
                                Debug.LogError("Blocking Standing Pose animation not found! Make sure you have it set on Character -> Basic Moves -> Blocking Standing Pose");
                            myMoveSetScript.PlayBasicMove(myMoveSetScript.basicMoves.blockingHighPose, false);
                            isBlocking = true;
                        }
                        else if (!myPhysicsScript.IsGrounded() && UFE.config.blockOptions.allowAirBlock)
                        {
                            if (myMoveSetScript.basicMoves.blockingAirPose.animData[0].clip == null)
                                Debug.LogError("Blocking Air Pose animation not found! Make sure you have it set on Character -> Basic Moves -> Blocking Air Pose");
                            myMoveSetScript.PlayBasicMove(myMoveSetScript.basicMoves.blockingAirPose, false);
                            isBlocking = true;
                        }
                    }
                }
            }
            else if (!blockStunned && !isHoldingBlockButton)
            {
                isBlocking = false;
            }
        }

        private void HighlightOn(GameObject target, bool flag)
        {
            Renderer[] charRenders = target.GetComponentsInChildren<Renderer>();
            if (flag && !lit)
            {
                lit = true;
                foreach (Renderer charRender in charRenders)
                {
                    charRender.material.shader = Shader.Find("VertexLit");
                    if (charRender.material.HasProperty("_Color")) charRender.material.color = UFE.config.blockOptions.parryColor;
                }
            }
            else if (lit)
            {
                lit = false;
                for (int i = 0; i < charRenders.Length; i++)
                {
                    charRenders[i].material.shader = normalShaders[i];
                    if (charRenders[i].material.HasProperty("_Color")) charRenders[i].material.color = normalColors[i];
                }
            }
        }

        private void HighlightOff()
        {
            HighlightOn(character, false);
        }

        public bool ValidateHit(Hit hit)
        {
            if (leader.comboHits >= UFE.config.comboOptions.maxCombo) return false;
            if (!hit.groundHit && myPhysicsScript.IsGrounded()) return false;
            if (!hit.crouchingHit && currentState == PossibleStates.Crouch) return false;
            if (!hit.airHit && currentState != PossibleStates.Stand && currentState != PossibleStates.Crouch && !myPhysicsScript.IsGrounded()) return false;
            if (!hit.stunHit && currentSubState == SubStates.Stunned) return false;
            if (!hit.downHit && currentState == PossibleStates.Down) return false;
            if (myMoveSetScript != null && !myMoveSetScript.ValidadeBasicMove(hit.opponentConditions, this)) return false;
            if (myMoveSetScript != null && !myMoveSetScript.ValidateMoveStances(hit.opponentConditions, this)) return false;
            if (myMoveSetScript != null && !myMoveSetScript.CheckMeterRequirements(hit.opponentConditions.meterRequirements, this)) return false;

            return true;
        }

        public void GetHitParry(Hit hit, int remainingFrames, FPVector[] location, ControlsScript attacker)
        {
            UFE.FireAlert(UFE.config.selectedLanguage.parry, this);

            BasicMoveInfo currentHitInfo = myMoveSetScript.basicMoves.parryHigh;
            blockStunned = true;
            currentSubState = SubStates.Blocking;

            myHitBoxesScript.isHit = true;

            foreach (MeterAdjustment meterAdjustment in hit.meterAdjustmentsOnParry)
            {
                if (meterAdjustment.targetCharacter == TargetCharacter.Self)
                {
                    attacker.UpdateGauge(meterAdjustment.deltaAdjustment, (int)meterAdjustment.targetGauge);
                }
                else
                {
                    UpdateGauge(meterAdjustment.deltaAdjustment, (int)meterAdjustment.targetGauge);
                }
            }

            if (!UFE.config.blockOptions.easyParry)
            {
                potentialParry = 0;
            }

            if (UFE.config.blockOptions.resetButtonSequence)
            {
                myMoveSetScript.ClearLastButtonSequence();
            }

            if (UFE.config.blockOptions.parryStunType == ParryStunType.Fixed)
            {
                stunTime = (Fix64)UFE.config.blockOptions.parryStunFrames / UFE.config.fps;
            }
            else
            {
                int stunFrames = 0;
                if (hit.hitStunType == HitStunType.FrameAdvantage)
                {
                    stunFrames = hit.frameAdvantageOnBlock + remainingFrames;
                    stunFrames *= UFE.config.blockOptions.parryStunFrames / 100;
                    if (stunFrames < 1) stunFrames = 1;
                    stunTime = (Fix64)stunFrames / UFE.config.fps;
                }
                else if (hit.hitStunType == HitStunType.Frames)
                {
                    stunFrames = (int)hit.hitStunOnBlock;
                    stunFrames = (int)FPMath.Round(stunFrames * UFE.config.blockOptions.parryStunFrames / (Fix64)100);
                    if (stunFrames < 1) stunFrames = 1;
                    stunTime = (Fix64)stunFrames / UFE.config.fps;
                }
                else
                {
                    stunTime = hit.hitStunOnBlock * ((Fix64)UFE.config.blockOptions.parryStunFrames / 100);
                }
            }

            UFE.FireParry(myHitBoxesScript.GetStrokeHitBox(), attacker.currentMove, hit, this);

            // Create hit parry effect
            GameObject particle = UFE.config.blockOptions.parryHitEffects.hitParticle;
            Fix64 killTime = UFE.config.blockOptions.parryHitEffects.killTime;
            AudioClip soundEffect = UFE.config.blockOptions.parryHitEffects.hitSound;
            if (location.Length > 0 && particle != null)
            {
                HitEffectSpawnPoint spawnPoint = UFE.config.blockOptions.parryHitEffects.spawnPoint;
                if (hit.overrideEffectSpawnPoint) spawnPoint = hit.spawnPoint;

                long frames = (long)FPMath.Round(killTime * UFE.config.fps);
                GameObject pTemp = UFE.SpawnGameObject(particle, GetParticleSpawnPoint(spawnPoint, location), Quaternion.identity, frames);
                pTemp.transform.rotation = particle.transform.rotation;

                if (UFE.config.blockOptions.parryHitEffects.mirrorOn2PSide && mirror > 0)
                {
                    pTemp.transform.localEulerAngles = new Vector3(pTemp.transform.localEulerAngles.x, pTemp.transform.localEulerAngles.y + 180, pTemp.transform.localEulerAngles.z);
                }

                //pTemp.transform.localScale = new Vector3(-mirror, 1, 1);
                pTemp.transform.parent = UFE.GameEngine.transform;
            }
            UFE.PlaySound(soundEffect);

            // Shake Options
            shakeCamera = UFE.config.blockOptions.parryHitEffects.shakeCameraOnHit;
            shakeCharacter = UFE.config.blockOptions.parryHitEffects.shakeCharacterOnHit;
            shakeDensity = UFE.config.blockOptions.parryHitEffects._shakeDensity;
            shakeCameraDensity = UFE.config.blockOptions.parryHitEffects._shakeCameraDensity;

            // Update Meters
            UpdateMeters(hit.meterAdjustmentsOnParry, attacker, 1);

            // Get correct animation according to stance
            if (currentState == PossibleStates.Crouch)
            {
                currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.ParryCrouching);
                currentHitInfo = myMoveSetScript.basicMoves.parryCrouching;
                if (!myMoveSetScript.AnimationExists(currentHitAnimation))
                    Debug.LogError("Parry Crouching animation not found! Make sure you have it set on Character -> Basic Moves -> Parry Animations -> Crouching");
            }
            else if (currentState == PossibleStates.Stand)
            {
                HitBox strokeHit = myHitBoxesScript.GetStrokeHitBox();
                if (strokeHit.type == HitBoxType.low && myMoveSetScript.basicMoves.parryLow.animData[0].clip != null)
                {
                    currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.ParryLow);
                    currentHitInfo = myMoveSetScript.basicMoves.parryLow;

                }
                else
                {
                    currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.ParryHigh);
                    currentHitInfo = myMoveSetScript.basicMoves.parryHigh;
                    if (!myMoveSetScript.AnimationExists(currentHitAnimation))
                        Debug.LogError("Parry High animation not found! Make sure you have it set on Character -> Basic Moves -> Parry Animations -> Standing");

                }
            }
            else if (!myPhysicsScript.IsGrounded())
            {
                currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.ParryAir);
                currentHitInfo = myMoveSetScript.basicMoves.parryAir;
                if (!myMoveSetScript.AnimationExists(currentHitAnimation))
                    Debug.LogError("Parry Air animation not found! Make sure you have it set on Character -> Basic Moves -> Parry Animations -> Air");
            }

            myMoveSetScript.PlayBasicMove(currentHitInfo, (int)hit.hitStrength);
            if (currentHitInfo.autoSpeed)
            {
                myMoveSetScript.SetAnimationSpeed(currentHitAnimation, myMoveSetScript.GetAnimationLength(currentHitAnimation) / stunTime);
            }

            // Highlight effect when parry
            if (UFE.config.blockOptions.highlightWhenParry)
            {
                HighlightOn(gameObject, true);
                UFE.DelaySynchronizedAction(this.HighlightOff, 0.2);
            }

            // Freeze screen depending on how strong the hit was
            HitPause(GetHitAnimationSpeed(hit.hitStrength) * .01);
            UFE.DelaySynchronizedAction(this.HitUnpause, GetHitFreezingTime(hit.hitStrength));

            // Reset hit to allow for another hit while the character is still stunned
            Fix64 spaceBetweenHits = 1;
            if (hit.spaceBetweenHits == Sizes.VerySmall)
            {
                spaceBetweenHits = 1.05;
            }
            else if (hit.spaceBetweenHits == Sizes.Small)
            {
                spaceBetweenHits = 1.15;
            }
            else if (hit.spaceBetweenHits == Sizes.Medium)
            {
                spaceBetweenHits = 1.3;
            }
            else if (hit.spaceBetweenHits == Sizes.High)
            {
                spaceBetweenHits = 1.7;
            }
            else if (hit.spaceBetweenHits == Sizes.VeryHigh)
            {
                spaceBetweenHits = 2;
            }

            if (UFE.config.blockOptions.parryHitEffects.autoHitStop)
            {
                UFE.DelaySynchronizedAction(myHitBoxesScript.ResetHit, GetHitFreezingTime(hit.hitStrength) * spaceBetweenHits);
            }
            else
            {
                UFE.DelaySynchronizedAction(myHitBoxesScript.ResetHit, UFE.config.blockOptions.parryHitEffects._hitStop * spaceBetweenHits);
            }

            // Add force to the move
            myPhysicsScript.ResetForces(hit.resetPreviousHorizontalPush, hit.resetPreviousVerticalPush, hit.resetPreviousSidewaysPush);

            if (!UFE.config.blockOptions.ignoreAppliedForceParry)
            {
                if (hit.applyDifferentBlockForce)
                {
                    myPhysicsScript.AddForce(hit.pushForceBlock, opControlsScript.GetDirection(), true);
                }
                else
                {
                    myPhysicsScript.AddForce(hit.pushForce, opControlsScript.GetDirection(), true);
                }
            }
        }

        public void GetHitBlocking(Hit hit, int remainingFrames, FPVector[] location, bool ignoreDirection, ControlsScript attacker, MeterSettings[] gaugeData, Fix64 damageMultiplier, Fix64 hitStunMultiplier)
        {
            // Lose life
            if (hit.GetDamageOnBlock() >= lifeInfo.currentValue)
            {
                GetHit(hit, remainingFrames, location, ignoreDirection, attacker, gaugeData, damageMultiplier, hitStunMultiplier);
                return;
            }

            blockStunned = true;
            currentSubState = SubStates.Blocking;
            myHitBoxesScript.isHit = true;

            int stunFrames = 0;
            BasicMoveInfo currentHitInfo = myMoveSetScript.basicMoves.blockingHighHit;

            if (hit.hitStunType == HitStunType.FrameAdvantage)
            {
                stunFrames = hit.frameAdvantageOnBlock + remainingFrames;
                if (stunFrames < 1) stunFrames = 1;
                stunTime = (Fix64)stunFrames / UFE.config.fps;
            }
            else if (hit.hitStunType == HitStunType.Frames)
            {
                stunFrames = (int)hit.hitStunOnBlock;
                if (stunFrames < 1) stunFrames = 1;
                stunTime = (Fix64)stunFrames / UFE.config.fps;
            }
            else
            {
                stunTime = hit.hitStunOnBlock;
            }
            stunTime *= hitStunMultiplier;

            UFE.FireBlock(myHitBoxesScript.GetStrokeHitBox(), opControlsScript.currentMove, hit, this);

            HitTypeOptions hitEffects = UFE.config.blockOptions.blockHitEffects;
            Fix64 freezingTime = GetHitFreezingTime(hit.hitStrength);
            if (hit.overrideHitEffectsBlock)
            {
                hitEffects = hit.hitEffectsBlock;
                freezingTime = hitEffects._freezingTime;
            }

            // Create hit effect
            GameObject particle = hitEffects.hitParticle;
            Fix64 killTime = hitEffects.killTime;
            AudioClip soundEffect = hitEffects.hitSound;
            if (location.Length > 0 && particle != null)
            {
                HitEffectSpawnPoint spawnPoint = hitEffects.spawnPoint;
                if (hit.overrideEffectSpawnPoint) spawnPoint = hit.spawnPoint;

                long frames = (long)FPMath.Round(killTime * UFE.config.fps);
                GameObject pTemp = UFE.SpawnGameObject(particle, GetParticleSpawnPoint(spawnPoint, location), Quaternion.identity, frames);
                pTemp.transform.rotation = particle.transform.rotation;

                if (hitEffects.mirrorOn2PSide && mirror > 0)
                {
                    pTemp.transform.localEulerAngles = new Vector3(pTemp.transform.localEulerAngles.x, pTemp.transform.localEulerAngles.y + 180, pTemp.transform.localEulerAngles.z);
                }

            }
            UFE.PlaySound(soundEffect);

            // Shake Options
            shakeCamera = hitEffects.shakeCameraOnHit;
            shakeCharacter = hitEffects.shakeCharacterOnHit;
            shakeDensity = hitEffects._shakeDensity;
            shakeCameraDensity = hitEffects._shakeCameraDensity;

            // Update Meters
            UpdateMeters(hit.meterAdjustmentsOnBlock, attacker, damageMultiplier);

            if (currentState == PossibleStates.Crouch)
            {
                currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.BlockingCrouchingHit, GetClipNumber(hit.hitStrength));
                currentHitInfo = myMoveSetScript.basicMoves.blockingCrouchingHit;

                if (!myMoveSetScript.AnimationExists(currentHitAnimation))
                    Debug.LogError("Blocking Crouching Hit animation not found! Make sure you have it set on Character -> Basic Moves -> Blocking Animations");
            }
            else if (currentState == PossibleStates.Stand)
            {
                HitBox strokeHit = myHitBoxesScript.GetStrokeHitBox();
                if (strokeHit.type == HitBoxType.low && myMoveSetScript.basicMoves.blockingLowHit.animData[0].clip != null)
                {
                    currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.BlockingLowHit, GetClipNumber(hit.hitStrength));
                    currentHitInfo = myMoveSetScript.basicMoves.blockingLowHit;

                }
                else
                {
                    currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.BlockingHighHit, GetClipNumber(hit.hitStrength));
                    currentHitInfo = myMoveSetScript.basicMoves.blockingHighHit;
                    if (!myMoveSetScript.AnimationExists(currentHitAnimation))
                        Debug.LogError("Blocking High Hit animation not found! Make sure you have it set on Character -> Basic Moves -> Blocking Animations");

                }

            }
            else if (!myPhysicsScript.IsGrounded())
            {
                currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.BlockingAirHit, GetClipNumber(hit.hitStrength));
                currentHitInfo = myMoveSetScript.basicMoves.blockingAirHit;
                if (!myMoveSetScript.AnimationExists(currentHitAnimation))
                    Debug.LogError("Blocking Air Hit animation not found! Make sure you have it set on Character -> Basic Moves -> Blocking Animations");
            }


            myMoveSetScript.PlayBasicMove(currentHitInfo, (int)hit.hitStrength);
            hitAnimationSpeed = myMoveSetScript.GetAnimationLength(currentHitAnimation) / stunTime;

            if (currentHitInfo.autoSpeed)
            {
                myMoveSetScript.SetAnimationSpeed(currentHitAnimation, hitAnimationSpeed);
            }

            // Freeze screen depending on how strong the hit was
            HitPause(GetHitAnimationSpeed(hit.hitStrength) * .01);
            UFE.DelaySynchronizedAction(this.HitUnpause, freezingTime);

            // Reset hit to allow for another hit while the character is still stunned
            Fix64 spaceBetweenHits = 1;
            if (hit.spaceBetweenHits == Sizes.VerySmall)
            {
                spaceBetweenHits = 1.05;
            }
            else if (hit.spaceBetweenHits == Sizes.Small)
            {
                spaceBetweenHits = 1.15;
            }
            else if (hit.spaceBetweenHits == Sizes.Medium)
            {
                spaceBetweenHits = 1.3;
            }
            else if (hit.spaceBetweenHits == Sizes.High)
            {
                spaceBetweenHits = 1.7;
            }
            else if (hit.spaceBetweenHits == Sizes.VeryHigh)
            {
                spaceBetweenHits = 2;
            }

            if (hitEffects.autoHitStop)
            {
                UFE.DelaySynchronizedAction(myHitBoxesScript.ResetHit, freezingTime * spaceBetweenHits);
            }
            else
            {
                UFE.DelaySynchronizedAction(myHitBoxesScript.ResetHit, hitEffects._hitStop * spaceBetweenHits);
            }

            // Add force to the move
            myPhysicsScript.ResetForces(hit.resetPreviousHorizontalPush, hit.resetPreviousVerticalPush, hit.resetPreviousSidewaysPush);

            if (!UFE.config.blockOptions.ignoreAppliedForceBlock)
            {
                if (hit.applyDifferentBlockForce)
                {
                    myPhysicsScript.AddForce(hit.pushForceBlock, ignoreDirection ? -GetDirection() : opControlsScript.GetDirection());
                }
                else
                {
                    myPhysicsScript.AddForce(hit.pushForce, ignoreDirection ? -GetDirection() : opControlsScript.GetDirection());
                }
            }
        }

        public void GetHit(Hit hit, int remainingFrames, FPVector[] location, bool ignoreDirection, ControlsScript attacker, MeterSettings[] gaugeData, Fix64 damageMultiplier, Fix64 hitStunMultiplier)
        {
            if (staggered)
            {
                staggered = false;
                if (potentialBlock)
                {
                    GetHitBlocking(hit, remainingFrames, location, ignoreDirection, attacker, gaugeData, damageMultiplier, hitStunMultiplier);
                    return;
                }
                else
                {
                    ReleaseStun();
                }
            }
            if (hit.staggerHit) staggered = true;

            // Get what animation should be played depending on the character's state
            bool airHit = false;
            bool armored = false;
            bool isKnockDown = false;
            BasicMoveInfo currentHitInfo;

            currentHit = hit;

            if (!attacker.isAssist) opControlsScript = attacker;

            myHitBoxesScript.isHit = true;

            if (myInfo.headLook.disableOnHit) ToggleHeadLook(false);

            TestRotationOnHit(attacker, hit);

            if (currentMove != null && currentMove.frameLinks.Length > 0)
            {
                foreach (FrameLink frameLink in currentMove.frameLinks)
                {
                    if (currentMove.currentFrame >= frameLink.activeFramesBegins &&
                        currentMove.currentFrame <= frameLink.activeFramesEnds)
                    {
                        if (frameLink.linkType == LinkType.CounterMove)
                        {
                            bool cancelable = false;
                            if (frameLink.counterMoveType == CounterMoveType.SpecificMove)
                            {
                                if (frameLink.counterMoveFilter == currentMove) cancelable = true;
                            }
                            else
                            {
                                HitBox strokeHitBox = myHitBoxesScript.GetStrokeHitBox();
                                if ((frameLink.anyHitStrength || frameLink.hitStrength == hit.hitStrength) &&
                                    (frameLink.anyStrokeHitBox || frameLink.hitBoxType == strokeHitBox.type) &&
                                    (frameLink.anyHitType || frameLink.hitType == hit.hitType))
                                {
                                    cancelable = true;
                                }
                            }

                            if (cancelable && (!harbor || harbor.Counter(hit,attacker)))
                            {
                                frameLink.cancelable = true;
                                if(harbor)harbor.ConfirmCounter(frameLink);
                                if (frameLink.disableHitImpact)
                                {
                                    Fix64 timeLeft = (Fix64)(currentMove.totalFrames - currentMove.currentFrame) / UFE.config.fps;

                                    myHitBoxesScript.ResetHit();
                                    UFE.DelaySynchronizedAction(myHitBoxesScript.ResetHit, timeLeft);
                                    return;
                                }
                            }
                        }
                    }
                }
            }

            // Set position in case of pull enemy in
            if (hit.pullEnemyIn.position != FPVector.zero)
            {
                activePullIn = new PullIn();
                FPVector newPos = hit.pullEnemyIn.position;
                newPos.x *= mirror;
                activePullIn.position = attacker.worldTransform.position + newPos;
                activePullIn.speed = hit.pullEnemyIn.speed;
                activePullIn._targetDistance = FPVector.Distance(worldTransform.position, activePullIn.position);
            }

            if (hit.resetCrumples) consecutiveCrumple = 0;

            if (hit.forceGrounded) myPhysicsScript.ForceGrounded();

            // Obtain animation depending on HitType
            if (myPhysicsScript.IsGrounded())
            {
                if (myPhysicsScript.isTakingOff)
                {
                    UFE.FindAndRemoveDelaySynchronizedAction(myPhysicsScript.Jump);
                    myPhysicsScript.isTakingOff = false;
                }

                if (hit.hitStrength == HitStrengh.Crumple && hit.hitType != HitType.Launcher)
                {
                    if (myMoveSetScript.basicMoves.getHitCrumple.animData[0].clip == null)
                        Debug.LogError("(" + myInfo.characterName + ") Crumple animation not found! Make sure you have it set on Character -> Basic Moves -> Hit Reactions");

                    currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitCrumple);
                    currentHitInfo = myMoveSetScript.basicMoves.getHitCrumple;
                    consecutiveCrumple++;
                }
                else if (hit.hitType == HitType.Launcher)
                {
                    if (myMoveSetScript.basicMoves.getHitAir.animData[0].clip == null)
                        Debug.LogError("(" + myInfo.characterName + ") Air Juggle animation not found! Make sure you have it set on Character -> Basic Moves -> Hit Reactions");

                    currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitAirJuggle);
                    currentHitInfo = myMoveSetScript.basicMoves.getHitAir;

                    airHit = true;
                }
                else if (hit.hitType == HitType.MidRight)
                {
                    if (myMoveSetScript.basicMoves.getHitStandingRight.animData[0].clip == null)
                        Debug.LogError("(" + myInfo.characterName + ") Standing Right Hit animation not found! Make sure you have it set on Character -> Basic Moves -> Hit Reactions");
                    currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitStandingRight, GetClipNumber(hit.hitStrength));
                    currentHitInfo = myMoveSetScript.basicMoves.getHitStandingRight;
                }
                else if (hit.hitType == HitType.MidLeft)
                {
                    if (myMoveSetScript.basicMoves.getHitStandingLeft.animData[0].clip == null)
                        Debug.LogError("(" + myInfo.characterName + ") Standing Left Hit animation not found! Make sure you have it set on Character -> Basic Moves -> Hit Reactions");
                    currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitStandingLeft, GetClipNumber(hit.hitStrength));
                    currentHitInfo = myMoveSetScript.basicMoves.getHitStandingLeft;
                }
                else if (hit.hitType == HitType.KnockBack)
                {
                    if (myMoveSetScript.basicMoves.getHitKnockBack.animData[0].clip == null)
                    {
                        if (myMoveSetScript.basicMoves.getHitAir.animData[0].clip == null)
                            Debug.LogError("(" + myInfo.characterName + ") Air Juggle & Knock Back animations not found! Make sure you have it set on Character -> Basic Moves -> Hit Reactions");

                        currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitAirJuggle);
                        currentHitInfo = myMoveSetScript.basicMoves.getHitAir;
                    }
                    else
                    {
                        currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitKnockBack);
                        currentHitInfo = myMoveSetScript.basicMoves.getHitKnockBack;
                    }

                    airHit = true;
                }
                else if (hit.hitType == HitType.HighKnockdown)
                {
                    if (myMoveSetScript.basicMoves.getHitHighKnockdown.animData[0].clip == null)
                        Debug.LogError("(" + myInfo.characterName + ") Standing High Hit [Knockdown] animation not found! Make sure you have it set on Character -> Basic Moves -> Hit Reactions");

                    currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitStandingHighKnockdown);
                    currentHitInfo = myMoveSetScript.basicMoves.getHitHighKnockdown;

                    isKnockDown = true;
                }
                else if (hit.hitType == HitType.MidKnockdown)
                {
                    if (myMoveSetScript.basicMoves.getHitMidKnockdown.animData[0].clip == null)
                        Debug.LogError("(" + myInfo.characterName + ") Standing Mid Hit [Knockdown] animation not found! Make sure you have it set on Character -> Basic Moves -> Hit Reactions");

                    currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitStandingMidKnockdown);
                    currentHitInfo = myMoveSetScript.basicMoves.getHitMidKnockdown;

                    isKnockDown = true;
                }
                else if (hit.hitType == HitType.Sweep)
                {
                    if (myMoveSetScript.basicMoves.getHitSweep.animData[0].clip == null)
                        Debug.LogError("(" + myInfo.characterName + ") Sweep [Knockdown] animation not found! Make sure you have it set on Character -> Basic Moves -> Hit Reactions");

                    currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitSweep);
                    currentHitInfo = myMoveSetScript.basicMoves.getHitSweep;

                    isKnockDown = true;
                }
                else if (currentState == PossibleStates.Crouch && !hit.forceStand)
                {
                    if (myMoveSetScript.basicMoves.getHitCrouching.animData[0].clip == null)
                        Debug.LogError("(" + myInfo.characterName + ") Crouching Hit animation not found! Make sure you have it set on Character -> Basic Moves -> Hit Reactions");

                    currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitCrouching, GetClipNumber(hit.hitStrength));
                    currentHitInfo = myMoveSetScript.basicMoves.getHitCrouching;

                }
                else
                {
                    HitBox strokeHit = myHitBoxesScript.GetStrokeHitBox();
                    if (strokeHit.type == HitBoxType.low && myMoveSetScript.basicMoves.getHitLow.animData[0].clip != null)
                    {
                        currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitStandingLow, GetClipNumber(hit.hitStrength));
                        currentHitInfo = myMoveSetScript.basicMoves.getHitLow;
                    }
                    else
                    {
                        if (myMoveSetScript.basicMoves.getHitHigh.animData[0].clip == null)
                            Debug.LogError("(" + myInfo.characterName + ") Standing High Hit animation not found! Make sure you have it set on Character -> Basic Moves -> Hit Reactions");

                        currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitStandingHigh, GetClipNumber(hit.hitStrength));
                        currentHitInfo = myMoveSetScript.basicMoves.getHitHigh;

                    }
                }
            }
            else
            {
                if (hit.hitStrength == HitStrengh.Crumple && myMoveSetScript.basicMoves.getHitKnockBack.animData[0].clip != null)
                {
                    currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitKnockBack);
                    currentHitInfo = myMoveSetScript.basicMoves.getHitKnockBack;
                }
                else
                {
                    if (myMoveSetScript.basicMoves.getHitAir.animData[0].clip == null)
                        Debug.LogError("(" + myInfo.characterName + ") Air Juggle animation not found! Make sure you have it set on Character -> Basic Moves -> Hit Reactions");

                    currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitAirJuggle);
                    currentHitInfo = myMoveSetScript.basicMoves.getHitAir;
                }
                airHit = true;
            }

            // Override Hit Animation
            myPhysicsScript.overrideStunAnimation = null;
            if (hit.overrideHitAnimation && (!hit.onlyWhenGrounded || (hit.onlyWhenGrounded && myPhysicsScript.IsGrounded())))
            {
                BasicMoveInfo basicMoveOverride = myMoveSetScript.GetBasicAnimationInfo(hit.newHitAnimation);
                if (basicMoveOverride != null)
                {
                    currentHitAnimation = myMoveSetScript.GetAnimationString(basicMoveOverride.reference);
                    myPhysicsScript.overrideStunAnimation = basicMoveOverride;
                    currentHitInfo = basicMoveOverride;
                }
            }

            // Obtain hit effects
            HitTypeOptions hitEffects = hit.hitEffects;
            if (!hit.overrideHitEffects)
            {
                if (hit.hitStrength == HitStrengh.Weak) hitEffects = UFE.config.hitOptions.weakHit;
                if (hit.hitStrength == HitStrengh.Medium) hitEffects = UFE.config.hitOptions.mediumHit;
                if (hit.hitStrength == HitStrengh.Heavy) hitEffects = UFE.config.hitOptions.heavyHit;
                if (hit.hitStrength == HitStrengh.Crumple) hitEffects = UFE.config.hitOptions.crumpleHit;
                if (hit.hitStrength == HitStrengh.Custom1) hitEffects = UFE.config.hitOptions.customHit1;
                if (hit.hitStrength == HitStrengh.Custom2) hitEffects = UFE.config.hitOptions.customHit2;
                if (hit.hitStrength == HitStrengh.Custom3) hitEffects = UFE.config.hitOptions.customHit3;
                if (hit.hitStrength == HitStrengh.Custom4) hitEffects = UFE.config.hitOptions.customHit4;
                if (hit.hitStrength == HitStrengh.Custom5) hitEffects = UFE.config.hitOptions.customHit5;
                if (hit.hitStrength == HitStrengh.Custom6) hitEffects = UFE.config.hitOptions.customHit6;
            }

            // Cancel current move if any
            if (!hit.armorBreaker && currentMove != null &&
                currentMove.armorOptions.hitsTaken < currentMove.armorOptions.hitAbsorption &&
                currentMove.currentFrame >= currentMove.armorOptions.activeFramesBegin &&
                currentMove.currentFrame <= currentMove.armorOptions.activeFramesEnds)
            {
                armored = true;
                currentMove.armorOptions.hitsTaken++;
                damageMultiplier *= (currentMove.armorOptions.damageAbsorption * .01);
                if (currentMove.armorOptions.overrideHitEffects)
                    hitEffects = currentMove.armorOptions.hitEffects;

                if (currentMove.armorOptions.blockHits)
                {
                    GetHitBlocking(hit, remainingFrames, location, ignoreDirection, attacker, gaugeData, damageMultiplier, hitStunMultiplier);
                    return;
                }

            }
            else if (currentMove != null && !currentMove.hitAnimationOverride)
            {
                if ((UFE.config.counterHitOptions.startUpFrames && currentMove.currentFrameData == CurrentFrameData.StartupFrames) ||
                    (UFE.config.counterHitOptions.activeFrames && currentMove.currentFrameData == CurrentFrameData.ActiveFrames) ||
                    (UFE.config.counterHitOptions.recoveryFrames && currentMove.currentFrameData == CurrentFrameData.RecoveryFrames))
                {
                    UFE.FireAlert(UFE.config.selectedLanguage.counterHit, opControlsScript);
                    damageMultiplier *= UFE.config.counterHitOptions._damageMultiplier;
                    hitStunMultiplier *= UFE.config.counterHitOptions._hitStunMultiplier;
                }

                // Run another hit check for possible trades
                if (!opControlsScript.HitBoxes.isHit)
                    CheckHits(currentMove, opControlsScript);

                foreach (ControlsScript assist in opControlsScript.assists)
                    if (!assist.HitBoxes.isHit) CheckHits(currentMove, assist);

                storedMove = null;
                KillCurrentMove();
            }

            // Create hit effect
            if (location.Length > 0 && hitEffects.hitParticle != null)
            {
                HitEffectSpawnPoint spawnPoint = hitEffects.spawnPoint;
                if (hit.overrideEffectSpawnPoint) spawnPoint = hit.spawnPoint;
                Vector3 newLocation = GetParticleSpawnPoint(spawnPoint, location);

                long frames = Mathf.RoundToInt(hitEffects.killTime * UFE.config.fps);
                string uniqueId = hitEffects.hitParticle.name + playerNum.ToString() + UFE.currentFrame;
                // Keep the impact flash behind ShuangPai's wrist drums, along the
                // same sight line. This changes only the rendered hit particle.
                if (attacker.harbor && attacker.harbor.slot == 5)
                {
                    Camera view = Camera.main;
                    if (view)
                    {
                        Vector3 ray = view.orthographic ? view.transform.forward : (newLocation - view.transform.position).normalized;
                        newLocation += ray * 1.55f;
                    }
                }
                GameObject pTemp = UFE.SpawnGameObject(hitEffects.hitParticle, newLocation, Quaternion.identity, frames, false, uniqueId);
                if (hitEffects.sticky) pTemp.transform.parent = transform;

                if (hitEffects.mirrorOn2PSide && mirror > 0)
                {
                    pTemp.transform.localEulerAngles = new Vector3(pTemp.transform.localEulerAngles.x, pTemp.transform.localEulerAngles.y + 180, pTemp.transform.localEulerAngles.z);
                }
            }

            // Set the Sort Order for each character
            if (UFE.config.sortCharacterOnHit)
            {
                if (myInfo.animationType == AnimationType.Mecanim2D && mySpriteRenderer != null)
                {
                    mySpriteRenderer.sortingOrder = UFE.config.backgroundSortLayer;
                }

                if (attacker.myInfo.animationType == AnimationType.Mecanim2D && attacker.mySpriteRenderer != null)
                {
                    attacker.mySpriteRenderer.sortingOrder = UFE.config.foregroundSortLayer;
                }
            }

            // Play sound
            UFE.PlaySound(hitEffects.hitSound);

            // Shake Options
            shakeCamera = hitEffects.shakeCameraOnHit;
            shakeCharacter = hitEffects.shakeCharacterOnHit;
            shakeDensity = hitEffects._shakeDensity;
            shakeCameraDensity = hitEffects._shakeCameraDensity;

            // Update Meters
            if (!armored)
            {
                Fix64 damage = UpdateMeters(hit.meterAdjustmentsOnHit, attacker, damageMultiplier, true);
                comboHitDamage = damage;
                comboDamage += damage;
                leader.comboHits++;
            }
            else
            {
                UpdateMeters(hit.meterAdjustmentsOnArmoredHit, attacker, damageMultiplier, true);
            }

            if (leader.comboHits > 1 && UFE.config.comboOptions.comboDisplayMode == ComboDisplayMode.ShowDuringComboExecution)
            {
                UFE.FireAlert(UFE.config.selectedLanguage.combo, opControlsScript);
            }

            // Reset hit to allow for another hit while the character is still stunned
            Fix64 spaceBetweenHits = 1;
            if (hit.spaceBetweenHits == Sizes.VerySmall)
            {
                spaceBetweenHits = 1.05;
            }
            else if (hit.spaceBetweenHits == Sizes.Small)
            {
                spaceBetweenHits = 1.15;
            }
            else if (hit.spaceBetweenHits == Sizes.Medium)
            {
                spaceBetweenHits = 1.3;
            }
            else if (hit.spaceBetweenHits == Sizes.High)
            {
                spaceBetweenHits = 1.6;
            }
            else if (hit.spaceBetweenHits == Sizes.VeryHigh)
            {
                spaceBetweenHits = 2;
            }
            // Add hit counter in case of limiting hits during continuous hits
            hit.hitCounter++;

            if (hitEffects.autoHitStop)
            {
                UFE.DelaySynchronizedAction(myHitBoxesScript.ResetHit, hitEffects._freezingTime * spaceBetweenHits);
            }
            else
            {
                UFE.DelaySynchronizedAction(myHitBoxesScript.ResetHit, hitEffects._hitStop * spaceBetweenHits);
            }

            // Override Camera Speed
            if (hit.overrideCameraSpeed)
            {
                cameraScript.OverrideSpeed((float)hit.newMovementSpeed, (float)hit.newRotationSpeed);
                UFE.DelaySynchronizedAction(cameraScript.RestoreSpeed, hit.cameraSpeedDuration);
            }

            // Stun
            int stunFrames = 0;
            if ((currentMove == null || !currentMove.hitAnimationOverride) && (!armored || isDead))
            {
                // Hit stun deterioration (the longer the combo gets, the harder it is to combo)
                currentSubState = SubStates.Stunned;
                if (hit.hitStunType == HitStunType.FrameAdvantage)
                {
                    stunFrames = hit.frameAdvantageOnHit + remainingFrames;
                    if (stunFrames < 1) stunFrames = 1;
                    if (stunFrames < UFE.config.comboOptions._minHitStun) stunFrames = UFE.config.comboOptions._minHitStun;
                    stunTime = (Fix64)stunFrames / UFE.config.fps;
                }
                else if (hit.hitStunType == HitStunType.Frames)
                {
                    stunFrames = (int)hit.hitStunOnHit;
                    if (stunFrames < 1) stunFrames = 1;
                    if (stunFrames < UFE.config.comboOptions._minHitStun) stunFrames = UFE.config.comboOptions._minHitStun;
                    stunTime = (Fix64)stunFrames / UFE.config.fps;
                }
                else
                {
                    stunFrames = (int)FPMath.Round(hit.hitStunOnHit * UFE.config.fps);
                    stunTime = hit.hitStunOnHit;
                }

                if (!hit.resetPreviousHitStun && leader.comboHits > 1)
                {
                    if (UFE.config.comboOptions.hitStunDeterioration == Sizes.VerySmall)
                    {
                        stunTime -= (Fix64)leader.comboHits * .005;
                    }
                    else if (UFE.config.comboOptions.hitStunDeterioration == Sizes.Small)
                    {
                        stunTime -= (Fix64)leader.comboHits * .01;
                    }
                    else if (UFE.config.comboOptions.hitStunDeterioration == Sizes.Medium)
                    {
                        stunTime -= (Fix64)leader.comboHits * .02;
                    }
                    else if (UFE.config.comboOptions.hitStunDeterioration == Sizes.High)
                    {
                        stunTime -= (Fix64)leader.comboHits * .03;
                    }
                    else if (UFE.config.comboOptions.hitStunDeterioration == Sizes.VeryHigh)
                    {
                        stunTime -= (Fix64)leader.comboHits * .045;
                    }
                }
                stunTime *= hitStunMultiplier;

                FPVector pushForce = new FPVector();
                if (!myPhysicsScript.IsGrounded() && hit.applyDifferentAirForce)
                {
                    pushForce.x = hit.pushForceAir.x;
                    pushForce.y = hit.pushForceAir.y;
                }
                else
                {
                    pushForce.x = hit.pushForce.x;
                    pushForce.y = hit.pushForce.y;
                }

                if (consecutiveCrumple > UFE.config.comboOptions.maxConsecutiveCrumple)
                {
                    isKnockDown = true;
                    airHit = true;
                    pushForce.y = 1;
                }

                if (hit.overrideAirRecoveryType)
                {
                    airRecoveryType = hit.newAirRecoveryType;
                }
                else
                {
                    airRecoveryType = UFE.config.comboOptions.airRecoveryType;
                }

                // Add force to the move		
                // Air juggle deterioration (the longer the combo, the harder it is to push the opponent higher)
                if (pushForce.y > 0 || (isDead && !isKnockDown && UFE.config.roundOptions.addMinJuggleForceOnLastHit))
                {
                    if (UFE.config.comboOptions.airJuggleDeteriorationType == AirJuggleDeteriorationType.ComboHits)
                    {
                        airJuggleHits = leader.comboHits - 1;
                    }
                    if (UFE.config.comboOptions.airJuggleDeterioration == Sizes.VerySmall)
                    {
                        pushForce.y -= pushForce.y * airJuggleHits * .02;
                    }
                    else if (UFE.config.comboOptions.airJuggleDeterioration == Sizes.Small)
                    {
                        pushForce.y -= pushForce.y * airJuggleHits * .04;
                    }
                    else if (UFE.config.comboOptions.airJuggleDeterioration == Sizes.Medium)
                    {
                        pushForce.y -= pushForce.y * airJuggleHits * .1;
                    }
                    else if (UFE.config.comboOptions.airJuggleDeterioration == Sizes.High)
                    {
                        pushForce.y -= pushForce.y * airJuggleHits * .3;
                    }
                    else if (UFE.config.comboOptions.airJuggleDeterioration == Sizes.VeryHigh)
                    {
                        pushForce.y -= pushForce.y * airJuggleHits * .4;
                    }
                    if (pushForce.y < UFE.config.comboOptions._minPushForce) pushForce.y = UFE.config.comboOptions._minPushForce;
                    airJuggleHits++;
                }

                // Force a standard weight so the same air combo works on all characters
                if (UFE.config.comboOptions.fixJuggleWeight)
                {
                    myPhysicsScript.ApplyNewWeight(UFE.config.comboOptions._juggleWeight);
                }
                if (hit.overrideJuggleWeight)
                {
                    myPhysicsScript.ApplyNewWeight(hit.newJuggleWeight);
                }

                // Restand the opponent (or juggle) if its an OTG
                if (currentState == PossibleStates.Down)
                {
                    if (pushForce.y > 0)
                    {
                        currentState = PossibleStates.NeutralJump;
                    }
                    else
                    {
                        currentState = PossibleStates.Stand;
                    }
                }


                if (airHit && airRecoveryType == AirRecoveryType.CantMove && hit.instantAirRecovery)
                    stunTime = UFE.fixedDeltaTime;

                if (isDead)
                {
                    if (dizzyTime > 0)
                    {
                        dizzyTime = 0;
                        UFE.FindAndRemoveDelaySynchronizedAction(UFE.MatchManager.FinisherTimeOut);
                    }
                }

                if (isKnockDown || hit.forceKnockdown)
                {
                    // Force down state if hit type is a knockdown
                    currentState = PossibleStates.Down;
                }

                if ((airHit || (!myPhysicsScript.IsGrounded() && airRecoveryType == AirRecoveryType.DontRecover)) && pushForce.y > 0)
                {
                    if (myMoveSetScript.basicMoves.getHitAir.animData[0].clip == null)
                        Debug.LogError("Get Hit Air animation not found! Make sure you have it set on Character -> Basic Moves -> Get Hit Air");

                    myPhysicsScript.ResetForces(hit.resetPreviousHorizontalPush, hit.resetPreviousVerticalPush, hit.resetPreviousSidewaysPush);
                    myPhysicsScript.AddForce(pushForce, ignoreDirection || target == null ? -GetDirection() : attacker.GetDirection());

                    if (myMoveSetScript.basicMoves.getHitKnockBack.animData[0].clip != null &&
                        pushForce.x > UFE.config.comboOptions._knockBackMinForce)
                    {
                        currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitKnockBack, 0);
                        currentHitInfo = myMoveSetScript.basicMoves.getHitKnockBack;
                    }
                    else
                    {
                        currentHitAnimation = myMoveSetScript.GetAnimationString(BasicMoveReference.HitAirJuggle, 0);
                        currentHitInfo = myMoveSetScript.basicMoves.getHitAir;
                    }

                    if (hit.overrideHitAnimationBlend)
                    {
                        myMoveSetScript.PlayBasicMove(currentHitInfo, GetClipNumber(hit.hitStrength), hit.newHitBlendingIn, hit.resetHitAnimations);
                    }
                    else
                    {
                        myMoveSetScript.PlayBasicMove(currentHitInfo, GetClipNumber(hit.hitStrength), hit.resetHitAnimations);
                    }

                    if (currentHitInfo.autoSpeed)
                    {
                        // if the hit was in the air, calculate the time it will take for the character to hit the ground
                        Fix64 airTime = myPhysicsScript.GetPossibleAirTime(pushForce.y);

                        if (myMoveSetScript.basicMoves.fallingFromAirHit.animData[0].clip == null) airTime *= 2;

                        if (stunTime > airTime || airRecoveryType == AirRecoveryType.DontRecover)
                        {
                            stunTime = airTime;
                        }

                        myMoveSetScript.SetAnimationNormalizedSpeed(currentHitAnimation, myMoveSetScript.GetAnimationLength(currentHitAnimation) / stunTime);
                    }
                }
                else
                {
                    hitAnimationSpeed = 0;

                    if (hit.hitType == HitType.HighKnockdown)
                    {
                        ApplyKnockdownForces(UFE.config.knockDownOptions.high, attacker);
                        myPhysicsScript.overrideAirAnimation = true;
                        airRecoveryType = AirRecoveryType.DontRecover;
                        if (!hit.customStunValues) stunTime =
                            UFE.config.knockDownOptions.high._knockedOutTime + UFE.config.knockDownOptions.high._standUpTime;

                    }
                    else if (hit.hitType == HitType.MidKnockdown)
                    {
                        ApplyKnockdownForces(UFE.config.knockDownOptions.highLow, attacker);
                        myPhysicsScript.overrideAirAnimation = true;
                        airRecoveryType = AirRecoveryType.DontRecover;
                        if (!hit.customStunValues) stunTime =
                            UFE.config.knockDownOptions.highLow._knockedOutTime + UFE.config.knockDownOptions.highLow._standUpTime;

                    }
                    else if (hit.hitType == HitType.Sweep)
                    {
                        ApplyKnockdownForces(UFE.config.knockDownOptions.sweep, attacker);
                        myPhysicsScript.overrideAirAnimation = true;
                        airRecoveryType = AirRecoveryType.DontRecover;
                        if (!hit.customStunValues) stunTime =
                            UFE.config.knockDownOptions.sweep._knockedOutTime + UFE.config.knockDownOptions.sweep._standUpTime;

                    }

                    hitAnimationSpeed = myMoveSetScript.GetAnimationLength(currentHitAnimation) / stunTime;
                    if (hit.hitStrength == HitStrengh.Crumple)
                    {
                        stunTime += UFE.config.knockDownOptions.crumple._knockedOutTime;
                    }

                    if (!myPhysicsScript.overrideAirAnimation)
                    {
                        myPhysicsScript.ResetForces(hit.resetPreviousHorizontalPush, hit.resetPreviousVerticalPush, hit.resetPreviousSidewaysPush);
                        myPhysicsScript.AddForce(pushForce, ignoreDirection || target == null ? -GetDirection() : attacker.GetDirection());
                    }

                    if (hit.overrideHitAnimationBlend)
                    {
                        myMoveSetScript.PlayBasicMove(currentHitInfo, GetClipNumber(hit.hitStrength), hit.newHitBlendingIn, hit.resetHitAnimations);
                    }
                    else
                    {
                        myMoveSetScript.PlayBasicMove(currentHitInfo, GetClipNumber(hit.hitStrength), hit.resetHitAnimations);
                    }

                    if (currentHitInfo.autoSpeed && hitAnimationSpeed > 0)
                    {
                        myMoveSetScript.SetAnimationSpeed(currentHitAnimation, hitAnimationSpeed);
                    }
                }
            }

            // Freeze screen depending on how strong the hit was
            HitPause(GetHitAnimationSpeed(hit.hitStrength) * .01);
            UFE.DelaySynchronizedAction(this.HitUnpause, hitEffects._freezingTime);


            // Cast First Hit if true
            if (!firstHit && !opControlsScript.firstHit)
            {
                opControlsScript.firstHit = true;
                UFE.FireAlert(UFE.config.selectedLanguage.firstHit, opControlsScript);
                UFE.FireFirstHit(myHitBoxesScript.GetStrokeHitBox(), attacker.currentMove, hit, attacker);
            }
            UFE.FireHit(myHitBoxesScript.GetStrokeHitBox(), attacker.currentMove, hit, attacker);


            // Override Text Alert
            if (hit.showTextAlert && (!hit.inhibitInCombos || (hit.inhibitInCombos && leader.comboHits <= 1)))
            {
                UFE.FireAlert(hit.newTextAlert, opControlsScript);
            }
        }

        public void TestRotationOnHit(ControlsScript attacker, Hit hit, bool overrideConditions = false)
        {
            if (UFE.config.gameplayType != GameplayType._2DFighter &&
                (overrideConditions || UFE.config.characterRotationOptions.fixRotationWhenStunned || UFE.config.characterRotationOptions.fixRotationOnHit || hit.fixRotation))
                LookAtTarget(attacker, false);

            if (UFE.config.gameplayType == GameplayType._2DFighter &&
                (overrideConditions || UFE.config.characterRotationOptions.fixRotationOnHit || hit.fixRotation))
                TestCharacterRotation();
        }

        private Vector3 GetParticleSpawnPoint(HitEffectSpawnPoint spawnPoint, FPVector[] locations)
        {
            if (spawnPoint == HitEffectSpawnPoint.StrikingHurtBox)
            {
                return locations[0].ToVector();
            }
            else if (spawnPoint == HitEffectSpawnPoint.StrokeHitBox)
            {
                return locations[1].ToVector();
            }
            else
            {
                return locations[2].ToVector();
            }
        }

        private void ApplyKnockdownForces(SubKnockdownOptions knockdownOptions, ControlsScript attacker)
        {
            myPhysicsScript.ResetForces(true, true);
            myPhysicsScript.AddForce(knockdownOptions._predefinedPushForce, attacker.GetDirection());
        }

        public void ToggleHeadLook(bool flag)
        {
            if (headLookScript != null && myInfo.headLook.enabled) headLookScript.enabled = flag;
        }

        // Pause animations and physics to create a sense of impact
        public void HitPause()
        {
            HitPause(0);
        }

        public void HitPause(Fix64 animSpeed)
        {
            //if (shakeCamera) Camera.main.transform.position += Vector3.forward / 2;
            myPhysicsScript.freeze = true;

            PausePlayAnimation(true, animSpeed);
        }

        // Unpauses the pause
        public void HitUnpause()
        {
            if (cameraScript.cinematicFreeze) return;
            myPhysicsScript.freeze = false;

            PausePlayAnimation(false);
        }

        // Method to pause animations and return them to their prior speed accordly
        public void PausePlayAnimation(bool pause)
        {
            PausePlayAnimation(pause, 0);
        }

        private void PausePlayAnimation(bool pause, Fix64 animSpeed)
        {
            if (animSpeed < 0) animSpeed = 0;
            if (pause)
            {
                myMoveSetScript.SetAnimationSpeed(myMoveSetScript.GetAnimationSpeed() * animSpeed);
            }
            else
            {
                myMoveSetScript.RestoreAnimationSpeed();
            }
        }

        #region Meter Management
        private void UpdateMeterInfo(MeterInfo meterInfo)
        {
            // Update Default State
            if (meterInfo.meterState != MeterStates.Normal && !meterInfo.InhibitUpdate())
            {
                meterInfo.secondsPlayed += UFE.fixedDeltaTime;

                if (meterInfo.secondsPlayed >= meterInfo.actionDelay)
                {
                    switch (meterInfo.meterState)
                    {
                        case MeterStates.Refill:
                            meterInfo.secondsPlayed = 0;
                            meterInfo.currentValue = meterInfo.maxValue;
                            break;

                        case MeterStates.Drain:
                        case MeterStates.Fill:
                            Fix64 newFlowSpeed = meterInfo.meterState == MeterStates.Drain ? -meterInfo.flowSpeed : meterInfo.flowSpeed;
                            meterInfo.currentValue += newFlowSpeed * UFE.fixedDeltaTime;
                            break;

                        case MeterStates.Infinite:
                            meterInfo.currentValue = meterInfo.maxValue;
                            break;
                    }
                }
            }

            // Update Meter Statuses
            foreach (MeterStatus meterStatus in meterInfo.meterStatuses)
            {
                meterStatus.secondsPlayed += UFE.fixedDeltaTime;

                if (meterStatus.secondsPlayed >= meterStatus.actionDelay)
                {
                    meterStatus.flowTimer += UFE.fixedDeltaTime;

                    Fix64 flowSpeed = meterStatus.totalFlow / meterStatus.flowDuration;
                    flowSpeed *= meterStatus.meterFlowDirection == MeterFlowDirection.Drain ? -1 : 1;

                    if (meterStatus.flowTimer < meterStatus.flowDuration)
                    {
                        meterInfo.currentValue += flowSpeed * UFE.fixedDeltaTime;
                    }
                    else
                    {
                        meterStatus.flowTimer = meterStatus.flowDuration;

                        if (meterStatus.castMoveOnCompletion != null)
                        {
                            CastMove(meterStatus.castMoveOnCompletion);
                        }

                        if (meterStatus.castStanceOnCompletion)
                        {
                            myMoveSetScript.ChangeMoveStances(meterStatus.newStanceOnCompletion);
                        }

                        if (meterInfo is GaugeInfo)
                        {
                            if (meterStatus.meterFlowDirection == MeterFlowDirection.Drain)
                                UFE.FireGaugeDrained((int)(meterInfo as GaugeInfo).gaugeId, this);
                            else if (meterStatus.meterFlowDirection == MeterFlowDirection.Fill)
                                UFE.FireFilledDrained((int)(meterInfo as GaugeInfo).gaugeId, this);
                        }

                        meterStatus.completed = true;
                    }
                }
            }
            if (meterInfo.meterStatuses.Length > 0)
            {
                List<MeterStatus> meterStatusesList = new List<MeterStatus>(meterInfo.meterStatuses);
                meterStatusesList.RemoveAll(m => m.completed);
                meterInfo.meterStatuses = meterStatusesList.ToArray();
            }

            // Clamp the value
            meterInfo.currentValue = FPMath.Clamp(meterInfo.currentValue,
                meterInfo.maxValue * (meterInfo.minPercentage / 100),
                meterInfo.maxValue * (meterInfo.maxPercentage / 100));
        }

        private Fix64 UpdateMeters(MeterAdjustment[] meterAdjustments, ControlsScript caster, Fix64 damageMultiplier, bool isHit = false)
        {
            // Meter Adjustments
            Fix64 damage = 0;
            foreach (MeterAdjustment meterAdjustment in meterAdjustments)
            {
                ControlsScript target = meterAdjustment.targetCharacter == TargetCharacter.Opponent ? caster.opControlsScript : caster;

                if (meterAdjustment.targetMeter == TargetMeter.Gauge)
                {
                    if (meterAdjustment.clearPreviousStatuses)
                    {
                        ResetMeterStatus(GetGaugeInfo((int)meterAdjustment.targetGauge));
                    }

                    if (meterAdjustment.meterStatus.meterFlowDirection != MeterFlowDirection.None)
                    {
                        foreach (GaugeInfo gaugeInfo in target.gaugeInfos)
                        {
                            if (gaugeInfo.gaugeId == meterAdjustment.targetGauge && !gaugeInfo.InhibitUpdate())
                            {
                                gaugeInfo.meterStatuses = AddMeterStatus(meterAdjustment.meterStatus, gaugeInfo.meterStatuses);
                            }
                        }
                    }

                    target.UpdateGauge(meterAdjustment.deltaAdjustment, (int)meterAdjustment.targetGauge);
                }
                else
                {
                    if (meterAdjustment.clearPreviousStatuses)
                    {
                        MeterFlowDirection meterFlowDirection = meterAdjustment.lifeAdjustmentType == LifeAdjustmentType.Heal ? MeterFlowDirection.Fill : MeterFlowDirection.Drain;
                        ResetMeterStatus(lifeInfo, meterFlowDirection);
                    }

                    if (meterAdjustment.meterStatus.meterFlowDirection != MeterFlowDirection.None && !lifeInfo.InhibitUpdate())
                    {
                        lifeInfo.meterStatuses = AddMeterStatus(meterAdjustment.meterStatus, lifeInfo.meterStatuses);
                    }

                    if (meterAdjustment.lifeAdjustmentType == LifeAdjustmentType.Heal)
                    {
                        target.HealMe(meterAdjustment.deltaAdjustment);
                    }
                    else
                    {
                        Fix64 dmgTemp = meterAdjustment.deltaAdjustment;
                        dmgTemp *= damageMultiplier;
                        dmgTemp *= target.myPhysicsScript.currentPhysicsData._damageTakenMultiplier;

                        // Convert to percentage in case of DamageType
                        if (meterAdjustment.deltaValueType == DeltaValueType.Percentage) dmgTemp = target.myInfo.lifePoints * (dmgTemp / 100);

                        if (isHit)
                        {
                            // Damage deterioration
                            if (meterAdjustment.damageScaling)
                            {
                                if (UFE.config.comboOptions.damageDeterioration == Sizes.VerySmall)
                                {
                                    dmgTemp -= dmgTemp * ((Fix64)target.leader.comboHits * .01);
                                }
                                else if (UFE.config.comboOptions.damageDeterioration == Sizes.Small)
                                {
                                    dmgTemp -= dmgTemp * ((Fix64)target.leader.comboHits * .03);
                                }
                                else if (UFE.config.comboOptions.damageDeterioration == Sizes.Medium)
                                {
                                    dmgTemp -= dmgTemp * ((Fix64)target.leader.comboHits * .05);
                                }
                                else if (UFE.config.comboOptions.damageDeterioration == Sizes.High)
                                {
                                    dmgTemp -= dmgTemp * ((Fix64)target.leader.comboHits * .07);
                                }
                                else if (UFE.config.comboOptions.damageDeterioration == Sizes.VeryHigh)
                                {
                                    dmgTemp -= dmgTemp * ((Fix64)target.leader.comboHits * .09);
                                }
                            }

                            if (dmgTemp < meterAdjustment.minDamage) dmgTemp = meterAdjustment.minDamage;
                        }

                        // Lose life
                        isDead = target.DamageMe(dmgTemp, meterAdjustment.doesntKill);

                        if (target == this) damage += dmgTemp;
                    }
                }
            }

            return damage;
        }

        private MeterStatus[] AddMeterStatus(MeterStatus meterStatus, MeterStatus[] meterStatuses)
        {
            bool addNewStatus = true;
            if (!meterStatus.stack)
            {
                foreach (MeterStatus status in meterStatuses)
                {
                    if (status.meterFlowDirection == meterStatus.meterFlowDirection)
                    {
                        addNewStatus = false;
                        status.flowDuration += meterStatus.flowDuration;
                        status.totalFlow += meterStatus.totalFlow;
                        break;
                    }
                }
            }

            if (addNewStatus)
            {
                List<MeterStatus> statusList = new List<MeterStatus>(meterStatuses) { meterStatus };
                meterStatuses = statusList.ToArray();
            }

            return meterStatuses;
        }

        public Fix64 GetLifePoints()
        {
            return lifeInfo.currentValue;
        }

        public Fix64 GetGaugeValue(int gaugeId, bool max = false)
        {
            foreach (GaugeInfo meterSetting in gaugeInfos)
            {
                if (meterSetting.gaugeId == (GaugeId)gaugeId)
                {
                    if (max)
                    {
                        return meterSetting.maxValue;
                    }
                    else
                    {
                        return meterSetting.currentValue;
                    }
                }
            }

            return 0;
        }

        public GaugeInfo GetGaugeInfo(int gaugeId)
        {
            foreach (GaugeInfo gaugeInfo in gaugeInfos)
            {
                if (gaugeInfo.gaugeId == (GaugeId)gaugeId)
                {
                    return gaugeInfo;
                }
            }

            return null;
        }

        public void UpdateGauge(Fix64 adjustment, int targetGauge)
        {
            MeterInfo gaugeInfo = GetGaugeInfo(targetGauge);
            if (UFE.MatchManager.matchState != MatchState.Fight && UFE.config.roundOptions.inhibitGaugeGain) return;
            if (gaugeInfo == null || gaugeInfo.InhibitUpdate()) return;

            if (myPhysicsScript.currentPhysicsData.gaugeModifiers.Length > 0)
            {
                foreach (GaugeModifier gaugeModifier in myPhysicsScript.currentPhysicsData.gaugeModifiers)
                {
                    if ((int)gaugeModifier.gaugeId == targetGauge)
                    {
                        if (adjustment > 0)
                        {
                            adjustment *= gaugeModifier._moveGaugeGainMultiplier / 100;
                        }
                        else if (adjustment < 0)
                        {
                            adjustment *= gaugeModifier._moveGaugeLossMultiplier / 100;
                        }
                        break;
                    }
                }
            }

            gaugeInfo.currentValue += adjustment;

            // Clamp min/max value
            gaugeInfo.currentValue = FPMath.Clamp(gaugeInfo.currentValue,
                gaugeInfo.maxValue * (gaugeInfo.minPercentage / 100),
                gaugeInfo.maxValue * (gaugeInfo.maxPercentage / 100));

            // Reset action delay timer
            gaugeInfo.ResetActionDelay();

            UFE.FireGaugeChange(targetGauge, gaugeInfo.currentValue, this);
        }

        private void ResetMeterStatus(MeterInfo meterInfo, MeterFlowDirection meterFlowDirection = MeterFlowDirection.None)
        {
            meterInfo.secondsPlayed = 0;
            if (meterFlowDirection != MeterFlowDirection.None)
            {
                meterInfo.meterStatuses = meterInfo.meterStatuses.Where(m => m.meterFlowDirection != meterFlowDirection).ToArray();
            }
            else
            {
                meterInfo.meterStatuses = new MeterStatus[0];
            }
        }

        public void ResetAllGaugeStatus()
        {
            foreach (GaugeInfo meterSettings in gaugeInfos)
            {
                if (meterSettings.resetEveryRound &&
                    (!meterSettings.resetOnlyIfActiveGOT || meterSettings.meterStatuses.Length > 0))
                {
                    meterSettings.currentValue = FPMath.Clamp(meterSettings.initialValue,
                        meterSettings.maxValue * (meterSettings.minPercentage / 100),
                        meterSettings.maxValue * (meterSettings.maxPercentage / 100));
                }
                ResetMeterStatus(meterSettings);
            }
        }

        public bool DamageMe(Fix64 damage, bool doesntKill)
        {
            if (doesntKill && damage >= lifeInfo.currentValue) damage = lifeInfo.currentValue - 1;
            return DamageMe(damage);
        }

        private bool DamageMe(Fix64 damageValue)
        {
            if (lifeInfo.currentValue <= 0) return true;
            if (UFE.GetTimer() <= 0 && UFE.config.roundOptions.hasTimer) return true;
            if (lifeInfo.InhibitUpdate()) return false;

            lifeInfo.currentValue -= damageValue;
            if (lifeInfo.currentValue < 0) lifeInfo.currentValue = 0;

            // Clamp min/max value
            lifeInfo.currentValue = FPMath.Clamp(lifeInfo.currentValue,
                lifeInfo.maxValue * (lifeInfo.minPercentage / 100),
                lifeInfo.maxValue * (lifeInfo.maxPercentage / 100));

            // Reset action delay timer
            lifeInfo.ResetActionDelay();

            UFE.FireLifePoints(lifeInfo.currentValue, this);

            if (lifeInfo.currentValue == 0) return true;

            return false;
        }

        private void HealMe(Fix64 healValue)
        {
            if (UFE.GetTimer() <= 0 && UFE.config.roundOptions.hasTimer) return;
            if (lifeInfo.InhibitUpdate()) return;

            lifeInfo.currentValue += healValue;

            // Clamp min/max value
            lifeInfo.currentValue = FPMath.Clamp(lifeInfo.currentValue,
                lifeInfo.maxValue * (lifeInfo.minPercentage / 100),
                lifeInfo.maxValue * (lifeInfo.maxPercentage / 100));

            // Reset action delay timer
            lifeInfo.ResetActionDelay();

            UFE.FireLifePoints(lifeInfo.currentValue, this);
        }
        #endregion


        /// <summary>
        /// Sets Character Move to Outro Animation.
        /// </summary>
        /// <param name="option"> 1 = game outro, 2 = round outro, 3 = time out outro.</param>
        public void SetMoveToOutro(int option = 1)
        {
            KillCurrentMove();

            if (UFE.gameMode != GameMode.ChallengeMode || !UFE.GetChallenge().skipOutro)
            {
                BasicMoveInfo selectedOutro = null;
                switch (option)
                {
                    case 1:
                        selectedOutro = myMoveSetScript.basicMoves.gameWon;
                        outroPlayed = true;
                        break;
                    case 2:
                        selectedOutro = myMoveSetScript.basicMoves.roundWon;
                        break;
                    case 3:
                        selectedOutro = myMoveSetScript.basicMoves.timeOut;
                        break;
                }

                MoveSet.PlayBasicMove(selectedOutro);
            }
        }

        public void SetPosition(FPVector targetPosition)
        {
            worldTransform.position = targetPosition;
            transform.position = targetPosition.ToVector();
        }

        public void ResetToRoundPosition()
        {
            worldTransform.position = initialRoundPosition;
            transform.position = initialRoundPosition.ToVector();

            worldTransform.rotation = FPQuaternion.Euler(playerNum == 1 ? UFE.config.roundOptions._p1XRotation : UFE.config.roundOptions._p2XRotation);
            transform.rotation = worldTransform.rotation.ToQuaternion();
        }

        public void ResetData(bool resetLife = false, bool resetStance = false)
        {
            myMoveSetScript.PlayBasicMove(BasicMoveReference.Idle);
            myPhysicsScript.ForceGrounded();

            currentState = PossibleStates.Stand;
            currentSubState = SubStates.Resting;
            stunTime = 0;
            dizzyTime = 0;

#if !UFE_LITE && !UFE_BASIC
            if (UFE.config.gameplayType == GameplayType._3DFighter)
            {
                LookAtTarget();
            }
#endif

            if (resetLife)
            {
                lifeInfo.currentValue = lifeInfo.maxValue * (lifeInfo.maxPercentage / 100);
            }

            if (resetStance)
            {
                myMoveSetScript.ChangeMoveStances(CombatStances.Stance1, true);
            }

            potentialBlock = false;
            blockStunned = false;
            comboHits = 0;
            comboDamage = 0;
            comboHitDamage = 0;
            airJuggleHits = 0;
            CheckBlocking(false);

            isDead = false;
            myPhysicsScript.isTakingOff = false;
            myPhysicsScript.isLanding = false;
            UFE.FindAndRemoveDelaySynchronizedAction(myPhysicsScript.Jump);

            ReleaseStun();

            ToggleHeadLook(true);
        }

        // Get amount of freezing time depending on the Strengtht of the move
        public Fix64 GetHitAnimationSpeed(HitStrengh hitStrength)
        {
            if (hitStrength == HitStrengh.Weak)
            {
                return UFE.config.hitOptions.weakHit._animationSpeed;
            }
            else if (hitStrength == HitStrengh.Medium)
            {
                return UFE.config.hitOptions.mediumHit._animationSpeed;
            }
            else if (hitStrength == HitStrengh.Heavy)
            {
                return UFE.config.hitOptions.heavyHit._animationSpeed;
            }
            else if (hitStrength == HitStrengh.Crumple)
            {
                return UFE.config.hitOptions.crumpleHit._animationSpeed;
            }
            else if (hitStrength == HitStrengh.Custom1)
            {
                return UFE.config.hitOptions.customHit1._animationSpeed;
            }
            else if (hitStrength == HitStrengh.Custom2)
            {
                return UFE.config.hitOptions.customHit2._animationSpeed;
            }
            else if (hitStrength == HitStrengh.Custom3)
            {
                return UFE.config.hitOptions.customHit3._animationSpeed;
            }
            else if (hitStrength == HitStrengh.Custom4)
            {
                return UFE.config.hitOptions.customHit4._animationSpeed;
            }
            else if (hitStrength == HitStrengh.Custom5)
            {
                return UFE.config.hitOptions.customHit5._animationSpeed;
            }
            else if (hitStrength == HitStrengh.Custom6)
            {
                return UFE.config.hitOptions.customHit6._animationSpeed;
            }
            return 0;
        }

        // Get amount of freezing time depending on the Strengtht of the move
        public Fix64 GetHitFreezingTime(HitStrengh hitStrength)
        {
            if (hitStrength == HitStrengh.Weak)
            {
                return UFE.config.hitOptions.weakHit._freezingTime;
            }
            else if (hitStrength == HitStrengh.Medium)
            {
                return UFE.config.hitOptions.mediumHit._freezingTime;
            }
            else if (hitStrength == HitStrengh.Heavy)
            {
                return UFE.config.hitOptions.heavyHit._freezingTime;
            }
            else if (hitStrength == HitStrengh.Crumple)
            {
                return UFE.config.hitOptions.crumpleHit._freezingTime;
            }
            else if (hitStrength == HitStrengh.Custom1)
            {
                return UFE.config.hitOptions.customHit1._freezingTime;
            }
            else if (hitStrength == HitStrengh.Custom2)
            {
                return UFE.config.hitOptions.customHit2._freezingTime;
            }
            else if (hitStrength == HitStrengh.Custom3)
            {
                return UFE.config.hitOptions.customHit3._freezingTime;
            }
            else if (hitStrength == HitStrengh.Custom4)
            {
                return UFE.config.hitOptions.customHit4._freezingTime;
            }
            else if (hitStrength == HitStrengh.Custom5)
            {
                return UFE.config.hitOptions.customHit5._freezingTime;
            }
            else if (hitStrength == HitStrengh.Custom6)
            {
                return UFE.config.hitOptions.customHit6._freezingTime;
            }
            return 0;
        }

        // Fix function to get the correct clip number using hitStrength as reference
        private int GetClipNumber(HitStrengh hitStrength)
        {
            if ((int)hitStrength < 3)
            {
                return (int)hitStrength;
            }
            else
            {
                return (int)hitStrength - 1;
            }
        }

        // Shake Camera
        void shakeCam()
        {
            float rndX = Random.Range((float)-shakeCameraDensity * .1f, (float)shakeCameraDensity * .1f);
            float rndY = Random.Range((float)-shakeCameraDensity * .1f, (float)shakeCameraDensity * .1f);
            Camera.main.transform.position += new Vector3(rndX, rndY, 0) * MobileHome.ShakeScale;
        }

        // Shake Character while being hit and in freezing mode
        void shake()
        {
            Fix64 rnd = FPRandom.Range(-shakeDensity * .1, shakeDensity * .1);
            localTransform.position = new FPVector(localTransform.position.x + rnd, localTransform.position.y, localTransform.position.z);
        }

        public void SetActive(bool value)
        {
            gameObject.SetActive(value);
        }

        public bool GetActive()
        {
            return gameObject.activeInHierarchy;
        }
    }
}
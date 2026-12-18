#if !UFE_LITE
using FPLibrary;
using System.Collections.Generic;
using UnityEngine;

namespace UFE3D
{
    public class ChallengeMode : UFEScreen
    {
        /// <summary>List of sequential actions from current challenge.</summary>
        [HideInInspector] public List<ActionSequence> sequentialActions;

        /// <summary>List of non-sequential actions from current challenge.</summary>
        [HideInInspector] public List<ActionSequence> nonSequentialActions = new List<ActionSequence>();

        /// <summary>Current action within the challenge.</summary>
        [HideInInspector] public int currentAction = 0;

        /// <summary>Current move within a combo from a sequential action list.</summary>
        [HideInInspector] public int currentComboMove = 0;

        /// <summary>True if current challenge has been completed.</summary>
        [HideInInspector] public bool complete;

        /// <summary>List of moves to execute in the combo challenge.</summary>
        [HideInInspector] public List<MoveInfo> comboSequence = new List<MoveInfo>();


        public int currentChallenge { get { return UFE.currentChallenge; } set { UFE.currentChallenge = value; } }

        private Fix64 currentTimer;
        private bool isRunning;
        private bool actionWindowCasted;
        private int firstComboIndex = -1;

        public void Start()
        {
            UFE.OnRoundBegins += this.OnRoundBegins;
            UFE.OnMove += this.OnMove;
            UFE.OnBasicMove += this.OnBasicMove;
            UFE.OnButton += this.OnButtonPress;
            UFE.OnHit += this.OnHit;
            UFE.OnLifePointsChange += this.OnLifePointsChange;
            UFE.OnGaugeUpdate += this.OnGaugeUpdate;
            UFE.OnTimer += this.OnTimer;
            UFE.OnStunReleased += this.OnStunReleased;
        }

        public void OnDestroy()
        {
            UFE.OnRoundBegins -= this.OnRoundBegins;
            UFE.OnMove -= this.OnMove;
            UFE.OnBasicMove -= this.OnBasicMove;
            UFE.OnButton -= this.OnButtonPress;
            UFE.OnHit -= this.OnHit;
            UFE.OnLifePointsChange -= this.OnLifePointsChange;
            UFE.OnGaugeUpdate -= this.OnGaugeUpdate;
            UFE.OnTimer -= this.OnTimer;
            UFE.OnStunReleased -= this.OnStunReleased;
        }

        public void Run()
        {
            actionWindowCasted = false;
            currentAction = 0;
            currentTimer = 0;
            currentComboMove = 0;
            complete = false;
            isRunning = true;

            sequentialActions = new List<ActionSequence>(UFE.GetChallenge(currentChallenge).actionSequence);
            comboSequence.Clear();
            firstComboIndex = -1;
            foreach (ActionSequence actionSeq in sequentialActions)
            {
                if (actionSeq.mustHit && actionSeq.isCombo)
                {
                    if (firstComboIndex < 0) firstComboIndex = sequentialActions.IndexOf(actionSeq);
                    comboSequence.Add(actionSeq.specialMove);
                }
            }

            nonSequentialActions = new List<ActionSequence>(UFE.GetChallenge(currentChallenge).nonSequentialActions);
            foreach (ActionSequence actionSeq in nonSequentialActions)
            {
                actionSeq.completed = false;
            }

            SetAllSettings();

            if (UFE.GetChallenge(currentChallenge).enableFadeIn)
            {
                CameraFade.StartAlphaFade(UFE.config.gameGUI.screenFadeColor, true, (float)UFE.GetChallenge(currentChallenge).fadeInDuration);

                UFE.DelayLocalAction(() =>
                {
                    UFE.MatchManager.lockInputs = false;
                    UFE.MatchManager.lockMovements = false;
                }, UFE.GetChallenge(currentChallenge).fadeInDuration);
            }
            else
            {
                CameraFade.Destroy();
                UFE.MatchManager.lockInputs = false;
                UFE.MatchManager.lockMovements = false;
            }
        }

        public void Stop()
        {
            actionWindowCasted = false;
            isRunning = false;
            currentAction = 0;
            currentTimer = 0;
            currentComboMove = 0;

            UFE.MatchManager.lockInputs = true;
            UFE.MatchManager.lockMovements = true;

            UFE.GetControlsScript(1).ResetData();
            UFE.GetControlsScript(2).ResetData();

            if (UFE.GetChallenge(currentChallenge).enableFadeOut)
                CameraFade.StartAlphaFade(UFE.config.gameGUI.screenFadeColor, false, (float)UFE.GetChallenge(currentChallenge).fadeOutDuration);
        }


        private void SetAllSettings()
        {
            UFE.SetPlayerMeterSettings(UFE.GetControlsScript(1), UFE.GetChallenge(currentChallenge).p1Settings);
            UFE.SetPlayerMeterSettings(UFE.GetControlsScript(2), UFE.GetChallenge(currentChallenge).p2Settings);
            SetPlayerSettings(UFE.GetChallenge(currentChallenge).p1Settings, 1);
            SetPlayerSettings(UFE.GetChallenge(currentChallenge).p2Settings, 2);
        }

        private void SetPlayerSettings(PlayerStateSettings playerSettings, int player)
        {
            UFE.GetController(player).cpuController = null;
            if (playerSettings.playerController == CharacterInputSource.SimpleAI && playerSettings.simpleAI != null)
            {
                UFE.SetSimpleAI(player, playerSettings.simpleAI);
                UFE.GetController(player).isCPU = true;
            }
#if !UFE_LITE
            else if (playerSettings.playerController == CharacterInputSource.FuzzyAI && playerSettings.fuzzyAI != null)
            {
                UFE.SetFuzzyAI(player, playerSettings.fuzzyAI);
                UFE.GetController(player).isCPU = true;
            }
#endif
            else if (playerSettings.playerController == CharacterInputSource.Player)
            {
                UFE.GetController(player).isCPU = false;
            }
            else if (playerSettings.playerController == CharacterInputSource.Dummy)
            {
                UFE.GetController(player).isCPU = true;
            }

            if (playerSettings.overrideSpawnPosition)
            {
                FPVector newPos = UFE.config.selectedStage.position;
                newPos += playerSettings.spawnPosition;
                UFE.GetControlsScript(player).SetPosition(newPos);
            }
        }


        protected void OnRoundBegins(int newInt)
        {
            Run();
        }

        protected void OnTimer(Fix64 time)
        {
            if (!isRunning) return;

            if (UFE.GetChallenge(currentChallenge).enableTimer)
            {
                currentTimer += UFE.fixedDeltaTime;

                // Test Time Scale
                if (!actionWindowCasted
                    && UFE.GetChallenge(currentChallenge).changeGameSpeed
                    && currentTimer >= UFE.GetChallenge(currentChallenge).gameSpeedBegins && currentTimer <= UFE.GetChallenge(currentChallenge).gameSpeedEnds)
                {
                    actionWindowCasted = true;
                    UFE.timeScale = UFE.GetChallenge(currentChallenge).windowGameSpeed / 100 * UFE.config._gameSpeed;
                    UFE.DelaySynchronizedAction(UFE.MatchManager.ReturnTimeScale, UFE.GetChallenge(currentChallenge).gameSpeedEnds - currentTimer);
                }


                // Test Time Elapsed Actions
                foreach (ActionSequence actionSequence in nonSequentialActions)
                {
                    if (!actionSequence.completed && TestAction(actionSequence, currentTimer))
                    {
                        actionSequence.completed = true;
                        TestChallenge();
                    }
                }

                if (sequentialActions.Count > currentAction && TestAction(sequentialActions[currentAction], currentTimer))
                {
                    currentAction++;
                    TestChallenge();
                }


                // Test Time Out
                if (currentTimer >= UFE.GetChallenge(currentChallenge).timer && !complete)
                {
                    complete = true;
                    UFE.MatchManager.lockInputs = true;
                    UFE.MatchManager.lockMovements = true;

                    UFE.MatchManager.ReturnTimeScale();
                    UFE.FindAndRemoveDelayLocalAction(UFE.MatchManager.ReturnTimeScale);
                    UFE.FindAndRemoveDelayLocalAction(Run);

                    UFE.FireAlert(UFE.config.selectedLanguage.challengeFail, UFE.GetPlayer1ControlsScript());

                    Fix64 endDelay = UFE.GetChallenge(currentChallenge).endDelay;
                    if (UFE.GetChallenge(currentChallenge).enableFadeOut)
                    {
                        endDelay += UFE.GetChallenge(currentChallenge).fadeOutDuration;
                    }

                    if (UFE.GetChallenge(currentChallenge).onTimeOut == EndChallengeInstructions.RepeatChallenge)
                    {
                        UFE.DelaySynchronizedAction(StartSameChallenge, endDelay);
                    }
                    else if (UFE.GetChallenge(currentChallenge).onTimeOut == EndChallengeInstructions.MoveToNextChallenge)
                    {
                        UFE.DelaySynchronizedAction(StartNextChallenge, endDelay);
                    }
                    else if (UFE.GetChallenge(currentChallenge).onTimeOut == EndChallengeInstructions.MoveToPreviousChallenge)
                    {
                        UFE.DelaySynchronizedAction(StartPrevChallenge, endDelay);
                    }
                    else if (UFE.GetChallenge(currentChallenge).onTimeOut == EndChallengeInstructions.MoveToSpecificChallenge)
                    {
                        UFE.DelaySynchronizedAction(StartCustomChallengeOnFail, endDelay);
                    }
                    else if (UFE.GetChallenge(currentChallenge).onTimeOut == EndChallengeInstructions.StartCustomScreen)
                    {
                        UFE.DelaySynchronizedAction(StartCustomScreenOnFail, endDelay);
                    }
                    else
                    {
                        UFE.DelaySynchronizedAction(DisplayMenu, endDelay);
                    }

                    UFE.DelaySynchronizedAction(Stop, UFE.GetChallenge(currentChallenge).endDelay);
                }
            }
        }

        protected void OnLifePointsChange(Fix64 newValue, ControlsScript player)
        {
            if (complete) return;

            foreach (ActionSequence actionSequence in nonSequentialActions)
            {
                if (!actionSequence.completed && TestAction(actionSequence, newValue, player))
                {
                    actionSequence.completed = true;
                }
            }

            if (sequentialActions.Count > currentAction && TestAction(sequentialActions[currentAction], newValue, player))
            {
                currentAction++;
            }

            TestChallenge();
        }

        protected void OnGaugeUpdate(int targetGauge, Fix64 newValue, ControlsScript player)
        {
            if (complete) return;

            foreach (ActionSequence actionSequence in nonSequentialActions)
            {
                if (!actionSequence.completed && TestAction(actionSequence, targetGauge, newValue, player))
                {
                    actionSequence.completed = true;
                }
            }

            if (sequentialActions.Count > currentAction && TestAction(sequentialActions[currentAction], targetGauge, newValue, player))
            {
                currentAction++;
            }

            TestChallenge();
        }

        protected void OnBasicMove(BasicMoveReference basicMove, ControlsScript player)
        {
            if (complete) return;

            foreach (ActionSequence actionSequence in nonSequentialActions)
            {
                if (!actionSequence.completed && TestAction(actionSequence, basicMove, player))
                {
                    actionSequence.completed = true;
                }
            }

            if (sequentialActions.Count > currentAction && TestAction(sequentialActions[currentAction], basicMove, player))
            {
                currentAction++;
            }

            TestChallenge();
        }

        protected void OnButtonPress(ButtonPress buttonPress, ControlsScript player)
        {
            if (complete) return;

            foreach (ActionSequence actionSequence in nonSequentialActions)
            {
                if (!actionSequence.completed && TestAction(actionSequence, buttonPress, player))
                {
                    actionSequence.completed = true;
                }
            }

            if (sequentialActions.Count > currentAction && TestAction(sequentialActions[currentAction], buttonPress, player))
            {
                currentAction++;
            }

            TestChallenge();
        }

        protected void OnMove(MoveInfo move, ControlsScript player)
        {
            if (complete) return;

            foreach (ActionSequence actionSequence in nonSequentialActions)
            {
                if (!actionSequence.completed && TestAction(actionSequence, move, player))
                {
                    actionSequence.completed = true;
                }
            }

            if (sequentialActions.Count > currentAction && TestAction(sequentialActions[currentAction], move, player))
            {
                currentAction++;
            }

            TestChallenge();
        }

        protected void OnHit(HitBox strokeHitBox, MoveInfo move, Hit hitInfo, ControlsScript player)
        {
            if (complete) return;

            foreach (ActionSequence actionSequence in nonSequentialActions)
            {
                if (!actionSequence.completed && TestAction(actionSequence, move, hitInfo, player))
                {
                    actionSequence.completed = true;
                }
            }

            if (sequentialActions.Count > currentAction && TestAction(sequentialActions[currentAction], move, hitInfo, player))
            {
                currentAction++;
            }

            TestChallenge();
        }

        private void OnStunReleased(ControlsScript player)
        {
            currentComboMove = 0;
            if (firstComboIndex >= 0) currentAction = firstComboIndex;
        }

        /// <summary>
        /// Tests if TimeElapsed action has been completed.
        /// </summary>
        /// <param name="actionSequence"></param>
        /// <param name="newValue"></param>
        /// <returns></returns>
        private bool TestAction(ActionSequence actionSequence, Fix64 newValue)
        {
            if (actionSequence.actionType == ActionType.TimeElapsed
                && UFEExtensions.ValidateCondition(newValue, actionSequence.requirementValue, actionSequence.requirementCondition))
            {
                return true;
            }

            return false;
        }

        /// <summary>
        /// Tests if GaugePercentage action has been completed.
        /// </summary>
        /// <param name="actionSequence"></param>
        /// <param name="targetGauge"></param>
        /// <param name="newValue"></param>
        /// <param name="player"></param>
        /// <returns></returns>
        private bool TestAction(ActionSequence actionSequence, int targetGauge, Fix64 newValue, ControlsScript player)
        {
            Fix64 newPercentageValue = (Fix64)newValue / player.GetGaugeValue(targetGauge, true);
            if (player.playerNum == (int)actionSequence.player
            && CheckExecutionWindow(actionSequence)
            && actionSequence.actionType == ActionType.GaugePercentage
            && UFEExtensions.ValidateCondition(newPercentageValue, actionSequence.requirementValue, actionSequence.requirementCondition))
            {
                return true;
            }

            return false;
        }

        /// <summary>
        /// Tests if HealthPercentage action has been completed.
        /// </summary>
        /// <param name="actionSequence"></param>
        /// <param name="newValue"></param>
        /// <param name="player"></param>
        /// <returns></returns>
        private bool TestAction(ActionSequence actionSequence, Fix64 newValue, ControlsScript player)
        {
            Fix64 newPercentageValue = (Fix64)newValue / (Fix64)player.myInfo.lifePoints;
            if (player.playerNum == (int)actionSequence.player
            && CheckExecutionWindow(actionSequence)
            && actionSequence.actionType == ActionType.HealthPercentage
            && UFEExtensions.ValidateCondition(newPercentageValue, actionSequence.requirementValue, actionSequence.requirementCondition))
            {
                return true;
            }

            return false;
        }

        /// <summary>
        /// Tests if ButtonPress action has been completed.
        /// </summary>
        /// <param name="actionSequence"></param>
        /// <param name="buttonPress"></param>
        /// <param name="player"></param>
        /// <returns></returns>
        private bool TestAction(ActionSequence actionSequence, ButtonPress buttonPress, ControlsScript player)
        {
            if (player.playerNum == (int)actionSequence.player
            && CheckExecutionWindow(actionSequence)
            && actionSequence.actionType == ActionType.ButtonPress
            && actionSequence.button == buttonPress)
            {
                return true;
            }

            return false;
        }

        /// <summary>
        /// Tests if BasicMove action has been completed.
        /// </summary>
        /// <param name="actionSequence"></param>
        /// <param name="basicMove"></param>
        /// <param name="player"></param>
        /// <returns></returns>
        private bool TestAction(ActionSequence actionSequence, BasicMoveReference basicMove, ControlsScript player)
        {
            if (player.playerNum == (int)actionSequence.player
                && CheckExecutionWindow(actionSequence)
                && actionSequence.actionType == ActionType.BasicMove
                && actionSequence.basicMove == basicMove)
            {
                return true;
            }

            return false;
        }

        /// <summary>
        /// Tests if Move action has been completed.
        /// </summary>
        /// <param name="actionSequence"></param>
        /// <param name="move"></param>
        /// <param name="player"></param>
        /// <returns></returns>
        private bool TestAction(ActionSequence actionSequence, MoveInfo move, ControlsScript player)
        {
            if (player.playerNum == (int)actionSequence.player
                && move != null
                && actionSequence.actionType == ActionType.SpecialMove
                && !actionSequence.mustHit
                && actionSequence.specialMove.id == move.id && CheckExecutionWindow(actionSequence))
            {
                return true;
            }

            return false;
        }

        /// <summary>
        /// Tests if Hit action has been completed.
        /// </summary>
        /// <param name="actionSequence"></param>
        /// <param name="move"></param>
        /// <param name="hitInfo"></param>
        /// <param name="player"></param>
        /// <returns></returns>
        private bool TestAction(ActionSequence actionSequence, MoveInfo move, Hit hitInfo, ControlsScript player)
        {
            if (player.playerNum == (int)actionSequence.player
                && move != null
                && actionSequence.actionType == ActionType.SpecialMove
                && actionSequence.mustHit
                && actionSequence.specialMove.id == move.id && CheckExecutionWindow(actionSequence)
                && (!actionSequence.isCombo || TestCombo(move, player)))
            {
                return true;
            }
            else if (player.playerNum == (int)actionSequence.player
                && actionSequence.actionType == ActionType.ComboDamage
                && CheckExecutionWindow(actionSequence)
                && actionSequence.requirementValue >= player.opControlsScript.comboDamage)
            {
                return true;
            }
            else if (player.playerNum == (int)actionSequence.player
                && actionSequence.actionType == ActionType.ComboHits
                && CheckExecutionWindow(actionSequence)
                && actionSequence.requirementValue >= player.opControlsScript.comboHits)
            {
                return true;
            }
            else if (player.playerNum == (int)actionSequence.player
                && actionSequence.actionType == ActionType.Victory
                && CheckExecutionWindow(actionSequence)
                && player.opControlsScript.isDead)
            {
                return true;
            }

            return false;
        }


        private bool CheckExecutionWindow(ActionSequence actionSequence)
        {
            if (!UFE.GetChallenge(currentChallenge).enableTimer) return true;
            if (!actionSequence.limitExecutionWindow) return true;
            return currentTimer >= actionSequence.actionWindowBegins && currentTimer <= actionSequence.actionWindowEnds;
        }

        private bool TestCombo(MoveInfo move, ControlsScript player)
        {
            if (comboSequence[currentComboMove].id == move.id && (currentComboMove == 0 || player.opControlsScript.stunTime > 0))
            {
                currentComboMove++;
                return true;
            }

            return false;
        }

        private bool IsAllNonSequentialActionsCompleted()
        {
            foreach (ActionSequence actionSequence in nonSequentialActions)
            {
                if (!actionSequence.completed) return false;
            }

            return true;
        }


        /// <summary>Test if challenge has been successfully completed.</summary>
        protected virtual void TestChallenge()
        {
            if (isRunning && !complete && currentAction >= sequentialActions.Count && IsAllNonSequentialActionsCompleted())
            {
                complete = true;

                UFE.MatchManager.ReturnTimeScale();
                UFE.FindAndRemoveDelayLocalAction(UFE.MatchManager.ReturnTimeScale);
                UFE.FindAndRemoveDelayLocalAction(Run);

                UFE.FireAlert(UFE.config.selectedLanguage.challengeSuccess, UFE.GetPlayer1ControlsScript());

                Fix64 endDelay = UFE.GetChallenge(currentChallenge).endDelay + UFE.fixedDeltaTime;
                if (UFE.GetChallenge(currentChallenge).enableFadeOut)
                {
                    endDelay += UFE.GetChallenge(currentChallenge).fadeOutDuration;
                }

                if (UFE.GetChallenge(currentChallenge).onSuccess == EndChallengeInstructions.RepeatChallenge)
                {
                    UFE.DelaySynchronizedAction(StartSameChallenge, endDelay);
                }
                else if (UFE.GetChallenge(currentChallenge).onSuccess == EndChallengeInstructions.MoveToNextChallenge)
                {
                    UFE.DelaySynchronizedAction(StartNextChallenge, endDelay);
                }
                else if (UFE.GetChallenge(currentChallenge).onSuccess == EndChallengeInstructions.MoveToPreviousChallenge)
                {
                    UFE.DelaySynchronizedAction(StartPrevChallenge, endDelay);
                }
                else if (UFE.GetChallenge(currentChallenge).onSuccess == EndChallengeInstructions.MoveToSpecificChallenge)
                {
                    UFE.DelaySynchronizedAction(StartCustomChallengeOnSuccess, endDelay);
                }
                else if (UFE.GetChallenge(currentChallenge).onSuccess == EndChallengeInstructions.StartCustomScreen)
                {
                    UFE.DelaySynchronizedAction(StartCustomScreenOnSuccess, endDelay);
                }
                else
                {
                    UFE.DelaySynchronizedAction(DisplayMenu, endDelay);
                }

                if (UFE.GetChallenge(currentChallenge).onSuccess != EndChallengeInstructions.DisplayMenu)
                    UFE.DelaySynchronizedAction(Stop, UFE.GetChallenge(currentChallenge).endDelay);
            }
        }

        protected virtual void DisplayMenu()
        {
            UFE.MatchManager.lockMovements = true;
            UFE.MatchManager.lockInputs = true;
            UFE.StartChallengeModeAfterBattleScreen();
        }


        protected virtual void StartSameChallenge()
        {
            UpdateChallenge(currentChallenge);
        }

        protected virtual void StartNextChallenge()
        {
            UpdateChallenge(currentChallenge >= UFE.config.challengeModeOptions.Length ? currentChallenge : currentChallenge + 1);
        }

        protected virtual void StartPrevChallenge()
        {
            UpdateChallenge(currentChallenge == 0 ? currentChallenge : currentChallenge - 1);
        }

        protected virtual void StartCustomChallengeOnSuccess()
        {
            UpdateChallenge(UFE.GetChallenge(currentChallenge).successChallengeIndex);
        }

        protected virtual void StartCustomChallengeOnFail()
        {
            UpdateChallenge(UFE.GetChallenge(currentChallenge).timeOutChallengeIndex);
        }

        protected virtual void StartCustomScreenOnSuccess()
        {
            UFE.MatchManager.lockMovements = true;
            UFE.MatchManager.lockInputs = true;
            UFE.StartCustomScreen(UFE.GetChallenge(currentChallenge).successCustomScreen);
        }

        protected virtual void StartCustomScreenOnFail()
        {
            UFE.StartCustomScreen(UFE.GetChallenge(currentChallenge).timeOutCustomScreen);
        }

        /// <summary>Starts new challenge.</summary>
        protected virtual void UpdateChallenge(int newChallenge)
        {
            int stageIndex = UFE.GetChallenge(currentChallenge).stageIndex;
            string p1Character = UFE.GetChallenge(currentChallenge).p1Settings.character.characterName;
            string p2Character = UFE.GetChallenge(currentChallenge).p2Settings.character.characterName;
            currentChallenge = newChallenge;
            UFE.SetChallengeVariables(currentChallenge);

            if (stageIndex != UFE.GetChallenge(currentChallenge).stageIndex ||
                p1Character != UFE.GetChallenge(currentChallenge).p1Settings.character.characterName ||
                p2Character != UFE.GetChallenge(currentChallenge).p2Settings.character.characterName)
            {
                UFE.RestartMatch();
            }
            else
            {
                SetAllSettings();
                UFE.DelaySynchronizedAction(Run, UFE.GetChallenge(currentChallenge).startDelay);
            }
        }
    }
}
#endif
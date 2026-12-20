using System;
using System.Collections.Generic;

namespace UFE3D
{
    public class GameManager
    {
        public void DoFixedUpdate()
        {
#if !UFE_LITE && !UFE_BASIC
            if (UFE.ConnectionHandler != null && UFE.ConnectionHandler.HasStarted)
            {
                UFE.FluxCapacitor.DoFixedUpdate();
            }
            else
            {
                if (GetInputDelay() > 0)
                {
                    UFE.FluxCapacitor.ReadInputs(GetInputDelay(), false);
                    UpdateGameState(UFE.currentFrame);
                    UFE.FluxCapacitor.ClearBuffer(UFE.currentFrame);
                }
                else
                {
                    UpdateGameState(UFE.currentFrame);
                }
            }
#else
            UpdateGameState(UFE.currentFrame);
#endif
        }

        private static int GetInputDelay()
        {
            int frameDelay = 0;
            if (UFE.IsNetworkAddonInstalled && UFE.config.networkOptions.applyFrameDelayOffline)
            {
                if (UFE.config.networkOptions.frameDelayType == NetworkFrameDelay.Auto)
                {
                    frameDelay = UFE.config.networkOptions.minFrameDelay;
                }
                else
                {
                    frameDelay = UFE.config.networkInputDelay;
                }
            }
            return frameDelay;
        }

        public void UpdateGameState(long currentFrame)
        {
            //-------------------------------------------------------------------------------------------------------------
            // Retrieve the player 1 input in the previous frame
            //-------------------------------------------------------------------------------------------------------------
            UFEController player1Controller = UFE.GetController(1);
            UFEController player2Controller = UFE.GetController(2);

            // Offline touch snapshots belong to this simulation tick, before UFE consumes them.
            bool mobile = MobileHome.Active != null;
            if (mobile)
            {
                player1Controller.DoFixedUpdate();
                player2Controller.DoFixedUpdate();
            }
            IDictionary<InputReferences, InputEvents> player1PreviousInputs = player1Controller.prevInputs;
            IDictionary<InputReferences, InputEvents> player1CurrentInputs = player1Controller.inputs;
            IDictionary<InputReferences, InputEvents> player2PreviousInputs = player2Controller.prevInputs;
            IDictionary<InputReferences, InputEvents> player2CurrentInputs = player2Controller.inputs;
            int? player1SelectedOptions = null;
            int? player2SelectedOptions = null;

#if !UFE_LITE && !UFE_BASIC
            if (UFE.ConnectionHandler != null)
            {
                player1Controller = UFE.FluxCapacitor.PlayerManager.player1.inputController;
                player2Controller = UFE.FluxCapacitor.PlayerManager.player2.inputController;

                FrameInput? player1PreviousFrameInput;
                bool foundPlayer1PreviousFrameInput =
                    UFE.FluxCapacitor.PlayerManager.TryGetInput(1, currentFrame - 1, out player1PreviousFrameInput) &&
                    player1PreviousFrameInput != null;

                if (!foundPlayer1PreviousFrameInput) player1PreviousFrameInput = new FrameInput(FrameInput.NullSelectedOption);

                Tuple<Dictionary<InputReferences, InputEvents>, sbyte?> player1PreviousTuple =
                    player1Controller.inputReferences.GetInputEvents(player1PreviousFrameInput.Value);

                player1PreviousInputs = player1PreviousTuple.Item1;
                sbyte? player1PreviousSelectedOption = player1PreviousTuple.Item2;


                //-------------------------------------------------------------------------------------------------------------
                // Retrieve the player 1 input in the current frame
                //-------------------------------------------------------------------------------------------------------------
                FrameInput? player1CurrentFrameInput;
                bool foundPlayer1CurrentFrameInput =
                    UFE.FluxCapacitor.PlayerManager.TryGetInput(1, currentFrame, out player1CurrentFrameInput) &&
                    player1CurrentFrameInput != null;

                if (!foundPlayer1CurrentFrameInput) player1CurrentFrameInput = new FrameInput(FrameInput.NullSelectedOption);

                Tuple<Dictionary<InputReferences, InputEvents>, sbyte?> player1CurrentTuple =
                    player1Controller.inputReferences.GetInputEvents(player1CurrentFrameInput.Value);

                player1CurrentInputs = player1CurrentTuple.Item1;
                sbyte? player1CurrentSelectedOption = player1CurrentTuple.Item2;

                if (player1CurrentSelectedOption != null && player1CurrentSelectedOption != player1PreviousSelectedOption)
                {
                    player1SelectedOptions = player1CurrentSelectedOption;
                }


                //-------------------------------------------------------------------------------------------------------------
                // Retrieve the player 2 input in the previous frame
                //-------------------------------------------------------------------------------------------------------------
                FrameInput? player2PreviousFrameInput;
                bool foundPlayer2PreviousFrameInput =
                    UFE.FluxCapacitor.PlayerManager.TryGetInput(2, currentFrame - 1, out player2PreviousFrameInput) &&
                    player2PreviousFrameInput != null;

                if (!foundPlayer2PreviousFrameInput) player2PreviousFrameInput = new FrameInput(FrameInput.NullSelectedOption);

                Tuple<Dictionary<InputReferences, InputEvents>, sbyte?> player2PreviousTuple =
                    player2Controller.inputReferences.GetInputEvents(player2PreviousFrameInput.Value);

                player2PreviousInputs = player2PreviousTuple.Item1;
                sbyte? player2PreviousSelectedOption = player2PreviousTuple.Item2;


                //-------------------------------------------------------------------------------------------------------------
                // Retrieve the player 2 input in the current frame
                //-------------------------------------------------------------------------------------------------------------
                FrameInput? player2CurrentFrameInput;
                bool foundPlayer2CurrentFrameInput =
                    UFE.FluxCapacitor.PlayerManager.TryGetInput(2, currentFrame, out player2CurrentFrameInput) &&
                    player2CurrentFrameInput != null;

                if (!foundPlayer2CurrentFrameInput) player2CurrentFrameInput = new FrameInput(FrameInput.NullSelectedOption);

                Tuple<Dictionary<InputReferences, InputEvents>, sbyte?> player2CurrentTuple =
                    player2Controller.inputReferences.GetInputEvents(player2CurrentFrameInput.Value);

                player2CurrentInputs = player2CurrentTuple.Item1;
                sbyte? player2CurrentSelectedOption = player2CurrentTuple.Item2;

                if (player2CurrentSelectedOption != null && player2CurrentSelectedOption != player2PreviousSelectedOption)
                {
                    player2SelectedOptions = player2CurrentSelectedOption;
                }


                //-------------------------------------------------------------------------------------------------------------
                // Before updating the state of the game, save the current state and the input that will be applied 
                // to reach the next frame state
                //-------------------------------------------------------------------------------------------------------------
                FluxStates currentState = FluxStateTracker.SaveGameState(currentFrame);
                UFE.FluxCapacitor.History.TrySetState(
                    currentState,
                    new FluxFrameInput(
                        player1PreviousFrameInput.Value,
                        player1CurrentFrameInput.Value,
                        player2PreviousFrameInput.Value,
                        player2CurrentFrameInput.Value
                    )
                );
            }
#endif


            //-------------------------------------------------------------------------------------------------------------
            // Set the Random Seed
            //-------------------------------------------------------------------------------------------------------------
            UnityEngine.Random.InitState((int)currentFrame);


            //-------------------------------------------------------------------------------------------------------------
            // Update exposed input reader
            //-------------------------------------------------------------------------------------------------------------
            UFEInput.UpdateInputValues(player1PreviousInputs, player1CurrentInputs, player2PreviousInputs, player2CurrentInputs);


            //-------------------------------------------------------------------------------------------------------------
            // Update Game State and Synch Delayed Actions
            //-------------------------------------------------------------------------------------------------------------
            if (!UFE.IsPaused())
            {
                if (UFE.MatchManager != null)
                    UFE.MatchManager.UpdateMatchState(currentFrame, player1PreviousInputs, player1CurrentInputs, player2PreviousInputs, player2CurrentInputs);

                UFE.ExecuteSynchronizedDelayedActions();
            }


            //-------------------------------------------------------------------------------------------------------------
            // Execute Local Delayed Actions
            //-------------------------------------------------------------------------------------------------------------
            UFE.ExecuteLocalDelayedActions();


            //-------------------------------------------------------------------------------------------------------------
            // Update UI State
            //-------------------------------------------------------------------------------------------------------------
            UFE.UIManager.UpdateUIState(
                player1PreviousInputs,
                player1CurrentInputs,
                player1SelectedOptions,
                player2PreviousInputs,
                player2CurrentInputs,
                player2SelectedOptions
            );


            //-------------------------------------------------------------------------------------------------------------
            // Update Inputs
            //-------------------------------------------------------------------------------------------------------------
            if (!mobile)
            {
                player1Controller.DoFixedUpdate();
                player2Controller.DoFixedUpdate();
            }


            //-------------------------------------------------------------------------------------------------------------
            // Finally, increment the frame count
            //-------------------------------------------------------------------------------------------------------------
            UFE.currentFrame = currentFrame + 1;
        }
    }
}

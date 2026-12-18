using FPLibrary;
using System.Collections.Generic;

namespace UFE3D
{
    public static class UFEInput
    {
        private class PlayerInput
        {
            public Fix64 horizontalAxis;
            public Fix64 verticalAxis;
            public bool[] buttonUp;
            public bool[] buttonDown;
            public bool[] buttonDownOnce;

            public PlayerInput()
            {
                Clear();
            }

            public void Clear()
            {
                buttonUp = new bool[13];
                buttonDown = new bool[13];
                buttonDownOnce = new bool[13];
            }
        }

        private static readonly PlayerInput[] playerInput = new PlayerInput[2];

        static UFEInput()
        {
            for (int i = 0; i < playerInput.Length; i++)
            {
                playerInput[i] = new PlayerInput();
            }
        }

        /// <summary>
        /// Gets the player's horizontal axis value (raw)
        /// </summary>
        /// <param name="player">Player 1-2</param>
        /// <returns>Horizontal axis value</returns>
        public static Fix64 GetHorizontalAxis(int player)
        {
            return playerInput[player - 1].horizontalAxis;
        }

        /// <summary>
        /// Gets the player's vertical axis value (raw)
        /// </summary>
        /// <param name="player"></param>
        /// <returns>Vertical axis value</returns>
        public static Fix64 GetVerticalAxis(int player)
        {
            return playerInput[player - 1].verticalAxis;
        }

        /// <summary>
        /// Get the button pressed (once) by the player
        /// </summary>
        /// <param name="player">Player 1-2</param>
        /// <param name="buttonNumber">Button 1-12</param>
        /// <returns>Returns true if button was pressed</returns>
        public static bool GetButton(int player, int buttonNumber)
        {
            return playerInput[player - 1].buttonDownOnce[buttonNumber - 1];
        }

        /// <summary>
        /// Get the button released by the player
        /// </summary>
        /// <param name="player">Player 1-2</param>
        /// <param name="buttonNumber">Button 1-12</param>
        /// <returns>Returns true if button was released</returns>
        public static bool GetButtonUp(int player, int buttonNumber)
        {
            return playerInput[player - 1].buttonUp[buttonNumber - 1];
        }

        /// <summary>
        /// Get the button pressed (continuously) by the player
        /// </summary>
        /// <param name="player">Player 1-2</param>
        /// <param name="buttonNumber">Button 1-12</param>
        /// <returns>Returns true if button is being held down</returns>
        public static bool GetButtonDown(int player, int buttonNumber)
        {
            return playerInput[player - 1].buttonDown[buttonNumber - 1];
        }

        /// <summary>
        /// Returns true if start button has been pressed (once) by the player
        /// </summary>
        /// <param name="player">Player 1-2</param>
        /// <returns>True if start button has been pressed once</returns>
        public static bool GetStartButton(int player)
        {
            return playerInput[player - 1].buttonDownOnce[12];
        }

        /// <summary>
        /// Returns true if start button has been released by the player
        /// </summary>
        /// <param name="player">Player 1-2</param>
        /// <returns>True if start button has been released</returns>
        public static bool GetStartButtonUp(int player)
        {
            return playerInput[player - 1].buttonUp[12];
        }

        /// <summary>
        /// Returns true if start button has been pressed (continuously) by the player
        /// </summary>
        /// <param name="player">Player 1-2</param>
        /// <returns>True if start button is being held down</returns>
        public static bool GetStartButtonDown(int player)
        {
            return playerInput[player - 1].buttonDown[12];
        }

        // Update internal input values
        public static void UpdateInputValues(IDictionary<InputReferences, InputEvents> player1PreviousInputs,
            IDictionary<InputReferences, InputEvents> player1CurrentInputs,
            IDictionary<InputReferences, InputEvents> player2PreviousInputs,
            IDictionary<InputReferences, InputEvents> player2CurrentInputs)
        {
            AssignInputValues(0, player1PreviousInputs, player1CurrentInputs);
            AssignInputValues(1, player2PreviousInputs, player2CurrentInputs);
        }

        private static void AssignInputValues(int player, IDictionary<InputReferences, InputEvents> previousInputs, IDictionary<InputReferences, InputEvents> currentInputs)
        {
            playerInput[player].Clear();
            if (currentInputs == null || previousInputs == null) return;

            foreach (KeyValuePair<InputReferences, InputEvents> pair in currentInputs)
            {
                if (!previousInputs.TryGetValue(pair.Key, out InputEvents p))
                {
                    p = InputEvents.Default;
                }
                bool buttonDownOnce = pair.Value.button && !p.button;
                bool buttonDown = pair.Value.button && p.button;
                bool buttonUp = !pair.Value.button && p.button;

                if (pair.Key.inputType == InputType.Button)
                {
                    if (pair.Key.engineRelatedButton == ButtonPress.Button1)
                    {
                        playerInput[player].buttonDownOnce[0] = buttonDownOnce;
                        playerInput[player].buttonDown[0] = buttonDown;
                        playerInput[player].buttonUp[0] = buttonUp;
                    }
                    else if (pair.Key.engineRelatedButton == ButtonPress.Button2)
                    {
                        playerInput[player].buttonDownOnce[1] = buttonDownOnce;
                        playerInput[player].buttonDown[1] = buttonDown;
                        playerInput[player].buttonUp[1] = buttonUp;
                    }
                    else if (pair.Key.engineRelatedButton == ButtonPress.Button3)
                    {
                        playerInput[player].buttonDownOnce[2] = buttonDownOnce;
                        playerInput[player].buttonDown[2] = buttonDown;
                        playerInput[player].buttonUp[2] = buttonUp;
                    }
                    else if (pair.Key.engineRelatedButton == ButtonPress.Button4)
                    {
                        playerInput[player].buttonDownOnce[3] = buttonDownOnce;
                        playerInput[player].buttonDown[3] = buttonDown;
                        playerInput[player].buttonUp[3] = buttonUp;
                    }
                    else if (pair.Key.engineRelatedButton == ButtonPress.Button5)
                    {
                        playerInput[player].buttonDownOnce[4] = buttonDownOnce;
                        playerInput[player].buttonDown[4] = buttonDown;
                        playerInput[player].buttonUp[4] = buttonUp;
                    }
                    else if (pair.Key.engineRelatedButton == ButtonPress.Button6)
                    {
                        playerInput[player].buttonDownOnce[5] = buttonDownOnce;
                        playerInput[player].buttonDown[5] = buttonDown;
                        playerInput[player].buttonUp[5] = buttonUp;
                    }
                    else if (pair.Key.engineRelatedButton == ButtonPress.Button7)
                    {
                        playerInput[player].buttonDownOnce[6] = buttonDownOnce;
                        playerInput[player].buttonDown[6] = buttonDown;
                        playerInput[player].buttonUp[6] = buttonUp;
                    }
                    else if (pair.Key.engineRelatedButton == ButtonPress.Button8)
                    {
                        playerInput[player].buttonDownOnce[7] = buttonDownOnce;
                        playerInput[player].buttonDown[7] = buttonDown;
                        playerInput[player].buttonUp[7] = buttonUp;
                    }
                    else if (pair.Key.engineRelatedButton == ButtonPress.Button9)
                    {
                        playerInput[player].buttonDownOnce[8] = buttonDownOnce;
                        playerInput[player].buttonDown[8] = buttonDown;
                        playerInput[player].buttonUp[8] = buttonUp;
                    }
                    else if (pair.Key.engineRelatedButton == ButtonPress.Button10)
                    {
                        playerInput[player].buttonDownOnce[9] = buttonDownOnce;
                        playerInput[player].buttonDown[9] = buttonDown;
                        playerInput[player].buttonUp[9] = buttonUp;
                    }
                    else if (pair.Key.engineRelatedButton == ButtonPress.Button11)
                    {
                        playerInput[player].buttonDownOnce[10] = buttonDownOnce;
                        playerInput[player].buttonDown[10] = buttonDown;
                        playerInput[player].buttonUp[10] = buttonUp;
                    }
                    else if (pair.Key.engineRelatedButton == ButtonPress.Button12)
                    {
                        playerInput[player].buttonDownOnce[11] = buttonDownOnce;
                        playerInput[player].buttonDown[11] = buttonDown;
                        playerInput[player].buttonUp[11] = buttonUp;
                    }
                    else if (pair.Key.engineRelatedButton == ButtonPress.Start)
                    {
                        playerInput[player].buttonDownOnce[12] = buttonDownOnce;
                        playerInput[player].buttonDown[12] = buttonDown;
                        playerInput[player].buttonUp[12] = buttonUp;
                    }
                }
                else if (pair.Key.inputType == InputType.HorizontalAxis)
                {
                    playerInput[player].horizontalAxis = pair.Value.axisRaw;
                }
                else if (pair.Key.inputType == InputType.VerticalAxis)
                {
                    playerInput[player].verticalAxis = pair.Value.axisRaw;
                }
            }
        }
    }
}
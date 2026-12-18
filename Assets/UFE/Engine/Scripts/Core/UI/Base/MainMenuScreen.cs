using UnityEngine.UI;

namespace UFE3D
{
    public class MainMenuScreen : UFEScreen
    {
        public Button buttonNetwork;
        public Button buttonChallenge;

        public override void OnShow()
        {
            base.OnShow();

            if (buttonNetwork != null)
            {
                buttonNetwork.interactable = UFE.IsNetworkAddonInstalled || UFE.IsBluetoothAddonInstalled;
            }
#if UFE_LITE
            if (buttonChallenge != null)
            {
                buttonChallenge.interactable = false;
            }
#endif
        }

        public virtual void Quit()
        {
            UFE.Quit();
        }

        public virtual void GoToStoryModeScreen()
        {
            UFE.StartStoryMode();
        }

        public virtual void GoToVersusModeScreen()
        {
            UFE.StartVersusModeScreen();
        }

        public virtual void GoToTrainingModeScreen()
        {
            UFE.StartTrainingMode();
        }

#if !UFE_LITE
        public virtual void GoToChallengeModeScreen()
        {
            UFE.StartChallengeModeScreen();
        }
#endif

#if !UFE_LITE && !UFE_BASIC
        public virtual void GoToNetworkOptionsScreen()
        {
            if (UFE.MultiplayerAPI.IsInsideLobby())
            {
                UFE.StartNetworkOptionsScreen();
            }
            else
            {
                UFE.StartNetworkConnectionScreen();
            }
        }
#endif

        public virtual void GoToOptionsScreen()
        {
            UFE.StartOptionsScreen();
        }

        public virtual void GoToCreditsScreen()
        {
            UFE.StartCreditsScreen();
        }
    }
}
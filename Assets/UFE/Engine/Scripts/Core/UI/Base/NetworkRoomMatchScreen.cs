#if !UFE_LITE && !UFE_BASIC
namespace UFE3D
{
    public class NetworkRoomMatchScreen : UFEScreen
    {
        public virtual void GoToMainMenu()
        {
            UFE.StartMainMenuScreen();
        }

        public virtual void GoToNetworkOptions()
        {
            if (UFE.MultiplayerMode == MultiplayerMode.Online)
                UFE.StartNetworkOptionsScreen();
            else
                UFE.StartNetworkConnectionScreen();
        }

        public virtual void GoToHostGameScreen()
        {
            UFE.StartHostGameScreen();
        }

        public virtual void GoToJoinGameScreen()
        {
            UFE.StartJoinGameScreen();
        }
    }
}
#endif
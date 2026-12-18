#if !UFE_LITE && !UFE_BASIC
namespace UFE3D
{
    public class NetworkConnectionScreen : UFEScreen
    {
        public override void OnShow()
        {
            base.OnShow();
        }

        public virtual void ConnectToServer()
        {
            UFE.MultiplayerMode = MultiplayerMode.Online;

            UFE.MultiplayerAPI.OnInitializationSuccessful += this.OnInitializationSuccessful;
            UFE.MultiplayerAPI.OnInitializationError += this.OnInitializationError;

            UFE.MultiplayerAPI.Connect();
        }

        public virtual void OnInitializationSuccessful()
        {
            UFE.MultiplayerAPI.OnInitializationSuccessful -= this.OnInitializationSuccessful;
            UFE.MultiplayerAPI.OnInitializationError -= this.OnInitializationError;
        }

        public virtual void OnInitializationError()
        {
            UFE.MultiplayerAPI.OnInitializationSuccessful -= this.OnInitializationSuccessful;
            UFE.MultiplayerAPI.OnInitializationError -= this.OnInitializationError;
        }

        public virtual void GoToLANScreen()
        {
            UFE.MultiplayerMode = MultiplayerMode.Lan;
            UFE.StartRoomMatchScreen();
        }

        public virtual void GoToBluetoothScreen()
        {
            UFE.MultiplayerMode = MultiplayerMode.Bluetooth;
            UFE.StartBluetoothGameScreen();
        }

        public virtual void GoToMainMenu()
        {
            UFE.StartMainMenuScreen();
        }
    }
}
#endif
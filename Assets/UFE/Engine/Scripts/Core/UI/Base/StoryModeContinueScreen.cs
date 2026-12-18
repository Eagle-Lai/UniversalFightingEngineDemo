using UnityEngine;
using UnityEngine.UI;

namespace UFE3D
{
    public class StoryModeContinueScreen : UFEScreen
    {
        float countDownTime = 10f;
        public Text countDownDisplay;

        private void Update()
        {
            countDownTime -= Time.deltaTime;
            countDownDisplay.text = Mathf.Round(countDownTime).ToString();

            if (countDownTime <= 0)
            {
                UFE.StartStoryModeGameOverScreen();
            }
        }
    }
}
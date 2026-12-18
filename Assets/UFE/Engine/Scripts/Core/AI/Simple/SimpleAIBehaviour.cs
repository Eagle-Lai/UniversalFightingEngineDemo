using System;
using UnityEngine;

namespace UFE3D
{
    public class SimpleAIBehaviour : GameConfig.ConfigRecord
    {
        public string simpleAIName = "New Simple AI";
        public SimpleAIStep[] steps = new SimpleAIStep[0];

        [HideInInspector]
        public bool showInInspector;

        [HideInInspector]
        public bool showStepsInInspector;
    }

    [Serializable]
    public class SimpleAIStep : ICloneable
    {
        public ButtonPress[] buttons = new ButtonPress[0];
        public int frames;

        [HideInInspector]
        public bool showInInspector;

        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
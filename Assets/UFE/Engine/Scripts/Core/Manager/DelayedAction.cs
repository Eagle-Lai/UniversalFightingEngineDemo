using FPLibrary;
using System;

namespace UFE3D
{
    public class DelayedAction
    {
        public Action action;
        public Fix64 steps;

        public DelayedAction(Action action, Fix64 steps)
        {
            this.action = action;
            this.steps = steps;
        }
    }
}
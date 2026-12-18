using FPLibrary;
using System;

namespace UFE3D
{
    /// <summary>
    /// Enum representing the different types of lock-on behavior.
    /// </summary>
    public enum LockOnType
    {
        /// <summary>
        /// Always locked onto the target.
        /// </summary>
        AlwaysLockedOn,

        /// <summary>
        /// Lock-on is activated by a button press.
        /// </summary>
        LockOnButton,

        /// <summary>
        /// Lock-on functionality is disabled.
        /// </summary>
        Disabled
    }

    /// <summary>
    /// Enum representing the different types of target switching behavior.
    /// </summary>
    public enum TargetSwitchType
    {
        /// <summary>
        /// Switch to the current target.
        /// </summary>
        CurrentTarget,

        /// <summary>
        /// Switch to the next target in the list.
        /// </summary>
        NextTarget,

        /// <summary>
        /// Switch to the nearest target.
        /// </summary>
        NearestTarget,

        /// <summary>
        /// No target is selected.
        /// </summary>
        NoTarget
    }

    /// <summary>
    /// Class containing global options for lock-on behavior.
    /// </summary>
    [Serializable]
    public class GlobalLockOnOptions
    {
        /// <summary>
        /// The type of lock-on behavior.
        /// </summary>
        public LockOnType lockOnType;

        /// <summary>
        /// Indicates if the lock-on button is enabled.
        /// </summary>
        public bool lockOnButtonEnabled = false;

        /// <summary>
        /// The button used for lock-on.
        /// </summary>
        public ButtonPress lockOnButton;

        /// <summary>
        /// Indicates if lock-out functionality is enabled.
        /// </summary>
        public bool lockOutEnabled = false;

        /// <summary>
        /// The button used for lock-out.
        /// </summary>
        public ButtonPress lockOutButton;

        /// <summary>
        /// The type of target switching behavior.
        /// </summary>
        public TargetSwitchType targetSwitchType;

        /// <summary>
        /// The button used for switching targets.
        /// </summary>
        public ButtonPress switchButton;

        /// <summary>
        /// The speed of rotation when locking onto a target.
        /// </summary>
        public Fix64 rotationSpeed; //TODO
    }

    /// <summary>
    /// Class containing options for move lock-on behavior.
    /// </summary>
    [Serializable]
    public class MoveLockOnOptions : ICloneable
    {
        /// <summary>
        /// The frame at which the lock-on becomes active.
        /// </summary>
        public int activeFramesBegin;

        /// <summary>
        /// The frame at which the lock-on ends.
        /// </summary>
        public int activeFramesEnds;

        /// <summary>
        /// The type of target switching behavior.
        /// </summary>
        public TargetSwitchType targetSwitchType;

        /// <summary>
        /// The speed of rotation when locking onto a target.
        /// </summary>
        public Fix64 rotationSpeed; //TODO

        /// <summary>
        /// Creates a clone of the current MoveLockOnOptions instance.
        /// </summary>
        /// <returns>A new instance of MoveLockOnOptions that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
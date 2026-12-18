using FPLibrary;

namespace UFE3D
{
    /// <summary>
    /// Represents a record of a sequence of button presses and the associated charge time.
    /// </summary>
    public class ButtonSequenceRecord
    {
        #region trackable definitions

        /// <summary>
        /// An array of button presses that make up the sequence.
        /// </summary>
        public ButtonPress[] buttonPresses;

        /// <summary>
        /// The time taken to charge the button sequence.
        /// </summary>
        public Fix64 chargeTime;

        #endregion

        /// <summary>
        /// Initializes a new instance of the <see cref="ButtonSequenceRecord"/> class.
        /// </summary>
        /// <param name="buttonPresses">The array of button presses.</param>
        /// <param name="chargeTime">The charge time for the button sequence.</param>
        public ButtonSequenceRecord(ButtonPress[] buttonPresses, Fix64 chargeTime)
        {
            this.buttonPresses = buttonPresses;
            this.chargeTime = chargeTime;
        }
    }
}
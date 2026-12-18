using System;

namespace UFE3D
{
    /// <summary>
    /// Represents user data in a networked environment, including various variable types and values.
    /// Implements the ICloneable interface for cloning instances of NetworkUserData.
    /// </summary>
    [Serializable]
    public class NetworkUserData : ICloneable
    {
        /// <summary>
        /// The name of the variable.
        /// </summary>
        public string variableName;

        /// <summary>
        /// The type of the server variable.
        /// </summary>
        public ServerVariableType variableType;

        /// <summary>
        /// The float value associated with the variable.
        /// </summary>
        public float floatValue;

        /// <summary>
        /// The integer value associated with the variable.
        /// </summary>
        public int intValue;

        /// <summary>
        /// The string value associated with the variable.
        /// </summary>
        public string stringValue;

        /// <summary>
        /// The boolean value associated with the variable.
        /// </summary>
        public bool boolValue;

        /// <summary>
        /// The update type for the server variable.
        /// </summary>
        public ServerVariableUpdateType variableUpdateType;

        /// <summary>
        /// The matchmaking filter type.
        /// </summary>
        public MatchMakingFilterType matchMakingFilterType;

        /// <summary>
        /// A boolean representation specific to UFE.
        /// </summary>
        public UFEBoolean ufeBoolean;

        /// <summary>
        /// Clones the current instance of NetworkUserData.
        /// </summary>
        /// <returns>A new instance of NetworkUserData that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
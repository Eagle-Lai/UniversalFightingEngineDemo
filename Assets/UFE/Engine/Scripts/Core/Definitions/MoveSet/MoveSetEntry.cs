using System;

namespace UFE3D
{
    /// <summary>
    /// Represents an entry in a move set, containing information about the move's storage type,
    /// reference, and resource path.
    /// </summary>
    [Serializable]
    public class MoveSetEntry : ICloneable
    {
        /// <summary>
        /// The type of storage for the move set entry.
        /// </summary>
        public MoveSetStorageType storageType;

        /// <summary>
        /// If File Reference is selected, this is a reference to the move set information associated with this entry.
        /// </summary>
        public MoveSetInfo reference;

        /// <summary>
        /// if Resource Folder is selected, this is the resource path for the move set entry.
        /// </summary>
        public string resourcePath;

        /// <summary>
        /// Creates a clone of the current MoveSetEntry instance.
        /// </summary>
        /// <returns>A new instance of MoveSetEntry that is a copy of the current instance.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
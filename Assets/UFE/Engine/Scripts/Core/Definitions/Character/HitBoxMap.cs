using FPLibrary;

namespace UFE3D
{
    /// <summary>
    /// Represents a mapping of hitboxes for a character.
    /// Contains data for both auto-mapped and custom hitboxes.
    /// </summary>
    [System.Serializable]
    public class HitBoxMap
    {
        /// <summary>
        /// The body part associated with this hitbox.
        /// </summary>
        public BodyPart bodyPart;

        /// <summary>
        /// The position of the hitbox mapped on the Map Recorder.
        /// </summary>
        public FPVector mappedPosition;

        // Custom HitBox Data
        /*public int hitBoxIndex;
        public CollisionType collisionType;
        public HitBoxType type;
        public HitBoxShape shape;
        public FPVector cube;
        public Fix64 radius;*/
    }
}
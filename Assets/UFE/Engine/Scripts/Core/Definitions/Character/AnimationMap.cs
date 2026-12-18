using FPLibrary;

namespace UFE3D
{
    /// <summary>
    /// Represents a mapping of animations for a character, including frame information,
    /// associated hit box maps, and displacement data.
    /// </summary>
    [System.Serializable]
    public class AnimationMap
    {
        /// <summary>
        /// The frame number associated with this animation map.
        /// </summary>
        public int frame;

        /// <summary>
        /// An array of hit box maps that define the hit boxes for this animation.
        /// </summary>
        public HitBoxMap[] hitBoxMaps = new HitBoxMap[0];

        /// <summary>
        /// The displacement vector applied during this animation.
        /// </summary>
        public FPVector deltaDisplacement;
    }
}
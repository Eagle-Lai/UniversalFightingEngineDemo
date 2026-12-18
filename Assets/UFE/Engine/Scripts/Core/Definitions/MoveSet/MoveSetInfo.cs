using UnityEngine;
using UnityEngine.Scripting.APIUpdating;

namespace UFE3D
{
    /// <summary>
    /// Represents the information for a move set in the game.
    /// </summary>
    [MovedFrom(true, null, "UFE3D", "StanceInfo")]
    public class MoveSetInfo : VersionedRecord
    {
        /// <summary>
        /// The type of gameplay for this move set.
        /// </summary>
        public GameplayType gameplayType = GameplayType._2DFighter;

        /// <summary>
        /// The combat stance associated with this move set.
        /// </summary>
        public CombatStances combatStance = CombatStances.Stance1;

        /// <summary>
        /// Basic moves available in this move set.
        /// </summary>
        public BasicMoves basicMoves = new BasicMoves(); // Basic moves

        /// <summary>
        /// An array of attack moves in this move set.
        /// </summary>
        public MoveInfo[] attackMoves = new MoveInfo[0]; // List of attack moves

        /// <summary>
        /// Animation map data associated with this move set.
        /// </summary>
        public AnimationMapData AM_File; // List of animation maps

        /// <summary>
        /// Physics data related to this move set.
        /// </summary>
        public PhysicsData physics = new PhysicsData(); // Physics
    }
}
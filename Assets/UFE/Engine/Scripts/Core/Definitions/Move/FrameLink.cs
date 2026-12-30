using System;
using UnityEngine;

namespace UFE3D
{
    public enum AirLinkMode
    {
        Default,
        OnLanding,       // Buffer a standing target until the source touches down.
        ExtraOnConfirm   // One extra air move, only through this hit-confirm link.
    }

    /// <summary>
    /// Represents a link between moves in a fighting game, defining conditions and properties for linking moves.
    /// </summary>
    [Serializable]
    public class FrameLink : ICloneable
    {
        /// <summary>
        /// The type of link (e.g., hit confirm, counter move).
        /// </summary>
        public LinkType linkType = LinkType.NoConditions;

        /// <summary>
        /// Indicates if move buffering is allowed.
        /// </summary>
        public bool allowBuffer = true;

        /// <summary>
        /// Indicates if the link occurs on a strike.
        /// </summary>
        public bool onStrike = true;

        /// <summary>
        /// Indicates if the link occurs on a block.
        /// </summary>
        public bool onBlock = true;

        /// <summary>
        /// Indicates if the link occurs on a parry.
        /// </summary>
        public bool onParry = true;

        /// <summary>
        /// The frame at which the active link begins.
        /// </summary>
        public int activeFramesBegins;

        /// <summary>
        /// The frame at which the active link ends.
        /// </summary>
        public int activeFramesEnds;

        /// <summary>
        /// The type of counter move associated with this link.
        /// </summary>
        public CounterMoveType counterMoveType;

        /// <summary>
        /// The move info for the counter move filter.
        /// </summary>
        public MoveInfo counterMoveFilter;

        /// <summary>
        /// Indicates if hit impact is disabled.
        /// </summary>
        public bool disableHitImpact = true;

        /// <summary>
        /// Indicates if any hit strength is applicable.
        /// </summary>
        public bool anyHitStrength = true;

        /// <summary>
        /// The strength of the hit.
        /// </summary>
        public HitStrengh hitStrength;

        /// <summary>
        /// Indicates if any stroke hit box is applicable.
        /// </summary>
        public bool anyStrokeHitBox = true;

        /// <summary>
        /// The type of hit box associated with this link.
        /// </summary>
        public HitBoxType hitBoxType;

        /// <summary>
        /// Indicates if any hit type is applicable.
        /// </summary>
        public bool anyHitType = true;

        /// <summary>
        /// The type of hit associated with this link.
        /// </summary>
        public HitType hitType;

        /// <summary>
        /// Indicates if inputs should be ignored.
        /// </summary>
        public bool ignoreInputs;

        /// <summary>
        /// Indicates if player conditions should be ignored.
        /// </summary>
        public bool ignorePlayerConditions;

        /// <summary>
        /// Indicates if gauge conditions should be ignored.
        /// </summary>
        public bool ignoreGauge;

        /// <summary>
        /// The frame at which the next move starts after this link.
        /// </summary>
        public int nextMoveStartupFrame = 1;

        /// <summary>
        /// An array of moves that can be linked.
        /// </summary>
        public MoveInfo[] linkableMoves = new MoveInfo[0];

        /// <summary>
        /// An array of character-specific moves.
        /// </summary>
        public CharacterSpecificMoves[] characterSpecificMoves = new CharacterSpecificMoves[0];

        #region trackable definitions
        /// <summary>
        /// Indicates if this link can be canceled.
        /// </summary>
        public bool cancelable { get; set; }
        #endregion

        /// <summary>
        /// Toggle for linkable moves.
        /// </summary>
        [HideInInspector] public bool linkableMovesToggle;

        /// <summary>
        /// Toggle for hit confirmation.
        /// </summary>
        [HideInInspector] public bool hitConfirmToggle;

        /// <summary>
        /// Toggle for counter moves.
        /// </summary>
        [HideInInspector] public bool counterMoveToggle;

        /// <summary>
        /// Indicates if character-specific moves should be used.
        /// </summary>
        public bool useCharacterMoves = false;

        public AirLinkMode airLink = AirLinkMode.Default;

        /// <summary>
        /// Clones the current FrameLink instance.
        /// </summary>
        /// <returns>A cloned instance of FrameLink.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}
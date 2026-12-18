using System;
using System.Collections.Generic;

namespace UFE3D
{
    /// <summary>
    /// Represents a collection of basic moves for a character in the game.
    /// Implements ICloneable to allow cloning of the BasicMoves instance.
    /// </summary>
    [System.Serializable]
    public class BasicMoves : ICloneable
    {
        /// <summary>
        /// Represents the idle state of the character.
        /// </summary>
        public BasicMoveInfo idle = new();

        /// <summary>
        /// Represents the forward movement of the character.
        /// </summary>
        public BasicMoveInfo moveForward = new();

        /// <summary>
        /// Represents the backward movement of the character.
        /// </summary>
        public BasicMoveInfo moveBack = new();

        /// <summary>
        /// Represents the sideways movement of the character.
        /// </summary>
        public BasicMoveInfo moveSideways = new();

        /// <summary>
        /// Represents the crouching state of the character.
        /// </summary>
        public BasicMoveInfo crouching = new();

        /// <summary>
        /// Represents the take-off action of the character.
        /// </summary>
        public BasicMoveInfo takeOff = new();

        /// <summary>
        /// Represents the straight jump action of the character.
        /// </summary>
        public BasicMoveInfo jumpStraight = new();

        /// <summary>
        /// Represents the backward jump action of the character.
        /// </summary>
        public BasicMoveInfo jumpBack = new();

        /// <summary>
        /// Represents the forward jump action of the character.
        /// </summary>
        public BasicMoveInfo jumpForward = new();

        /// <summary>
        /// Represents the straight fall action of the character.
        /// </summary>
        public BasicMoveInfo fallStraight = new();

        /// <summary>
        /// Represents the backward fall action of the character.
        /// </summary>
        public BasicMoveInfo fallBack = new();

        /// <summary>
        /// Represents the forward fall action of the character.
        /// </summary>
        public BasicMoveInfo fallForward = new();

        /// <summary>
        /// Represents the landing action of the character.
        /// </summary>
        public BasicMoveInfo landing = new();

        /// <summary>
        /// Represents the blocking crouching pose of the character.
        /// </summary>
        public BasicMoveInfo blockingCrouchingPose = new();

        /// <summary>
        /// Represents the blocking crouching hit action of the character.
        /// </summary>
        public BasicMoveInfo blockingCrouchingHit = new();

        /// <summary>
        /// Represents the blocking high pose of the character.
        /// </summary>
        public BasicMoveInfo blockingHighPose = new();

        /// <summary>
        /// Represents the blocking high hit action of the character.
        /// </summary>
        public BasicMoveInfo blockingHighHit = new();

        /// <summary>
        /// Represents the blocking low hit action of the character.
        /// </summary>
        public BasicMoveInfo blockingLowHit = new();

        /// <summary>
        /// Represents the blocking air pose of the character.
        /// </summary>
        public BasicMoveInfo blockingAirPose = new();

        /// <summary>
        /// Represents the blocking air hit action of the character.
        /// </summary>
        public BasicMoveInfo blockingAirHit = new();

        /// <summary>
        /// Represents the crouching parry action of the character.
        /// </summary>
        public BasicMoveInfo parryCrouching = new();

        /// <summary>
        /// Represents the high parry action of the character.
        /// </summary>
        public BasicMoveInfo parryHigh = new();

        /// <summary>
        /// Represents the low parry action of the character.
        /// </summary>
        public BasicMoveInfo parryLow = new();

        /// <summary>
        /// Represents the air parry action of the character.
        /// </summary>
        public BasicMoveInfo parryAir = new();

        /// <summary>
        /// Represents the ground bounce action of the character.
        /// </summary>
        public BasicMoveInfo groundBounce = new();

        /// <summary>
        /// Represents the standing wall bounce action of the character.
        /// </summary>
        public BasicMoveInfo standingWallBounce = new();

        /// <summary>
        /// Represents the standing wall bounce knockdown action of the character.
        /// </summary>
        public BasicMoveInfo standingWallBounceKnockdown = new();

        /// <summary>
        /// Represents the air wall bounce action of the character.
        /// </summary>
        public BasicMoveInfo airWallBounce = new();

        /// <summary>
        /// Represents the falling from ground bounce action of the character.
        /// </summary>
        public BasicMoveInfo fallingFromGroundBounce = new();

        /// <summary>
        /// Represents the falling from air hit action of the character.
        /// </summary>
        public BasicMoveInfo fallingFromAirHit = new();

        /// <summary>
        /// Represents the falling from standing action of the character.
        /// </summary>
        public BasicMoveInfo fallingFromStanding = new();

        /// <summary>
        /// Represents the fall down action of the character.
        /// </summary>
        public BasicMoveInfo fallDown = new();

        /// <summary>
        /// Represents the air recovery action of the character.
        /// </summary>
        public BasicMoveInfo airRecovery = new();

        /// <summary>
        /// Represents the crouching hit action of the character.
        /// </summary>
        public BasicMoveInfo getHitCrouching = new();

        /// <summary>
        /// Represents the high hit action of the character.
        /// </summary>
        public BasicMoveInfo getHitHigh = new();

        /// <summary>
        /// Represents the low hit action of the character.
        /// </summary>
        public BasicMoveInfo getHitLow = new();

        /// <summary>
        /// Represents the standing right hit action of the character.
        /// </summary>
        public BasicMoveInfo getHitStandingRight = new();

        /// <summary>
        /// Represents the standing left hit action of the character.
        /// </summary>
        public BasicMoveInfo getHitStandingLeft = new();

        /// <summary>
        /// Represents the high knockdown hit action of the character.
        /// </summary>
        public BasicMoveInfo getHitHighKnockdown = new();

        /// <summary>
        /// Represents the mid knockdown hit action of the character.
        /// </summary>
        public BasicMoveInfo getHitMidKnockdown = new();

        /// <summary>
        /// Represents the air hit action of the character.
        /// </summary>
        public BasicMoveInfo getHitAir = new();

        /// <summary>
        /// Represents the crumple hit action of the character.
        /// </summary>
        public BasicMoveInfo getHitCrumple = new();

        /// <summary>
        /// Represents the knock back hit action of the character.
        /// </summary>
        public BasicMoveInfo getHitKnockBack = new();

        /// <summary>
        /// Represents the sweep hit action of the character.
        /// </summary>
        public BasicMoveInfo getHitSweep = new();

        /// <summary>
        /// Represents the stand up action of the character.
        /// </summary>
        public BasicMoveInfo standUp = new();

        /// <summary>
        /// Represents the stand up from air hit action of the character.
        /// </summary>
        public BasicMoveInfo standUpFromAirHit = new();

        /// <summary>
        /// Represents the stand up from knock back action of the character.
        /// </summary>
        public BasicMoveInfo standUpFromKnockBack = new();

        /// <summary>
        /// Represents the stand up from standing high hit action of the character.
        /// </summary>
        public BasicMoveInfo standUpFromStandingHighHit = new();

        /// <summary>
        /// Represents the stand up from standing mid hit action of the character.
        /// </summary>
        public BasicMoveInfo standUpFromStandingMidHit = new();

        /// <summary>
        /// Represents the stand up from crumple action of the character.
        /// </summary>
        public BasicMoveInfo standUpFromCrumple = new();

        /// <summary>
        /// Represents the stand up from sweep action of the character.
        /// </summary>
        public BasicMoveInfo standUpFromSweep = new();

        /// <summary>
        /// Represents the stand up from standing wall bounce action of the character.
        /// </summary>
        public BasicMoveInfo standUpFromStandingWallBounce = new();

        /// <summary>
        /// Represents the stand up from air wall bounce action of the character.
        /// </summary>
        public BasicMoveInfo standUpFromAirWallBounce = new();

        /// <summary>
        /// Represents the stand up from ground bounce action of the character.
        /// </summary>
        public BasicMoveInfo standUpFromGroundBounce = new();

        /// <summary>
        /// Represents the dizzy state of the character.
        /// </summary>
        public BasicMoveInfo standUpDizzy = new();

        /// <summary>
        /// Represents the intro action of the character.
        /// </summary>
        public BasicMoveInfo intro = new();

        /// <summary>
        /// Represents the action when the round is won by the character.
        /// </summary>
        public BasicMoveInfo roundWon = new();

        /// <summary>
        /// Represents the action when the time is out.
        /// </summary>
        public BasicMoveInfo timeOut = new();

        /// <summary>
        /// Represents the action when the game is won by the character.
        /// </summary>
        public BasicMoveInfo gameWon = new();

        /// <summary>
        /// Indicates whether movement is enabled for the character.
        /// </summary>
        public bool moveEnabled = true;

        /// <summary>
        /// Indicates whether jumping is enabled for the character.
        /// </summary>
        public bool jumpEnabled = true;

        /// <summary>
        /// Indicates whether crouching is enabled for the character.
        /// </summary>
        public bool crouchEnabled = true;

        /// <summary>
        /// Indicates whether blocking is enabled for the character.
        /// </summary>
        public bool blockEnabled = true;

        /// <summary>
        /// Indicates whether parrying is enabled for the character.
        /// </summary>
        public bool parryEnabled = true;

        /// <summary>
        /// A dictionary mapping BasicMoveInfo to BasicMoveReference.
        /// </summary>
        public Dictionary<BasicMoveInfo, BasicMoveReference> basicMoveDictionary;

        /// <summary>
        /// Initializes a new instance of the BasicMoves class and updates the move dictionary.
        /// </summary>
        public BasicMoves()
        {
            UpdateDictionary();
        }

        /// <summary>
        /// Updates the basic move dictionary with the current basic moves and their references.
        /// </summary>
        public void UpdateDictionary(bool assignReferences = true)
        {
            basicMoveDictionary = new Dictionary<BasicMoveInfo, BasicMoveReference>
            {
                { idle, BasicMoveReference.Idle },
                { moveForward, BasicMoveReference.MoveForward },
                { moveBack, BasicMoveReference.MoveBack },
                { moveSideways, BasicMoveReference.MoveSideways },
                { crouching, BasicMoveReference.Crouching },
                { takeOff, BasicMoveReference.TakeOff },
                { jumpStraight, BasicMoveReference.JumpStraight },
                { jumpBack, BasicMoveReference.JumpBack },
                { jumpForward, BasicMoveReference.JumpForward },
                { fallStraight, BasicMoveReference.FallStraight },
                { fallBack, BasicMoveReference.FallBack },
                { fallForward, BasicMoveReference.FallForward },
                { landing, BasicMoveReference.Landing },
                { blockingCrouchingPose, BasicMoveReference.BlockingCrouchingPose },
                { blockingCrouchingHit, BasicMoveReference.BlockingCrouchingHit },
                { blockingHighPose, BasicMoveReference.BlockingHighPose },
                { blockingHighHit, BasicMoveReference.BlockingHighHit },
                { blockingLowHit, BasicMoveReference.BlockingLowHit },
                { blockingAirPose, BasicMoveReference.BlockingAirPose },
                { blockingAirHit, BasicMoveReference.BlockingAirHit },
                { parryCrouching, BasicMoveReference.ParryCrouching },
                { parryHigh, BasicMoveReference.ParryHigh },
                { parryLow, BasicMoveReference.ParryLow },
                { parryAir, BasicMoveReference.ParryAir },
                { groundBounce, BasicMoveReference.StageGroundBounce },
                { standingWallBounce, BasicMoveReference.StageStandingWallBounce },
                { standingWallBounceKnockdown, BasicMoveReference.StageStandingWallBounceKnockdown },
                { airWallBounce, BasicMoveReference.StageAirWallBounce },
                { fallDown, BasicMoveReference.FallDownDefault },
                { fallingFromAirHit, BasicMoveReference.FallDownFromAirJuggle },
                { fallingFromGroundBounce, BasicMoveReference.FallDownFromGroundBounce },
                { fallingFromStanding, BasicMoveReference.FallDownFromStanding },
                { airRecovery, BasicMoveReference.AirRecovery },
                { getHitCrouching, BasicMoveReference.HitCrouching },
                { getHitHigh, BasicMoveReference.HitStandingHigh },
                { getHitLow, BasicMoveReference.HitStandingLow },
                { getHitStandingRight, BasicMoveReference.HitStandingRight },
                { getHitStandingLeft, BasicMoveReference.HitStandingLeft },
                { getHitHighKnockdown, BasicMoveReference.HitStandingHighKnockdown },
                { getHitMidKnockdown, BasicMoveReference.HitStandingMidKnockdown },
                { getHitAir, BasicMoveReference.HitAirJuggle },
                { getHitCrumple, BasicMoveReference.HitCrumple },
                { getHitKnockBack, BasicMoveReference.HitKnockBack },
                { getHitSweep, BasicMoveReference.HitSweep },
                { standUp, BasicMoveReference.StandUpDefault },
                { standUpFromAirHit, BasicMoveReference.StandUpFromAirJuggle },
                { standUpFromKnockBack, BasicMoveReference.StandUpFromKnockBack },
                { standUpFromStandingHighHit, BasicMoveReference.StandUpFromStandingHighHit },
                { standUpFromStandingMidHit, BasicMoveReference.StandUpFromStandingMidHit },
                { standUpFromCrumple, BasicMoveReference.StandUpFromCrumple },
                { standUpFromSweep, BasicMoveReference.StandUpFromSweep },
                { standUpFromStandingWallBounce, BasicMoveReference.StandUpFromStandingWallBounce },
                { standUpFromAirWallBounce, BasicMoveReference.StandUpFromAirWallBounce },
                { standUpFromGroundBounce, BasicMoveReference.StandUpFromGroundBounce },
                { standUpDizzy, BasicMoveReference.Dizzy },
                { intro, BasicMoveReference.Intro },
                { roundWon, BasicMoveReference.RoundWon },
                { timeOut, BasicMoveReference.TimeOut },
                { gameWon, BasicMoveReference.GameWon }
            };

            // Deserialization rebuilds the lookup without changing the authored move references.
            if (!assignReferences) return;
            foreach (KeyValuePair<BasicMoveInfo, BasicMoveReference> dic in basicMoveDictionary)
            {
                dic.Key.reference = dic.Value;
            }
        }

        /// <summary>
        /// Retrieves the BasicMoveInfo associated with a given BasicMoveReference.
        /// </summary>
        /// <param name="basicMoveReference">The BasicMoveReference to look up.</param>
        /// <returns>The corresponding BasicMoveInfo, or null if not found.</returns>
        public BasicMoveInfo GetBasicMoveInfo(BasicMoveReference basicMoveReference)
        {
            foreach (var dic in basicMoveDictionary)
            {
                if (dic.Value == basicMoveReference)
                    return dic.Key;
            }
            return null;
        }

        /// <summary>
        /// Creates a clone of the current BasicMoves instance.
        /// </summary>
        /// <returns>A cloned instance of BasicMoves.</returns>
        public object Clone()
        {
            return CloneObject.Clone(this);
        }
    }
}

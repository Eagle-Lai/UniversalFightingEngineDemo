using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public class UFEAssetsBulkActions : EditorWindow
    {
        private static GlobalInfo globalInfo;
        private static UFE3D.CharacterInfo characterInfo;
        private static MoveInfo moveInfo;

        private static bool RetrieveSelection()
        {
            globalInfo = null;
            characterInfo = null;
            moveInfo = null;
            GameConfig.ConfigRecord[] selection = ExcelConfig.Filter(typeof(GlobalInfo), SelectionMode.Assets);
            if (selection.Length > 0)
            {
                if (selection[0] == null) return false;
                globalInfo = (GlobalInfo)selection[0];

            }
            selection = ExcelConfig.Filter(typeof(UFE3D.CharacterInfo), SelectionMode.Assets);
            if (selection.Length > 0)
            {
                if (selection[0] == null) return false;
                characterInfo = (UFE3D.CharacterInfo)selection[0];

            }
            selection = ExcelConfig.Filter(typeof(MoveInfo), SelectionMode.Assets);
            if (selection.Length > 0)
            {
                if (selection[0] == null) return false;
                moveInfo = (MoveInfo)selection[0];
            }

            if (globalInfo == null && characterInfo == null && moveInfo == null)
            {
                EditorUtility.DisplayDialog("UFE Upgrade", "Must be a valid UFE file", "Ok");
                return false;
            }

            return true;
        }

        [MenuItem("Assets/UFE/Bulk Actions/Moves/Set all 'Reset Previous Forces' to TRUE")]
        public static void UpdateSelfAppliedForces()
        {
            ExecuteMoveAction(UpdateSelfAppliedForces);
        }

        public static void UpdateSelfAppliedForces(MoveInfo moveInfo)
        {
            foreach (AppliedForce appliedForce in moveInfo.appliedForces)
            {
                appliedForce.resetPreviousHorizontal = true;
                appliedForce.resetPreviousVertical = true;
            }

            foreach (Hit hit in moveInfo.hits)
            {
                hit.resetPreviousHorizontal = true;
                hit.resetPreviousHorizontalPush = true;
                hit.resetPreviousVertical = true;
                hit.resetPreviousVerticalPush = true;
                hit.resetWallBounceHorizontalPush = true;
                hit.resetWallBounceVerticalPush = true;
                hit.resetGroundBounceHorizontalPush = true;
                hit.resetGroundBounceVerticalPush = true;
            }

            ExcelConfig.Dirty(moveInfo);
        }


        [MenuItem("Assets/UFE/Bulk Actions/Moves/Auto detect 'A.I. Definition'")]
        public static void SetAIDefinition()
        {
            ExecuteMoveAction(SetAIDefinition);
        }

        private static void SetAIDefinition(MoveInfo moveInfo)
        {
            AIDefinitionsOptionsUI.AutoDetectAIDefinitions(moveInfo);
            ExcelConfig.Dirty(moveInfo);
        }


        [MenuItem("Assets/UFE/Bulk Actions/Moves/Toggle all 'Invert On Right Side'")]
        public static void SetBoxesInvertRightSide()
        {
            ExecuteMoveAction(SetInvertRightSideToFalse);
        }

        private static void SetInvertRightSideToFalse(MoveInfo moveInfo)
        {
            foreach (Hit hit in moveInfo.hits)
            {
                foreach (HurtBox hurtBox in hit.hurtBoxes)
                {
                    hurtBox.invertOffSetRightSide = !hurtBox.invertOffSetRightSide;
                }
            }
            ExcelConfig.Dirty(moveInfo);
        }

        [MenuItem("Assets/UFE/Bulk Actions/Save all moves")]
        public static void SaveAllMoveAssets()
        {
            ExecuteMoveAction(SaveMove);
        }

        private static void SaveMove(MoveInfo moveInfo)
        {
            ExcelConfig.Dirty(moveInfo);
        }

        private static void ExecuteMoveAction(System.Action<MoveInfo> action)
        {
            if (!RetrieveSelection()) return;

            EditorUtility.DisplayProgressBar("UFE Asset Update", "Loading Asset Definitions", 5);

            GameConfig.ConfigRecord[] selection = ExcelConfig.Filter(typeof(MoveInfo), SelectionMode.Assets);
            if (selection.Length > 0)
            {
                foreach (var move in selection)
                {
                    action((MoveInfo)move);
                }
            }
            else if (globalInfo != null)
            {
                foreach (UFE3D.CharacterInfo character in globalInfo.characters)
                {
                    if (character == null) continue;
                    List<MoveSetInfo> loadedMoveSet = LoadMoveSet(character);
                    foreach (MoveSetInfo moveSet in loadedMoveSet)
                    {
                        foreach (MoveInfo move in moveSet.attackMoves)
                        {
                            action(move);
                        }
                    }
                }
            }
            else if (characterInfo != null)
            {
                List<MoveSetInfo> loadedMoveSet = LoadMoveSet(characterInfo);
                foreach (MoveSetInfo moveSet in loadedMoveSet)
                {
                    foreach (MoveInfo move in moveSet.attackMoves)
                    {
                        action(move);
                    }
                }
            }
            else if (moveInfo != null)
            {
                action(moveInfo);
            }

            EditorUtility.ClearProgressBar();
            ExcelConfig.SaveAll();

            AssetDatabase.SaveAssets();
            //AssetDatabase.ForceReserializeAssets();
        }

        private static List<MoveSetInfo> LoadMoveSet(UFE3D.CharacterInfo characterInfo)
        {
            List<MoveSetInfo> loadedMoveSets = new List<MoveSetInfo>();
            foreach (MoveSetEntry moveSetEntry in characterInfo.moveSetReferences)
            {
                if (moveSetEntry.storageType == MoveSetStorageType.FileReference)
                {
                    loadedMoveSets.Add(moveSetEntry.reference);
                }
                else if (moveSetEntry.storageType == MoveSetStorageType.ResourcesFolder)
                {
                    loadedMoveSets.Add(ExcelConfig.Store.MoveSet(moveSetEntry.resourcePath));
                }
            }

            return loadedMoveSets;
        }
    }
}
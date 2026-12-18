using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public class MoveSetEditorWindow : UFEEditorWindow
    {
        public static MoveSetEditorWindow window;
        public static MoveSetInfo sentMoveSetInfo;

        public MoveSetInfo moveSetInfo;

        private bool autoSave;
        private bool enabledBasicMovesToggle;
        private bool basicMovesToggle;
        private bool attackMovesToggle;
        private bool physicsToggle;

        private string moveSearch = "";
        private ListOrder moveListOrder = ListOrder.Ascending;

        #region public class methods
        [MenuItem("Window/UFE/Move Set Editor", false, 2)]
        public static void Initialize()
        {
            Initialize(true);
        }

        public static void Initialize(bool newWindow)
        {
            if (newWindow)
                window = EditorWindow.CreateInstance<MoveSetEditorWindow>();
            else
                window = EditorWindow.GetWindow<MoveSetEditorWindow>(false, "Move Set Editor", true);

            window.Show();
            window.Populate();
        }

        #endregion

        #region public instance methods
        public override void Populate()
        {
            base.Populate();

            if (sentMoveSetInfo != null)
            {
                ExcelConfig.Select(sentMoveSetInfo);
                moveSetInfo = sentMoveSetInfo;
                sentMoveSetInfo = null;

                if (lockSelection && moveSetInfo != null)
                    MoveSetEditorWindow.Initialize(true);
            }

            if (lockSelection && moveSetInfo != null)
                return;

            this.titleContent = new GUIContent("Move Set", (Texture)Resources.Load("Icons/MoveSet"));


            GameConfig.ConfigRecord[] selection = ExcelConfig.Filter(typeof(MoveSetInfo), SelectionMode.Assets);
            if (selection.Length > 0 && selection[0] != null)
            {
                moveSetInfo = (MoveSetInfo)selection[0];
            }
        }
        #endregion

        #region EditorWindow methods
        public override void OnGUI()
        {
            base.OnGUI();
            if (moveSetInfo == null)
            {
                GUILayout.BeginHorizontal("GroupBox");
                GUILayout.Label("Select a Move Set file\nor create a new one.", UFEEditorUIStyle.LabelStyle);
                GUILayout.EndHorizontal();
                EditorGUILayout.Space();
                if (GUILayout.Button("Create new Move Set"))
                    ExcelConfig.Create<MoveSetInfo>();

                moveSetInfo = (MoveSetInfo)ExcelConfig.Field("Or open an existing one:", moveSetInfo, typeof(MoveSetInfo), false);
                return;
            }

            moveSetInfo = (MoveSetInfo)UFEGUILayout.EditorHeader(moveSetInfo, ref autoSave);

            EditorGUILayout.BeginVertical(UFEEditorUIStyle.TitleStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    EditorGUILayout.LabelField("", moveSetInfo.name, UFEEditorUIStyle.TitleGUIStyle, GUILayout.Height(32));
                    UFEGUILayout.PaneOptions("character:moveSet");
                    lockSelection = GUILayout.Toggle(lockSelection, GUIContent.none, UFEEditorUIStyle.LockButtonStyle);
                }
                EditorGUILayout.EndHorizontal();
            }
            EditorGUILayout.EndVertical();

            scrollPos = EditorGUILayout.BeginScrollView(scrollPos);
            {
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
                {
#if !UFE_LITE && !UFE_BASIC
                    EditorGUIUtility.labelWidth = 120;
                    moveSetInfo.gameplayType = (GameplayType)UFEEditorGUILayout.EnumPopup("Gameplay Type:", moveSetInfo.gameplayType, moveSetInfo);
                    EditorGUIUtility.labelWidth = 150;
#endif
                    moveSetInfo.combatStance = (CombatStances)UFEEditorGUILayout.EnumPopup("Stance Number:", moveSetInfo.combatStance, moveSetInfo);


#if !UFE_LITE && !UFE_BASIC && !UFE_STANDARD
                    moveSetInfo.AM_File = (AnimationMapData)UFEEditorGUILayout.ObjectField("Animation Maps File:", moveSetInfo.AM_File, typeof(AnimationMapData), moveSetInfo);
#endif
                }
                EditorGUILayout.EndVertical();

                // Physics Options
                PhysicsOptionsUI.Edit(
                    ref physicsToggle,
                    moveSetInfo,
                    null,
                    moveSetInfo.physics,
                    true,
                    "Physics Override"
                );


                // Basic Moves Options
                BasicMovesOptionsUI.Edit(
                    ref basicMovesToggle,
                    ref enabledBasicMovesToggle,
                    moveSetInfo
                );


                // Special Moves Options
                SpecialMovesOptionsUI.Edit(
                    ref attackMovesToggle,
                    ref moveSearch,
                    ref moveListOrder,
                    moveSetInfo
                );
            }
            EditorGUILayout.EndScrollView();


            Repaint();

            if (GUI.changed)
                ExcelConfig.Changed(moveSetInfo,autoSave);
        }
        #endregion
    }
}

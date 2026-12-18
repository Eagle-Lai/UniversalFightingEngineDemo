using System.Collections.Generic;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace UFE3D
{
    public class UFEWizard : EditorWindow
    {
        public static UFEWizard instance;

        public static bool DisableWizard
        {
            get => EditorPrefs.GetBool("UFEWizard_Disable", false);
            set => EditorPrefs.SetBool("UFEWizard_Disable", value);
        }

        private Texture2D BackgroundImage
        {
            get
            {
                return (Texture2D)Resources.Load("UFEWizBg");
            }
        }

        [InitializeOnLoadMethod]
        public static void InitializeOnLoadMethod()
        {
            // Check if the wizard should be disabled.
            if (DisableWizard || SessionState.GetBool("UFE_WELCOME", false) || EditorApplication.isPlaying || EditorApplication.isPlayingOrWillChangePlaymode) return;

            SessionState.SetBool("UFE_WELCOME", true);
            EditorApplication.delayCall += Initialize;
        }

        [MenuItem("Window/UFE/UFE Wizard", false, 7)]
        public static void Initialize()
        {
            instance = GetWindow<UFEWizard>();
            if (instance == null) instance = CreateInstance<UFEWizard>();

            instance.titleContent = new GUIContent("UFE Wizard");
            instance.minSize = new Vector2(360, 572);
            instance.maxSize = new Vector2(360, 572);
            instance.Show();
        }

        protected virtual void OnGUI()
        {
            ShowWizard();
        }

        protected virtual void ShowWizard()
        {
            GUILayout.Space(15);

            // Title
            this.TitleBox("Welcome to UFE 2!", BackgroundImage);

            EditorGUILayout.BeginVertical(new GUIStyle() { padding = new RectOffset(10, 10, 10, 10) });

            // Wizard Welcome
            GUILayout.Label("If this is your first time using Universal Fighting Engine, this window should help you get started.", new GUIStyle("Label") { wordWrap = true });

            // Demos
            GUILayout.Space(15);
            GUILayout.Label("Demos", EditorStyles.boldLabel);
            DemoButton("2D Fighter", "Open 2D Fighter Demo Scene", "Assets/UFE/Demos/_2DFighter/Demo 2D Fighter.unity");
            DemoButton("3D Fighter 1", "Open 3D Fighter Demo 1 Scene (Wide View)", "Assets/UFE/Demos/_3DFighter/Demo 3D Fighter (Type 1).unity");
            DemoButton("3D Fighter 2", "Open 3D Fighter Demo 2 Scene (Third-Person View)", "Assets/UFE/Demos/_3DFighter/Demo 3D Fighter (Type 2).unity");
            DemoButton("3D Arena", "Open 3D Arena Demo Scene", "Assets/UFE/Demos/_3DArena/Demo 3D Arena.unity");

            // Settings
            GUILayout.Space(15);
            GUILayout.Label("Settings", EditorStyles.boldLabel);
            if (GUILayout.Button(new GUIContent("Open Global Editor", (Texture)Resources.Load("Icons/Global"), "Open Global Editor for the 2D Fighter Demo")))
            {
                GlobalEditorWindow.sentGlobalInfo = ExcelConfig.Store.Get<GlobalInfo>("4120f6edaf1b99241ada749c9cad9205");
                GlobalEditorWindow.Initialize();
            }
            if (GUILayout.Button(new GUIContent("Open Character Editor", (Texture)Resources.Load("Icons/Character"), "Open Character Editor with the 'Robot Kyle' profile (2D Fighter Demo)")))
            {
                CharacterEditorWindow.sentCharacterInfo = ExcelConfig.Store.Get<UFE3D.CharacterInfo>("573f29652f969dd429ee24d097b56bc0");
                CharacterEditorWindow.Initialize();
            }
            if (GUILayout.Button(new GUIContent("Open Move Set Editor", (Texture)Resources.Load("Icons/MoveSet"), "Open Move Set Editor for 'Robot Kyle' (2D Fighter Demo)")))
            {
                MoveSetEditorWindow.sentMoveSetInfo = ExcelConfig.Store.Get<MoveSetInfo>("acc33cb21e1f87e438b2ee6e372f8587");
                MoveSetEditorWindow.Initialize();
            }
            if (GUILayout.Button(new GUIContent("Open Move Editor", (Texture)Resources.Load("Icons/Move"), "Open Move Editor with Robot Kyle's 'Standing Heavy Punch' move (2D Fighter Demo)")))
            {
                MoveEditorWindow.sentMoveInfo = ExcelConfig.Store.Get<MoveInfo>("4b9d5ea5671119d4880ef55ab362d82f");
                MoveEditorWindow.Initialize(true);
            }
            if (GUILayout.Button(new GUIContent("Open Hitbox Editor", (Texture)Resources.Load("Icons/Hitboxes"), "Open Hitbox Editor with Ellen's 'Crouching' animation (2D Fighter Demo)")))
            {
                HitBoxEditorWindow.sentAnimatorInfo = ExcelConfig.Store.Get<CustomHitBoxesInfo>("ca55e971fecfd2a4ea41e8fb7c175dfe");
                HitBoxEditorWindow.Initialize(true);
            }
#if !UFE_LITE
            if (GUILayout.Button(new GUIContent("Open A.I. Editor", (Texture)Resources.Load("Icons/A.I."), "Open 'Rushdown' AI Instruction Set")))
            {
                AIEditorWindow.sentAIInfo = ExcelConfig.Store.Get<AIInfo>("381a98fe3348ea640801d8072511a960");
                AIEditorWindow.Initialize();
            }
#else
        EditorGUI.BeginDisabledGroup(true);
        GUILayout.Button(new GUIContent("Open A.I. Editor", (Texture)Resources.Load("Icons/A.I."), "Option not available on UFE Lite. Use Global -> A.I. Options instead"));
        EditorGUI.EndDisabledGroup();
#endif

            // Documentation
            GUILayout.Space(15);
            GUILayout.Label("Help", EditorStyles.boldLabel);
            if (GUILayout.Button(new GUIContent("Video Tutorials", "Open Youtube Channel")))
            {
                Application.OpenURL("https://www.youtube.com/c/Ufe3d");
            }
            if (GUILayout.Button(new GUIContent("Documentation Website", "Open Documentation Website")))
            {
                Application.OpenURL("https://www.ufe3d.com");
            }

            // Community
            GUILayout.Space(15);
            GUILayout.Label("Community", EditorStyles.boldLabel);
            if (GUILayout.Button(new GUIContent("Join our Discord", "Online support for UFE (Mind Studios)")))
            {
                Application.OpenURL("https://discord.gg/U8UfuAPAw8");
            }

            GUILayout.Space(30);

            EditorGUIUtility.labelWidth = 200;
            EditorGUILayout.BeginHorizontal();
            DisableWizard = EditorGUILayout.Toggle(DisableWizard, GUILayout.Width(20)); // Checkbox on the left
            EditorGUILayout.LabelField(new GUIContent("Don't show this window on startup", "Go to 'Window -> UFE -> UFE Wizard' to reopen this tab"));
            EditorGUILayout.EndHorizontal();

            GUILayout.EndVertical();
        }

        private static void DemoButton(string label, string tooltip, string path)
        {
            if (SceneManager.GetActiveScene().path == path)
            {
                if (EditorApplication.isPlaying)
                {
                    if (GUILayout.Button(new GUIContent("Stop Demo", "Exit Play Mode")))
                    {
                        EditorApplication.ExitPlaymode();
                    }
                }
                else
                {
                    if (GUILayout.Button(new GUIContent("Play " + label + " Demo", "Enter Play Mode")))
                    {
                        EditorApplication.EnterPlaymode();
                    }
                }
            }
            else
            {
                EditorGUI.BeginDisabledGroup(EditorApplication.isPlaying || !System.IO.File.Exists(path));
                {
                    if (GUILayout.Button(new GUIContent("Open " + label + " Demo", tooltip)))
                    {
                        EditorSceneManager.OpenScene(path);
                    }
                }
                EditorGUI.EndDisabledGroup();
            }
        }

        private void TitleBox(string title, Texture2D bgIcon)
        {
            GUIStyle bgStyle = EditorGUIUtility.isProSkin ? new GUIStyle(GUI.skin.GetStyle("Label")) : new GUIStyle(GUI.skin.GetStyle("WhiteLabel"));
            bgStyle.padding = new RectOffset(10, 10, 10, 10);
            bgStyle.fontSize = 22;
            bgStyle.fontStyle = FontStyle.Bold;
            bgStyle.normal.background = bgIcon;

            EditorGUILayout.BeginHorizontal();
            GUILayout.FlexibleSpace();
            EditorGUILayout.EndHorizontal();
            Rect scale = GUILayoutUtility.GetLastRect();
            scale.height = 44;

            GUI.Label(scale, title, bgStyle);
            GUILayout.Space(scale.height - 20);
#if UFE_LITE
            GUILayout.Label("Lite", new GUIStyle("Label") { alignment = TextAnchor.MiddleRight, fontStyle = FontStyle.Bold });
#elif UFE_BASIC
            GUILayout.Label("Basic", new GUIStyle("Label") { alignment = TextAnchor.MiddleRight, fontStyle = FontStyle.Bold });
#elif UFE_STANDARD
            GUILayout.Label("Standard", new GUIStyle("Label") { alignment = TextAnchor.MiddleRight, fontStyle = FontStyle.Bold });
#elif UFE_PRO
            GUILayout.Label("PRO", new GUIStyle("Label") { alignment = TextAnchor.MiddleRight, fontStyle = FontStyle.Bold });
#else
            GUILayout.Label("Source", new GUIStyle("Label") { alignment = TextAnchor.MiddleRight, fontStyle = FontStyle.Bold });
#endif
        }
    }
}
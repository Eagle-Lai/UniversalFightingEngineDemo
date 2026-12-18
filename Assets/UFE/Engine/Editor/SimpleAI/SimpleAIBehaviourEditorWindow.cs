using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public class SimpleAIBehaviourEditorWindow : UFEEditorWindow
    {
        #region public class properties
        public static SimpleAIBehaviourEditorWindow window;
        public SimpleAIBehaviour behaviour;
        #endregion

        #region private class properties
        private bool autoSave;
        #endregion

        #region public class methods
        [MenuItem("Window/UFE/Simple AI Editor", false, 5)]
        public static void Initialize()
        {
            Initialize(true);
        }

        public static void Initialize(bool newWindow)
        {
            if (newWindow)
                window = EditorWindow.CreateInstance<SimpleAIBehaviourEditorWindow>();
            else
                window = EditorWindow.GetWindow<SimpleAIBehaviourEditorWindow>(false, "Simple AI Editor", true);

            window.Show();
            window.Populate();
        }

        #endregion

        #region public instance methods
        public override void Populate()
        {
            base.Populate();
            this.titleContent = new GUIContent("Simple A.I.", (Texture)Resources.Load("Icons/Simple_A.I."));


            GameConfig.ConfigRecord[] selection = ExcelConfig.Filter(typeof(SimpleAIBehaviour), SelectionMode.Assets);
            if (selection.Length > 0 && selection[0] != null)
            {
                behaviour = (SimpleAIBehaviour)selection[0];
            }
        }
        #endregion

        #region EditorWindow methods

        public override void OnGUI()
        {
            if (behaviour == null)
            {
                GUILayout.BeginHorizontal("GroupBox");
                GUILayout.Label("Select a Simple AI file\nor create a new one.", UFEEditorUIStyle.LabelStyle);
                GUILayout.EndHorizontal();
                EditorGUILayout.Space();
                if (GUILayout.Button("Create new Simple AI"))
                    ExcelConfig.Create<SimpleAIBehaviour>();

                behaviour = (SimpleAIBehaviour)ExcelConfig.Field("Or open an existing one:", behaviour, typeof(SimpleAIBehaviour), false);
                return;
            }

            string title = behaviour.name;

            behaviour = (SimpleAIBehaviour)UFEGUILayout.EditorHeader(behaviour, ref autoSave);

            EditorGUILayout.BeginVertical(UFEEditorUIStyle.TitleStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    EditorGUILayout.LabelField("", behaviour.simpleAIName == "" ? title : behaviour.simpleAIName, UFEEditorUIStyle.TitleGUIStyle, GUILayout.Height(32));
                    UFEGUILayout.PaneOptions("global:simpleai");
                }
                EditorGUILayout.EndHorizontal();
            }
            EditorGUILayout.EndVertical();


            EditorGUILayout.Space();
            EditorGUILayout.Space();

            scrollPos = EditorGUILayout.BeginScrollView(scrollPos);
            {
                behaviour.simpleAIName = UFEEditorGUILayout.TextField("Name:", behaviour.simpleAIName, behaviour);

                //		EditorGUILayout.Space();
                //		EditorGUILayout.Space();

                EditorGUILayout.LabelField("Steps (" + behaviour.steps.Length + "):");
                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                {
                    for (int j = 0; j < behaviour.steps.Length; ++j)
                    {
                        SimpleAIStep step = behaviour.steps[j];
                        EditorGUILayout.Space();

                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginHorizontal();
                            {
                                step.showInInspector = UFEEditorGUILayout.Foldout(step.showInInspector, "Step " + (j + 1), behaviour);
                                if (GUILayout.Button("", "PaneOptions"))
                                {
                                    UFEGUILayout.PaneOptions<SimpleAIStep>(behaviour, behaviour.steps, step, delegate (SimpleAIStep[] newElement) { behaviour.steps = newElement; });
                                }
                            }
                            EditorGUILayout.EndHorizontal();

                            if (step.showInInspector)
                            {
                                EditorGUI.indentLevel += 1;
                                step.frames = Mathf.Max(1, UFEEditorGUILayout.IntField("Repeat for X frames:", step.frames, behaviour));
                                EditorGUILayout.LabelField("Buttons Pressed (" + step.buttons.Length + "):");
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                {
                                    for (int k = 0; k < step.buttons.Length; ++k)
                                    {
                                        EditorGUILayout.Space();
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.ArrayElementStyle);
                                        {
                                            EditorGUILayout.Space();
                                            EditorGUILayout.BeginHorizontal();
                                            {
                                                step.buttons[k] = (ButtonPress)UFEEditorGUILayout.EnumPopup("Button:", step.buttons[k], behaviour);
                                                if (GUILayout.Button("", "PaneOptions"))
                                                {
                                                    UFEGUILayout.PaneOptions<ButtonPress>(behaviour, step.buttons, step.buttons[k], delegate (ButtonPress[] newElement) { step.buttons = newElement; });
                                                }
                                            }
                                            EditorGUILayout.EndHorizontal();
                                            EditorGUILayout.Space();
                                        }
                                        EditorGUILayout.EndVertical();
                                    }

                                    if (UFEGUILayout.StyledButton("New Button", behaviour))
                                    {
                                        step.buttons = UFEGUILayout.AddElement<ButtonPress>(step.buttons, ButtonPress.Forward);
                                    }
                                }
                                EditorGUILayout.EndVertical();

                                EditorGUI.indentLevel -= 1;
                            }
                            EditorGUILayout.Space();
                        }
                        EditorGUILayout.EndVertical();
                    }

                    EditorGUILayout.Space();
                    if (UFEGUILayout.StyledButton("New Step", behaviour))
                    {
                        behaviour.steps = UFEGUILayout.AddElement<SimpleAIStep>(behaviour.steps, new SimpleAIStep());
                    }

                }
                EditorGUILayout.EndVertical();
            }
            EditorGUILayout.EndScrollView();


            Repaint();

            if (GUI.changed)
                ExcelConfig.Changed(behaviour,autoSave);
        }
        #endregion
    }
}

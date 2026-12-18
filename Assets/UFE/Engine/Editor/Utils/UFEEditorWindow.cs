using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public class UFEEditorWindow : EditorWindow
    {
        #region public static properties
        public static string editorName;
        #endregion

        #region public instance properties
        public Vector2 scrollPos;
        public bool lockSelection;
        #endregion

        #region public class methods
        public virtual void Populate()
        {
            UFEEditorUIStyle.Init();
        }

        public virtual void OnGUI()
        {
            // These definitions must be in the OnGUI method
            UFEEditorUIStyle.LockButtonStyle = new GUIStyle();
            UFEEditorUIStyle.LockButtonStyle = "IN LockButton";

            UFEEditorUIStyle.TitleGUIStyle = new GUIStyle();
            var titleFont = Resources.Load<Font>("EditorFont");
            if (titleFont != null)
            {
                UFEEditorUIStyle.TitleGUIStyle.font = titleFont;
            }
            UFEEditorUIStyle.TitleGUIStyle.fontSize = 30;
            UFEEditorUIStyle.TitleGUIStyle.alignment = TextAnchor.UpperCenter;
            UFEEditorUIStyle.TitleGUIStyle.normal.textColor = Color.white;
            UFEEditorUIStyle.TitleGUIStyle.hover.textColor = Color.white;
        }
        #endregion

        #region EditorWindow methods
        void OnSelectionChange()
        {
            Populate();
            Repaint();
        }

        void OnEnable()
        {
            Populate();
        }

        void OnFocus()
        {
            Populate();
        }
        #endregion
    }
}
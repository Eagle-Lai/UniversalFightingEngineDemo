using UnityEngine;

namespace UFE3D
{
    public static class UFEEditorUIStyle
    {
        public static string TitleStyle;
        public static string LabelStyle;
        public static string AddButtonStyle;
        public static string BorderBarStyle;
        public static string RootGroupStyle;
        public static string SubGroupStyle;
        public static string ArrayElementStyle;
        public static string SubArrayElementStyle;
        public static string ToggleStyle;
        public static string FoldStyle;
        public static string EnumStyle;
        public static string FillBarStyle1;
        public static string FillBarStyle2;
        public static string FillBarStyle3;
        public static string FillBarStyle4;
        public static string FillBarStyle5;
        public static GUIStyle LockButtonStyle = new GUIStyle();
        public static GUIStyle LabelGUIStyle = new GUIStyle();
        public static GUIStyle TitleGUIStyle = new GUIStyle();
        public static GUIContent HelpGUIContent = new GUIContent();

        static UFEEditorUIStyle()
        {
            Init();
        }

        public static void Init()
        {
            // Style Definitions
            TitleStyle = "MeTransOffRight";
            LabelStyle = "CN EntryInfo";
            AddButtonStyle = "CN CountBadge";
            RootGroupStyle = "GroupBox";
            SubGroupStyle = "ObjectFieldThumb";
            ArrayElementStyle = "FrameBox";
            SubArrayElementStyle = "HelpBox";
            FoldStyle = "Foldout";
            EnumStyle = "MiniPopup";
            ToggleStyle = "BoldToggle";
            BorderBarStyle = "ProgressBarBack";
            FillBarStyle1 = "ProgressBarBar";
            FillBarStyle2 = "flow node 2 on";
            FillBarStyle3 = "flow node 4 on";
            FillBarStyle4 = "flow node 6 on";
            FillBarStyle5 = "flow node 5 on";

            LabelGUIStyle = new GUIStyle();
            LabelGUIStyle.alignment = TextAnchor.MiddleCenter;
            LabelGUIStyle.fontStyle = FontStyle.Bold;
            LabelGUIStyle.normal.textColor = Color.white;

            HelpGUIContent.text = "";
            HelpGUIContent.tooltip = "Open Live Docs";
        }
    }
}
using FPLibrary;
using System;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class UFEEditorGUILayout
    {
        public static bool Toggle(string label, bool value, object parentObj)
        {
            EditorGUI.BeginChangeCheck();
            bool newBool = EditorGUILayout.Toggle(label, value, UFEEditorUIStyle.ToggleStyle);
            if (EditorGUI.EndChangeCheck())
            {
                if (parentObj != null)
                {
                    ExcelConfig.Dirty(parentObj);
                    ExcelConfig.Record(parentObj, label.Replace(":", string.Empty));
                }
            }
            return newBool;
        }

        public static bool Foldout(bool value, string label, object parentObj)
        {
            EditorGUI.BeginChangeCheck();
            bool newBool = EditorGUILayout.Foldout(value, label, UFEEditorUIStyle.FoldStyle);
            if (EditorGUI.EndChangeCheck())
            {
                if (parentObj != null)
                {
                    ExcelConfig.Dirty(parentObj);
                    string newLabel = label.Replace(":", string.Empty);
                    newLabel += newBool ? " (expanded)" : " (collapsed)";
                    ExcelConfig.Record(parentObj, newLabel);
                }
            }
            return newBool;
        }

        public static string TextField(string label, string value, object parentObj, params GUILayoutOption[] options)
        {
            EditorGUI.BeginChangeCheck();
            string newValue = EditorGUILayout.TextField(label, value, options);
            if (EditorGUI.EndChangeCheck())
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, label.Replace(":", string.Empty));
            }
            return newValue;
        }

        public static int IntField(string label, int value, object parentObj)
        {
            EditorGUI.BeginChangeCheck();
            int newValue = EditorGUILayout.IntField(label, value);
            if (EditorGUI.EndChangeCheck())
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, label.Replace(":", string.Empty));
            }
            return newValue;
        }

        public static int IntSlider(string label, int value, int leftValue, int rightValue, object parentObj, params GUILayoutOption[] options)
        {
            EditorGUI.BeginChangeCheck();
            int newValue = EditorGUILayout.IntSlider(label, value, leftValue, rightValue, options);
            if (EditorGUI.EndChangeCheck())
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, label.Replace(":", string.Empty));
            }
            return newValue;
        }

        public static Fix64 Slider(string label, Fix64 value, Fix64 leftValue, Fix64 rightValue, object parentObj)
        {
            EditorGUI.BeginChangeCheck();
            Fix64 newValue = (Fix64)EditorGUILayout.Slider(label, (float)value, (float)leftValue, (float)rightValue);
            if (EditorGUI.EndChangeCheck())
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, label.Replace(":", string.Empty));
            } else return value;
            return newValue;
        }

        public static Fix64 Fix64Field(string label, Fix64 value, object parentObj, params GUILayoutOption[] options)
        {
            EditorGUI.BeginChangeCheck();
            Fix64 newValue = (Fix64)EditorGUILayout.FloatField(label, (float)value, options);
            if (EditorGUI.EndChangeCheck())
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, label.Replace(":", string.Empty));
            } else return value;
            return newValue;
        }

        public static Enum EnumPopup(string label, Enum value, object parentObj)
        {
            EditorGUI.BeginChangeCheck();
            Enum newValue = EditorGUILayout.EnumPopup(label, value, UFEEditorUIStyle.EnumStyle);
            if (EditorGUI.EndChangeCheck())
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, label.Replace(":", string.Empty));
            }
            return newValue;
        }

        public static FPVector FPVectorField(string label, FPVector value, object parentObj)
        {
            EditorGUI.BeginChangeCheck();
            FPVector newValue = FPVector.ToFPVector(EditorGUILayout.Vector3Field(label, value.ToVector()));
            if (EditorGUI.EndChangeCheck())
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, label.Replace(":", string.Empty));
            } else return value;
            return newValue;
        }

        public static Vector3 Vector3Field(string label, Vector3 value, object parentObj)
        {
            EditorGUI.BeginChangeCheck();
            Vector3 newValue = EditorGUILayout.Vector3Field(label, value);
            if (EditorGUI.EndChangeCheck())
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, label.Replace(":", string.Empty));
            }
            return newValue;
        }

        public static FPVector FPVector2Field(string label, FPVector value, object parentObj)
        {
            EditorGUI.BeginChangeCheck();
            FPVector newValue = FPVector.ToFPVector(EditorGUILayout.Vector2Field(label, value.ToVector2()));
            if (EditorGUI.EndChangeCheck())
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, label.Replace(":", string.Empty));
            } else return value;
            return newValue;
        }

        public static Vector2 Vector2Field(string label, Vector2 value, object parentObj)
        {
            EditorGUI.BeginChangeCheck();
            Vector2 newValue = EditorGUILayout.Vector2Field(label, value);
            if (EditorGUI.EndChangeCheck())
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, label.Replace(":", string.Empty));
            }
            return newValue;
        }

        public static FPRect FPRectField(string label, FPRect value, object parentObj)
        {
            EditorGUI.BeginChangeCheck();
            Rect newValue = EditorGUILayout.RectField(label, value.ToRect());
            if (EditorGUI.EndChangeCheck())
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, label.Replace(":", string.Empty));
            } else return value;
            return new FPRect(newValue);
        }

        public static Rect RectField(string label, Rect value, object parentObj)
        {
            EditorGUI.BeginChangeCheck();
            Rect newValue = EditorGUILayout.RectField(label, value);
            if (EditorGUI.EndChangeCheck())
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, label.Replace(":", string.Empty));
            }
            return newValue;
        }

        public static FPRect ToggleRectField(string label, FPRect value, bool DisableUpperRow, object parentObj)
        {
            // Store the previous label width
            float prevLabelWidth = EditorGUIUtility.labelWidth;

            // Begin drawing the "Rectangle" label
            EditorGUILayout.LabelField(label);

            EditorGUI.indentLevel += 1;
            EditorGUILayout.BeginHorizontal();
            {
                // Disable X and Y inputs if "Use Render Bounds" is checked
                EditorGUI.BeginDisabledGroup(DisableUpperRow);
                {
                    EditorGUIUtility.labelWidth = 58;
                    value.x = UFEEditorGUILayout.Fix64Field("X", (float)value.x, parentObj, GUILayout.MinWidth(160));
                    EditorGUIUtility.labelWidth = 12;
                    EditorGUI.indentLevel -= 3;
                    value.y = UFEEditorGUILayout.Fix64Field("Y", (float)value.y, parentObj, GUILayout.MinWidth(120));
                    EditorGUI.indentLevel += 3;
                }
                EditorGUI.EndDisabledGroup();
            }
            EditorGUILayout.EndHorizontal();

            EditorGUILayout.BeginHorizontal();
            {
                // W and H fields remain enabled
                EditorGUIUtility.labelWidth = 58;
                value.width = UFEEditorGUILayout.Fix64Field("W", (float)value.width, parentObj, GUILayout.MinWidth(160));
                EditorGUIUtility.labelWidth = 12;
                EditorGUI.indentLevel -= 3;
                value.height = UFEEditorGUILayout.Fix64Field("H", (float)value.height, parentObj, GUILayout.MinWidth(120));
                EditorGUI.indentLevel += 3;
            }
            EditorGUILayout.EndHorizontal();
            EditorGUI.indentLevel -= 1;

            // Restore the previous label width
            EditorGUIUtility.labelWidth = prevLabelWidth;

            // Assign the modified rect back
            return value;
        }

        public static Color ColorField(string label, Color value, object parentObj)
        {
            EditorGUI.BeginChangeCheck();
            Color newValue = EditorGUILayout.ColorField(label, value);
            if (EditorGUI.EndChangeCheck())
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, label.Replace(":", string.Empty));
            }
            return newValue;
        }

        public static object ObjectField(string label, object value, Type type, object parentObj, params GUILayoutOption[] options)
        {
            EditorGUI.BeginChangeCheck();
            object newValue = ExcelConfig.Field(label, value, type, true, options);
            if (EditorGUI.EndChangeCheck())
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, label.Replace(":", string.Empty));
            }
            return newValue;
        }

        public static object ObjectField(object value, Type type, object parentObj, params GUILayoutOption[] options)
        {
            EditorGUI.BeginChangeCheck();
            object newValue = ExcelConfig.Field(value, type, true, options);
            if (EditorGUI.EndChangeCheck())
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, "Image Update");
            }
            return newValue;
        }
    }
}
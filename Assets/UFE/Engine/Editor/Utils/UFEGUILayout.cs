using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class UFEGUILayout
    {
        public static GameConfig.ConfigRecord EditorHeader(GameConfig.ConfigRecord file, ref bool autoSave)
        {
            return ExcelConfig.Header(file, ref autoSave);
        }

        public static void DisableableSlider(string description, ref bool toggle, ref float slider, float minValue, float maxValue)
        {
            EditorGUILayout.BeginHorizontal();
            {
                toggle = EditorGUILayout.Toggle(toggle, GUILayout.Width(40));
                EditorGUI.BeginDisabledGroup(!toggle);
                {
                    slider = EditorGUILayout.Slider(description, slider, minValue, maxValue);
                }
                EditorGUI.EndDisabledGroup();
            }
            EditorGUILayout.EndHorizontal();
        }

        public static void SubGroupTitle(string name)
        {
            Texture2D originalBackground = GUI.skin.box.normal.background;
            GUI.skin.box.normal.background = Texture2D.grayTexture;

            GUILayout.Box("", GUILayout.ExpandWidth(true), GUILayout.Height(1));
            EditorGUILayout.BeginHorizontal();
            GUILayout.FlexibleSpace();
            GUILayout.Label(name);
            GUILayout.FlexibleSpace();
            EditorGUILayout.EndHorizontal();
            GUILayout.Box("", GUILayout.ExpandWidth(true), GUILayout.Height(1));

            GUI.skin.box.normal.background = originalBackground;
        }

        public static bool StyledButton(string label, object parentObj = null)
        {
            EditorGUILayout.Space();
            GUILayoutUtility.GetRect(1, 20);
            EditorGUILayout.BeginHorizontal();
            GUILayout.FlexibleSpace();
            bool clickResult = GUILayout.Button(label, UFEEditorUIStyle.AddButtonStyle);
            GUILayout.FlexibleSpace();
            EditorGUILayout.EndHorizontal();
            EditorGUILayout.Space();

            if (parentObj != null && clickResult)
            {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, label);
            }

            return clickResult;
        }

        public static void StyledMarker(string label, int[] locations, int maxValue, int indentLevel, Rect position)
        {
            if (indentLevel == 1) indentLevel++;
            int indentSpacing = 25 * indentLevel;

            EditorGUILayout.Space();
            EditorGUILayout.Space();
            Rect tempRect = GUILayoutUtility.GetRect(1, 20);
            Rect rect = new Rect(indentSpacing, tempRect.y, position.width - indentSpacing - 60, 20);

            // Border
            GUI.Box(rect, "", UFEEditorUIStyle.BorderBarStyle);

            // Overlay
            foreach (int i in locations)
            {
                float xPos = (rect.width / maxValue * i) + rect.x;
                if (xPos + 5 > rect.width + rect.x) xPos -= 5;
                GUI.Box(new Rect(xPos, rect.y, 5, rect.height), new GUIContent(), UFEEditorUIStyle.FillBarStyle2);
            }

            // Text
            GUI.Label(rect, new GUIContent(label), UFEEditorUIStyle.LabelGUIStyle);

            tempRect = GUILayoutUtility.GetRect(1, 20);
        }

        public static void StyledMarker(string label, Vector3[] locations, int maxValue, int indentLevel, bool fillBounds, int maxCastingFrame, Rect position, MoveInfo moveInfo)
        {
            if (indentLevel == 1) indentLevel++;
            int indentSpacing = 25 * indentLevel;

            EditorGUILayout.Space();
            EditorGUILayout.Space();
            Rect tempRect = GUILayoutUtility.GetRect(1, 20);
            Rect rect = new Rect(indentSpacing, tempRect.y, position.width - indentSpacing - 60, 20);

            // Border
            GUI.Box(rect, "", UFEEditorUIStyle.BorderBarStyle);

            if (fillBounds && locations.Length > 0 && locations[0].x > 0)
            {
                float firstLeftPos = rect.width / maxValue * locations[0].x;
                GUI.Box(new Rect(rect.x, rect.y, firstLeftPos, rect.height), new GUIContent(), UFEEditorUIStyle.FillBarStyle3);
            }

            // Overlay
            float fillLeftPos = 0;
            float fillRightPos = 0;
            float lastLocation = 0;
            foreach (Vector3 i in locations)
            {
                lastLocation = i.y;
                fillLeftPos = (rect.width / maxValue * i.x) + rect.x;
                fillRightPos = (rect.width / maxValue * i.y) + rect.x;

                float fillWidth = fillRightPos - fillLeftPos;

                if (i.z > 0)
                {
                    GUI.Box(new Rect(fillLeftPos, rect.y, fillWidth, rect.height), new GUIContent(), UFEEditorUIStyle.FillBarStyle5);
                }
                else
                {
                    GUI.Box(new Rect(fillLeftPos, rect.y, fillWidth, rect.height), new GUIContent(), UFEEditorUIStyle.FillBarStyle2);
                }
            }

            if (fillBounds && locations.Length > 0 && lastLocation < maxValue)
            {
                float fillWidth = rect.width - fillRightPos + rect.x;
                GUI.Box(new Rect(fillRightPos, rect.y, fillWidth, rect.height), new GUIContent(), UFEEditorUIStyle.FillBarStyle4);
            }

            // Text
            GUI.Label(rect, new GUIContent(label), UFEEditorUIStyle.LabelGUIStyle);

            if (fillBounds && locations.Length > 0)
            {
                EditorGUILayout.Space();
                GUILayout.BeginHorizontal(UFEEditorUIStyle.SubArrayElementStyle);
                {
                    UFEEditorUIStyle.LabelGUIStyle.normal.textColor = Color.yellow;
                    moveInfo.startUpFrames = locations[0].x <= 0 ? 0 : moveInfo.hits[0].activeFramesBegin;
                    GUILayout.Label("Start Up: " + moveInfo.startUpFrames, UFEEditorUIStyle.LabelGUIStyle);
                    UFEEditorUIStyle.LabelGUIStyle.normal.textColor = Color.cyan;
                    moveInfo.activeFrames = moveInfo.hits[^1].activeFramesEnds - moveInfo.hits[0].activeFramesBegin + 1;
                    GUILayout.Label("Active: " + moveInfo.activeFrames, UFEEditorUIStyle.LabelGUIStyle);
                    UFEEditorUIStyle.LabelGUIStyle.normal.textColor = Color.red;
                    moveInfo.recoveryFrames = lastLocation >= maxValue ? 0 : (maxCastingFrame - moveInfo.hits[^1].activeFramesEnds);
                    GUILayout.Label("Recovery: " + moveInfo.recoveryFrames, UFEEditorUIStyle.LabelGUIStyle);
                }
                GUILayout.EndHorizontal();
            }
            UFEEditorUIStyle.LabelGUIStyle.normal.textColor = Color.white;

            tempRect = GUILayoutUtility.GetRect(1, 20);
        }

        public static void StyledMinMaxSlider(string label, ref int minValue, ref int maxValue, int minLimit, int maxLimit, int indentLevel, Rect position, bool hideSlider = false)
        {
            int indentSpacing = 25 * indentLevel;
            EditorGUILayout.Space();
            EditorGUILayout.Space();

            if (minValue < 0) minValue = 0;
            if (maxValue < 2) maxValue = 2;
            if (maxValue > maxLimit) maxValue = maxLimit;
            if (minValue == maxValue) minValue--;
            float minValueFloat = minValue;
            float maxValueFloat = maxValue;
            float minLimitFloat = minLimit;
            float maxLimitFloat = maxLimit;

            Rect tempRect = GUILayoutUtility.GetRect(1, 10);

            Rect rect = new Rect(indentSpacing, tempRect.y, position.width - indentSpacing - 60, 20);
            float fillLeftPos = (rect.width / maxLimitFloat * minValueFloat) + rect.x;
            float fillRightPos = (rect.width / maxLimitFloat * maxValueFloat) + rect.x;
            float fillWidth = fillRightPos - fillLeftPos;

            // Border
            GUI.Box(rect, "", UFEEditorUIStyle.BorderBarStyle);

            // Overlay
            GUI.Box(new Rect(fillLeftPos, rect.y, fillWidth, rect.height), new GUIContent(), UFEEditorUIStyle.FillBarStyle1);

            // Text
            UFEEditorUIStyle.LabelGUIStyle.alignment = TextAnchor.UpperCenter;
            GUI.Label(rect, label + " between " + Mathf.Floor(minValueFloat) + " and " + Mathf.Floor(maxValueFloat), UFEEditorUIStyle.LabelGUIStyle);
            UFEEditorUIStyle.LabelGUIStyle.alignment = TextAnchor.MiddleCenter;

            // Slider
            rect.y += 10;
            rect.x = indentLevel * 10;
            rect.width = position.width - (indentLevel * 10) - 60;

            if (!hideSlider) EditorGUI.MinMaxSlider(rect, ref minValueFloat, ref maxValueFloat, minLimitFloat, maxLimitFloat);
            minValue = (int)minValueFloat;
            maxValue = (int)maxValueFloat;

            tempRect = GUILayoutUtility.GetRect(1, 20);
        }

        public static void StyledMinMaxSlider(string label, ref float minValue, ref float maxValue, float minLimit, float maxLimit, int indentLevel, Rect position, bool hideSlider = false)
        {
            int indentSpacing = 25 * indentLevel;
            EditorGUILayout.Space();
            EditorGUILayout.Space();

            if (minValue < 0) minValue = 0;
            if (maxValue < .1f) maxValue = .1f;
            if (maxValue > maxLimit) maxValue = maxLimit;
            if (minValue == maxValue) minValue -= .1f;
            float minValueFloat = minValue;
            float maxValueFloat = maxValue;
            float minLimitFloat = minLimit;
            float maxLimitFloat = maxLimit;

            Rect tempRect = GUILayoutUtility.GetRect(1, 10);

            Rect rect = new Rect(indentSpacing, tempRect.y, position.width - indentSpacing - 60, 20);
            float fillLeftPos = (rect.width / maxLimitFloat * minValueFloat) + rect.x;
            float fillRightPos = (rect.width / maxLimitFloat * maxValueFloat) + rect.x;
            float fillWidth = fillRightPos - fillLeftPos;

            // Border
            GUI.Box(rect, "", UFEEditorUIStyle.BorderBarStyle);

            // Overlay
            GUI.Box(new Rect(fillLeftPos, rect.y, fillWidth, rect.height), new GUIContent(), UFEEditorUIStyle.FillBarStyle1);

            // Text
            UFEEditorUIStyle.LabelGUIStyle.alignment = TextAnchor.UpperCenter;
            GUI.Label(rect, label + " between " + String.Format("{0:0.00}", minValueFloat) + " and " + String.Format("{0:0.00}", maxValueFloat), UFEEditorUIStyle.LabelGUIStyle);
            UFEEditorUIStyle.LabelGUIStyle.alignment = TextAnchor.MiddleCenter;

            // Slider
            rect.y += 10;
            rect.x = indentLevel * 10;
            rect.width = position.width - (indentLevel * 10) - 60;

            if (!hideSlider) EditorGUI.MinMaxSlider(rect, ref minValueFloat, ref maxValueFloat, minLimitFloat, maxLimitFloat);
            minValue = minValueFloat;
            maxValue = maxValueFloat;

            tempRect = GUILayoutUtility.GetRect(1, 20);
        }

        public static void ResetSceneView()
        {
            EditorCamera.SetPosition(Vector3.up);
            EditorCamera.SetRotation(Quaternion.identity);
            EditorCamera.SetOrthographic(true);
        }

        public static void UrlButton(string smLabel, string url)
        {
            if (GUILayout.Button(smLabel, GUILayout.Width(18), GUILayout.Height(18)))
            {
                Application.OpenURL(url);
            }
        }

        public static void PaneOptions(string helpLink)
        {
            if (GUILayout.Button("", "PaneOptions"))
            {
                GenericMenu toolsMenu = new();
                /*
                toolsMenu.AddDisabledItem(new GUIContent("Copy Values"));
                toolsMenu.AddDisabledItem(new GUIContent("Paste Values"));
                toolsMenu.AddSeparator("");
                */
                toolsMenu.AddItem(new GUIContent("Help"), false, delegate () { Application.OpenURL($"http://www.ufe3d.com/doku.php/{helpLink}"); });
                toolsMenu.ShowAsContext();
                EditorGUIUtility.ExitGUI();
            }
        }

        /// <summary>
        /// This method is used to create a context menu for a list of elements. It allows the user to move elements up or down, move them to the top or bottom, copy, paste, duplicate and remove them.
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="elements"></param>
        /// <param name="element"></param>
        /// <param name="callback"></param>
        public static void PaneOptions<T>(object parentObj, T[] elements, T element, Action<T[]> callback, bool disableMove = false)
        {
            if (elements == null || elements.Length == 0) return;
            GenericMenu toolsMenu = new();

            if (disableMove || (elements[0] != null && elements[0].Equals(element)) || (elements[0] == null && element == null) || elements.Length == 1)
            {
                toolsMenu.AddDisabledItem(new GUIContent("Move Up"));
                toolsMenu.AddDisabledItem(new GUIContent("Move To Top"));
            }
            else
            {
                toolsMenu.AddItem(new GUIContent("Move Up"), false, delegate () {
                    ExcelConfig.Dirty(parentObj);
                    ExcelConfig.Record(parentObj, "Move Element"); 
                    callback(MoveElement<T>(elements, element, -1)); 
                });
                toolsMenu.AddItem(new GUIContent("Move To Top"), false, delegate () {
                    ExcelConfig.Dirty(parentObj);
                    ExcelConfig.Record(parentObj, "Move Element"); 
                    callback(MoveElement<T>(elements, element, -elements.Length)); 
                });
            }
            if (disableMove || (elements[^1] != null && elements[^1].Equals(element)) || elements.Length == 1)
            {
                toolsMenu.AddDisabledItem(new GUIContent("Move Down"));
                toolsMenu.AddDisabledItem(new GUIContent("Move To Bottom"));
            }
            else
            {
                toolsMenu.AddItem(new GUIContent("Move Down"), false, delegate () {
                    ExcelConfig.Dirty(parentObj);
                    ExcelConfig.Record(parentObj, "Move Element"); callback(MoveElement<T>(elements, element, 1)); 
                });
                toolsMenu.AddItem(new GUIContent("Move To Bottom"), false, delegate () {
                    ExcelConfig.Dirty(parentObj);
                    ExcelConfig.Record(parentObj, "Move Element"); 
                    callback(MoveElement<T>(elements, element, elements.Length)); 
                });
            }

            toolsMenu.AddSeparator("");

            if (element != null && element is System.ICloneable)
            {
                toolsMenu.AddItem(new GUIContent("Copy"), false, delegate () { callback(CopyElement<T>(elements, element)); });
            }
            else
            {
                toolsMenu.AddDisabledItem(new GUIContent("Copy"));
            }

            if (element != null && CloneObject.objCopy != null && CloneObject.objCopy.GetType() == typeof(T))
            {
                toolsMenu.AddItem(new GUIContent("Paste"), false, delegate () {
                    ExcelConfig.Dirty(parentObj);
                    ExcelConfig.Record(parentObj, "Paste Element"); 
                    callback(PasteElement<T>(elements, element)); });
            }
            else
            {
                toolsMenu.AddDisabledItem(new GUIContent("Paste"));
            }

            toolsMenu.AddSeparator("");

            if (element is not ICloneable)
            {
                toolsMenu.AddDisabledItem(new GUIContent("Duplicate"));
            }
            else
            {
                toolsMenu.AddItem(new GUIContent("Duplicate"), false, delegate () {
                    ExcelConfig.Dirty(parentObj);
                    ExcelConfig.Record(parentObj, "Duplicate Element"); 
                    callback(DuplicateElement<T>(elements, element)); 
                });
            }
            toolsMenu.AddItem(new GUIContent("Remove"), false, delegate () {
                ExcelConfig.Dirty(parentObj);
                ExcelConfig.Record(parentObj, "Remove Element"); 
                callback(RemoveElement<T>(elements, element)); 
            });

            toolsMenu.ShowAsContext();
            EditorGUIUtility.ExitGUI();
        }

        public static void PaneOptions<T>(object parentObj, T element, Action<T> callback = null, string helpLink = null)
        {
            if (element == null) return;
            GenericMenu toolsMenu = new();

            if (element is ICloneable && callback != null)
            {
                toolsMenu.AddItem(new GUIContent("Copy Values"), false, delegate () { callback(CopyObject(element)); });
            }
            else
            {
                toolsMenu.AddDisabledItem(new GUIContent("Copy Values"));
            }

            if (element is ICloneable && callback != null && CloneObject.objCopy != null && CloneObject.objCopy.GetType() == element.GetType())
            {
                toolsMenu.AddItem(new GUIContent("Paste Values"), false, delegate () {
                    ExcelConfig.Dirty(parentObj);
                    ExcelConfig.Record(parentObj, "Paste Values");
                    callback(PasteObject<T>()); 
                });
            }
            else
            {
                toolsMenu.AddDisabledItem(new GUIContent("Paste Values"));
            }

            if (helpLink != null)
            {
                toolsMenu.AddSeparator("");
                toolsMenu.AddItem(new GUIContent("Help"), false, delegate () { Application.OpenURL($"http://www.ufe3d.com/doku.php/{helpLink}"); });
            }

            toolsMenu.ShowAsContext();
            EditorGUIUtility.ExitGUI();
        }

        public static void PaneOptions<T>(object parentObj, T[] element, Action<T[]> callback = null, string helpLink = null)
        {
            if (element == null) return;
            GenericMenu toolsMenu = new();

            if (element is ICloneable && callback != null)
            {
                toolsMenu.AddItem(new GUIContent("Copy List"), false, delegate () { callback(CopyList(element)); });
            }
            else
            {
                toolsMenu.AddDisabledItem(new GUIContent("Copy List"));
            }

            if (element is ICloneable && callback != null && CloneObject.objCopy != null && CloneObject.objCopy.GetType() == element.GetType())
            {
                toolsMenu.AddItem(new GUIContent("Paste List"), false, delegate () {
                    ExcelConfig.Dirty(parentObj);
                    ExcelConfig.Record(parentObj, "Paste List"); 
                    callback(PasteList<T>()); 
                });
            }
            else
            {
                toolsMenu.AddDisabledItem(new GUIContent("Paste List"));
            }

            if (helpLink != null)
            {
                toolsMenu.AddSeparator("");
                toolsMenu.AddItem(new GUIContent("Help"), false, delegate () { Application.OpenURL($"http://www.ufe3d.com/doku.php/{helpLink}"); });
            }

            toolsMenu.ShowAsContext();
            EditorGUIUtility.ExitGUI();
        }

        private static void MoveElementsInterface<T>(T[] elements, T element, Action<T[]> callback)
        {
            if (elements == null || elements.Length == 0) return;
            GenericMenu toolsMenu = new();

            if ((elements[0] != null && elements[0].Equals(element)) || (elements[0] == null && element == null) || elements.Length == 1)
            {
                toolsMenu.AddDisabledItem(new GUIContent("Move Up"));
                toolsMenu.AddDisabledItem(new GUIContent("Move To Top"));
            }
            else
            {
                toolsMenu.AddItem(new GUIContent("Move Up"), false, delegate () { callback(MoveElement<T>(elements, element, -1)); });
                toolsMenu.AddItem(new GUIContent("Move To Top"), false, delegate () { callback(MoveElement<T>(elements, element, -elements.Length)); });
            }
            if ((elements[^1] != null && elements[^1].Equals(element)) || elements.Length == 1)
            {
                toolsMenu.AddDisabledItem(new GUIContent("Move Down"));
                toolsMenu.AddDisabledItem(new GUIContent("Move To Bottom"));
            }
            else
            {
                toolsMenu.AddItem(new GUIContent("Move Down"), false, delegate () { callback(MoveElement<T>(elements, element, 1)); });
                toolsMenu.AddItem(new GUIContent("Move To Bottom"), false, delegate () { callback(MoveElement<T>(elements, element, elements.Length)); });
            }
        }

        public static T[] RemoveElement<T>(T[] elements, T element)
        {
            List<T> elementsList = new List<T>(elements);
            elementsList.Remove(element);
            return elementsList.ToArray();
        }

        public static T[] AddElement<T>(T[] elements, T element)
        {
            List<T> elementsList = new List<T>(elements);
            elementsList.Add(element);
            return elementsList.ToArray();
        }

        public static T[] CopyList<T>(T[] list)
        {
            CloneObject.objCopy = CloneObject.Clone(list);
            return list;
        }

        public static T[] PasteList<T>()
        {
            T[] list = (T[])CloneObject.objCopy;
            CloneObject.objCopy = null;
            return list;
        }

        public static T[] CopyElement<T>(T[] elements, T element)
        {
            CloneObject.objCopy = (element as ICloneable).Clone();
            return elements;
        }

        public static T[] PasteElement<T>(T[] elements, T element)
        {
            if (CloneObject.objCopy == null) return elements;
            List<T> elementsList = new List<T>(elements);
            elementsList.Insert(elementsList.IndexOf(element) + 1, (T)CloneObject.objCopy);
            CloneObject.objCopy = null;
            return elementsList.ToArray();
        }

        public static T CopyObject<T>(T element)
        {
            CloneObject.objCopy = (element as ICloneable).Clone();
            return element;
        }

        public static T PasteObject<T>()
        {
            T element = (T)CloneObject.objCopy;
            CloneObject.objCopy = null;
            return element;
        }

        public static T[] DuplicateElement<T>(T[] elements, T element)
        {
            List<T> elementsList = new List<T>(elements);
            elementsList.Insert(elementsList.IndexOf(element) + 1, (T)(element as ICloneable).Clone());
            return elementsList.ToArray();
        }

        public static T[] MoveElement<T>(T[] elements, T element, int steps)
        {
            List<T> elementsList = new List<T>(elements);
            int newIndex = Mathf.Clamp(elementsList.IndexOf(element) + steps, 0, elements.Length - 1);
            elementsList.Remove(element);
            elementsList.Insert(newIndex, element);
            return elementsList.ToArray();
        }

        /// <summary>
        /// This method is used to find a transform in a character's hierarchy. It will look for the transform in the character's children, and if it doesn't find it, it will look for it in the character's children's children, and so on.
        /// </summary>
        /// <param name="searchString"></param>
        /// <param name="character"></param>
        /// <returns></returns>
        public static Transform FindTransform(string searchString, GameObject character)
        {
            if (character == null) return null;
            Transform[] transformChildren = character.GetComponentsInChildren<Transform>();
            Transform found;
            foreach (Transform transformChild in transformChildren)
            {
                found = transformChild.Find("mixamorig:" + searchString);
                if (found == null) found = transformChild.Find(character.name + ":" + searchString);
                if (found == null) found = transformChild.Find(searchString);
                if (found != null) return found;
            }
            return null;
        }

        public static void EditScreen<T>(
            string label,
            ref T screen,
            Action<UFEScreen> openGUICanvasAction,
            object parentObj
        ) where T : UFEScreen
        {
            EditorGUILayout.BeginHorizontal();
            {
                screen = (T)UFEEditorGUILayout.ObjectField(label, screen, typeof(T), parentObj);
                if (GUILayout.Button("Open", GUILayout.Width(45)))
                {
                    openGUICanvasAction(screen);
                }
            }
            EditorGUILayout.EndHorizontal();
        }
    }
}
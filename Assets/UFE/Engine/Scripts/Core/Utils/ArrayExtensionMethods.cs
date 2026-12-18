using System;
using System.Collections.Generic;
using UnityEngine;

namespace UFE3D
{
    public static class ArrayExtensionMethods
    {
        public static T[] AddElement<T>(this T[] elements, T element)
        {
            List<T> elementsList = new List<T>(elements);
            elementsList.Add(element);
            return elementsList.ToArray();
        }

        public static T[] CopyElement<T>(this T[] elements, T element)
        {
            CloneObject.objCopy = (object)(element as ICloneable).Clone();
            return elements;
        }

        public static T[] DuplicateElement<T>(this T[] elements, T element)
        {
            List<T> elementsList = new List<T>(elements);
            elementsList.Insert(elementsList.IndexOf(element) + 1, (T)(element as ICloneable).Clone());
            return elementsList.ToArray();
        }

        public static T[] MoveElement<T>(this T[] elements, T element, int steps)
        {
            List<T> elementsList = new List<T>(elements);
            int newIndex = Mathf.Clamp(elementsList.IndexOf(element) + steps, 0, elements.Length - 1);
            elementsList.Remove(element);
            elementsList.Insert(newIndex, element);
            return elementsList.ToArray();
        }

        public static T[] PasteElement<T>(this T[] elements, T element)
        {
            if (CloneObject.objCopy == null) return elements;
            List<T> elementsList = new List<T>(elements);
            elementsList.Insert(elementsList.IndexOf(element) + 1, (T)CloneObject.objCopy);
            CloneObject.objCopy = null;
            return elementsList.ToArray();
        }

        public static T[] RemoveElement<T>(this T[] elements, T element)
        {
            List<T> elementsList = new List<T>(elements);
            elementsList.Remove(element);
            return elementsList.ToArray();
        }
    }
}
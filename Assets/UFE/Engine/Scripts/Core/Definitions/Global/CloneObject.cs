using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Reflection;
using System.Runtime.Serialization;
using System.Runtime.Serialization.Formatters.Binary;
using UnityEngine;

namespace UFE3D
{
    /// <summary>
    /// Provides methods for cloning objects, including support for serialization and reflection.
    /// </summary>
    [Serializable]
    public static class CloneObject
    {
        /// <summary>
        /// Holds a copy of an object.
        /// </summary>
        public static object objCopy;

        /// <summary>
        /// Holds a copy of an array of objects.
        /// </summary>
        public static object[] arrayCopy;

        /// <summary>
        /// Clones the specified target object using reflection.
        /// </summary>
        /// <param name="target">The object to clone.</param>
        /// <returns>A cloned object.</returns>
        public static object Clone(object target)
        {
            return ReflectionClone(target);
        }

        /// <summary>
        /// Clones the specified target object, optionally using serialization.
        /// </summary>
        /// <param name="target">The object to clone.</param>
        /// <param name="serialized">Indicates whether to use serialization for cloning.</param>
        /// <returns>A cloned object.</returns>
        public static object Clone(object target, bool serialized)
        {
            if (serialized) return SerializedClone(target);
            return ReflectionClone(target);
        }

        /// <summary>
        /// Clones the specified target object using serialization.
        /// </summary>
        /// <param name="target">The object to clone.</param>
        /// <returns>A cloned object.</returns>
        public static object SerializedClone(object target)
        {
            if (target == null) return null;

            using (Stream objectStream = new MemoryStream())
            {
                IFormatter formatter = new BinaryFormatter();
                formatter.Serialize(objectStream, target);
                objectStream.Seek(0, SeekOrigin.Begin);
                return formatter.Deserialize(objectStream);
            }
        }

        /// <summary>
        /// Clones an array of objects using reflection.
        /// </summary>
        /// <param name="target">The array to clone.</param>
        /// <returns>A cloned array of objects.</returns>
        public static object[] ReflectionCloneArray(object[] target)
        {
            object[] arrayObj = (object[])Array.CreateInstance(target.GetType().GetElementType(), target.Length);

            for (int i = 0; i < target.Length; i++)
            {
                if (target[i] == null
                    || target[i].GetType().IsEnum
                    || target[i].GetType().IsValueType
                    || target[i].GetType().IsGenericType
                    || target[i].GetType().Equals(typeof(String))
                    || target[i].GetType().IsSubclassOf(typeof(GameConfig.ConfigRecord)))
                {
                    // If its a simple element, use shallow copy
                    arrayObj[i] = target[i];
                }
                else
                {
                    // If its a complex interface, go deeper into recursion
                    arrayObj[i] = ReflectionClone(target[i]);
                }
            }

            return arrayObj;
        }

        /// <summary>
        /// Clones the specified target object using reflection.
        /// </summary>
        /// <param name="target">The object to clone.</param>
        /// <returns>A cloned object.</returns>
        public static object ReflectionClone(object target)
        {
            Type typeSource = target.GetType();

            // If its an array, identify and recurse each element
            if (typeSource.IsArray)
            {
                if (typeSource.GetElementType().IsEnum)
                {
                    var arrayObj = Array.CreateInstance(target.GetType().GetElementType(), (target as Array).Length);
                    Array.Copy(target as Array, arrayObj, (target as Array).Length);
                    return arrayObj;
                }
                else
                {
                    return ReflectionCloneArray((object[])target);
                }
            }
            else if (!typeSource.IsSerializable)
            {
                return target;
            }

            object newObj = Activator.CreateInstance(typeSource);
            FieldInfo[] fields = typeSource.GetFields();

            foreach (FieldInfo field in fields)
            {
                object fieldValue = field.GetValue(target);

                if (fieldValue == null
                    || field.FieldType.IsEnum
                    || field.FieldType.IsValueType
                    || field.FieldType.Equals(typeof(String))
                    || field.FieldType.GetInterface("ICloneable", true) == null
                    || field.FieldType.IsSubclassOf(typeof(GameConfig.ConfigRecord)))
                {
                    // If its a simple element, use shallow copy
                    field.SetValue(newObj, fieldValue);
                }
                else
                {
                    // If its a complex interface, go deeper into recursion
                    field.SetValue(newObj, ReflectionClone(fieldValue));
                }
            }
            return newObj;
        }

        /// <summary>
        /// Clones a dictionary of key-value pairs.
        /// </summary>
        /// <typeparam name="TKey">The type of the keys in the dictionary.</typeparam>
        /// <typeparam name="TValue">The type of the values in the dictionary.</typeparam>
        /// <param name="original">The original dictionary to clone.</param>
        /// <returns>A cloned dictionary.</returns>
        public static Dictionary<TKey, TValue> CloneDictionary<TKey, TValue>(Dictionary<TKey, TValue> original)
        {
            if (original == null) return null;
            Dictionary<TKey, TValue> ret = new Dictionary<TKey, TValue>(original.Count, original.Comparer);
            foreach (KeyValuePair<TKey, TValue> entry in original)
            {
                ret.Add(entry.Key, entry.Value);
            }
            return ret;
        }

        /// <summary>
        /// Clones a list of items.
        /// </summary>
        /// <typeparam name="T">The type of items in the list.</typeparam>
        /// <param name="original">The original list to clone.</param>
        /// <returns>A cloned list.</returns>
        public static List<T> CloneList<T>(List<T> original)
        {
            List<T> ret = new List<T>(original.Count);
            foreach (T entry in original)
            {
                ret.Add(entry);
            }
            return ret;
        }

        /// <summary>
        /// Clones a list of items of a specified type.
        /// </summary>
        /// <param name="original">The original list to clone.</param>
        /// <param name="T">The type of items in the list.</param>
        /// <returns>A cloned list.</returns>
        public static IList CloneList(IList original, Type T)
        {
            IList ret = Activator.CreateInstance(T) as IList;
            foreach (var entry in original)
            {
                ret.Add(entry);
            }
            return ret;
        }
    }
}
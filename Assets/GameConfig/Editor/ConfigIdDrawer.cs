using System;
using System.Linq;
using Luban.SimpleJSON;
using UnityEditor;
using UnityEngine;

namespace GameConfig.Editor
{
    [CustomPropertyDrawer(typeof(ConfigIdAttribute))]
    public sealed class ConfigIdDrawer : PropertyDrawer
    {
        TextAsset source;
        string[] ids, names;
        public override void OnGUI(Rect rect,SerializedProperty property,GUIContent label)
        {
            var t=((ConfigIdAttribute)attribute).Type;
            var file=Resources.Load<TextAsset>("Luban/Models/"+ModelSchema.Table(t,t).ToLowerInvariant());
            if(file==null) { EditorGUI.LabelField(rect,label,new GUIContent("Missing "+t.Name)); return; }
            if(ids==null || file!=source)
            {
                source=file;
                var data=JSON.Parse(file.text).Children.OrderBy(n=>n["title"].Value).ToArray();
                ids=new[]{""}.Concat(data.Select(n=>n["owner"].Value)).ToArray();
                names=new[]{"(None)"}.Concat(data.Select(n=>ModelSchema.Unescape(n["title"].Value)+"  ["+
                    n["owner"].Value.Substring(0,8)+"]")).ToArray();
            }
            EditorGUI.BeginProperty(rect,label,property);
            int index=Array.IndexOf(ids,property.stringValue);
            EditorGUI.BeginChangeCheck();
            int value=EditorGUI.Popup(rect,label.text,index,names);
            if(EditorGUI.EndChangeCheck() && value>=0) property.stringValue=ids[value];
            EditorGUI.EndProperty();
        }
    }
}
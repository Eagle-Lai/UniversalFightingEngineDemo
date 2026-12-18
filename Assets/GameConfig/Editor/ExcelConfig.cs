using System;
using System.Collections.Generic;
using System.Linq;
using GameConfig;
using UnityEditor;
using UnityEngine;
using Object = UnityEngine.Object;

namespace UFE3D
{
    [InitializeOnLoad]
    public static partial class ExcelConfig
    {
        static ConfigRecord selection;
        static readonly Dictionary<ConfigRecord,Stack<ConfigRecord>> undo = new(), redo = new();
        static readonly HashSet<Type> dirty = new();
        static double deadline;
        static ExcelConfig()
        {
            GameTables.SaveRecording = SaveRecording;
            EditorApplication.update += () => {
                if (deadline == 0 || EditorApplication.timeSinceStartup < deadline) return;
                deadline = 0;
                SaveAll();
            };
        }

        public static void Select(object row) => selection = row as ConfigRecord;
        public static ConfigRecord[] Filter(Type t, SelectionMode mode) =>
            t.IsInstanceOfType(selection) ? new[]{selection} : Array.Empty<ConfigRecord>();

        public static object Field(object value, Type t, bool allowScene, params GUILayoutOption[] options)
            => Field(null,value,t,allowScene,options);

        public static object Field(string label, object value, Type t, bool allowScene, params GUILayoutOption[] options)
        {
            if (!ModelSchema.Root(t))
                return label == null ? EditorGUILayout.ObjectField(value as Object,t,allowScene,options)
                    : EditorGUILayout.ObjectField(label,value as Object,t,allowScene,options);
            var current = value as ConfigRecord;
            var rows = Store.Records.Where(t.IsInstanceOfType).OrderBy(r=>r.name).ToArray();
            var choices = new[]{"(None)"}.Concat(rows.Select(r=>r.name+"  ["+r.guid.Substring(0,8)+"]")).ToArray();
            int index = Array.FindIndex(rows,r=>r.guid==current?.guid)+1;
            int next = label==null ? EditorGUILayout.Popup(index,choices,options) :
                EditorGUILayout.Popup(label,index,choices,options);
            if(next==0) return null;
            if(!allowScene && next!=index) Select(rows[next-1]);
            return rows[next-1];
        }

        public static ConfigRecord Header(ConfigRecord row, ref bool autoSave)
        {
            row = Store.Get<ConfigRecord>(row.guid);
            EditorGUILayout.BeginHorizontal(EditorStyles.toolbar);
            var next = (ConfigRecord)Field(row,row.GetType(),false,GUILayout.MinWidth(75));
            if(next!=null && row!=next)
            {
                row=next;
                Select(row);
                if(EditorWindow.focusedWindow is UFEEditorWindow window) window.Populate();
            }
            autoSave = GUILayout.Toggle(autoSave,"Auto",EditorStyles.toolbarButton);
            if(GUILayout.Button("Undo",EditorStyles.toolbarButton)) Restore(row,undo,redo);
            if(GUILayout.Button("Redo",EditorStyles.toolbarButton)) Restore(row,redo,undo);
            if(GUILayout.Button(new GUIContent("Save XLSX","保存已修改的表并重新导出 JSON"),EditorStyles.toolbarButton))
            {
                Dirty(row);
                EditorApplication.delayCall += SaveAll;
            }
            if(GUILayout.Button("Reload",EditorStyles.toolbarButton)) { ReloadMenu(); GUIUtility.ExitGUI(); }
            EditorGUILayout.EndHorizontal();
            string title = EditorGUILayout.TextField("XLSX name",row.name);
            if(title!=row.name) { Record(row,"Rename"); row.name=title; }
            return row;
        }

        public static void Dirty(object row)
        {
            if(row is ConfigRecord x) dirty.Add(x.GetType());
            else if(row is Object obj && obj) EditorUtility.SetDirty(obj);
        }
        public static void Record(object row, string label)
        {
            if(row is Object obj && obj) { Undo.RecordObject(obj,label); return; }
            if(!(row is ConfigRecord x)) return;
            Dirty(row);
            redo.Remove(x);
            Push(undo,x);
        }
        static void Push(Dictionary<ConfigRecord,Stack<ConfigRecord>> history, ConfigRecord row)
        {
            if(!history.TryGetValue(row,out var stack)) history[row]=stack=new Stack<ConfigRecord>();
            if(stack.Count>=50) history[row]=stack=new Stack<ConfigRecord>(stack.Take(49).Reverse());
            stack.Push(ModelStore.Clone(row,false));
        }
        static void Restore(ConfigRecord row,Dictionary<ConfigRecord,Stack<ConfigRecord>> from,
                            Dictionary<ConfigRecord,Stack<ConfigRecord>> to)
        {
            if(!from.TryGetValue(row,out var stack) || stack.Count==0) return;
            Push(to,row);
            var old=stack.Pop();
            foreach(var f in ModelSchema.Fields(row.GetType())) f.SetValue(row,f.GetValue(old));
            row.name=old.name;
            Dirty(row);
            GUI.changed=true;
        }
        public static void Changed(object row,bool autoSave)
        {
            Dirty(row);
            if(autoSave) deadline=EditorApplication.timeSinceStartup+1.2;
        }

        [MenuItem("Tools/Luban/Reload XLSX")]
        static void ReloadMenu()
        {
            if(!EditorUtility.DisplayDialog("Luban","重新加载会放弃所有未保存的表格修改。","重新加载","取消")) return;
            Reload();
            foreach(var w in Resources.FindObjectsOfTypeAll<UFEEditorWindow>()) w.Repaint();
        }

        static void Defaults(object x, HashSet<Type> parents)
        {
            if(!parents.Add(x.GetType())) return;
            foreach(var f in ModelSchema.Fields(x.GetType()))
            {
                var type=f.FieldType;
                var value=f.GetValue(x);
                if(value==null && (type==typeof(string) || ModelSchema.Element(type)!=null || !ModelSchema.Scalar(type)))
                {
                    value=type==typeof(string) ? "" : type.IsArray ? Array.CreateInstance(type.GetElementType(),0)
                        : Activator.CreateInstance(type);
                    f.SetValue(x,value);
                }
                if(value!=null && !ModelSchema.Scalar(type) && ModelSchema.Element(type)==null) Defaults(value,parents);
                if(value is System.Collections.IList list && !ModelSchema.Scalar(ModelSchema.Element(type)))
                    for(int i=0;i<list.Count;i++)
                    {
                        if(list[i]==null) list[i]=Activator.CreateInstance(ModelSchema.Element(type));
                        Defaults(list[i],parents);
                    }
            }
            parents.Remove(x.GetType());
        }
        public static void Create<T>(T row=null) where T : ConfigRecord,new()
        {
            if(row==null) row=new T();
            Defaults(row,new HashSet<Type>());
            row.guid=Guid.NewGuid().ToString("N");
            if(string.IsNullOrEmpty(row.name)) row.name="New "+typeof(T).Name+" "+row.guid.Substring(0,6);
            Store.Add(row);
            Dirty(row);
            Select(row);
            if(row is CharacterInfo) CharacterEditorWindow.Initialize();
            if(row is GlobalInfo) GlobalEditorWindow.Initialize();
            if(row is MoveInfo) MoveEditorWindow.Initialize();
            if(row is MoveSetInfo) MoveSetEditorWindow.Initialize();
            if(row is AIInfo) AIEditorWindow.Initialize();
            if(row is CustomHitBoxesInfo) HitBoxEditorWindow.Initialize();
            if(row is SimpleAIBehaviour) SimpleAIBehaviourEditorWindow.Initialize();
        }

        static void SaveRecording(MoveSetInfo recorded, AnimationMapData data)
        {
            var set=Store.Get<MoveSetInfo>(recorded.guid);
            if(set.AM_File==null)
            {
                data.guid=Guid.NewGuid().ToString("N");
                data.name=set.name+" Maps";
                Store.Add(data);
                set.AM_File=data;
            }
            else set.AM_File.animationMaps=data.animationMaps;
            foreach(var move in recorded.attackMoves)
                if(move!=null) Store.Get<MoveInfo>(move.guid).animData=move.animData;
            foreach(var f in ModelSchema.Fields(typeof(BasicMoves)))
                if(f.GetValue(recorded.basicMoves) is BasicMoveInfo src && f.GetValue(set.basicMoves) is BasicMoveInfo dst)
                    dst.animData=src.animData;
            Dirty(set.AM_File); Dirty(set); dirty.Add(typeof(MoveInfo));
            SaveAll();
        }
    }
}

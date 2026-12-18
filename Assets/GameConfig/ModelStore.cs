using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Reflection;
using Luban.SimpleJSON;
using UnityEngine;
using UFE3D;
using Object = UnityEngine.Object;
using static GameConfig.ModelSchema;

namespace GameConfig
{
    public sealed class ConfigIdAttribute : PropertyAttribute
    {
        public Type Type { get; }
        public ConfigIdAttribute(Type type) { Type = type; }
    }

    // Not Unity-serializable. Scene components keep only the key into the record graph.
    public abstract class ConfigRecord
    {
        public string guid { get; set; }
        public string name { get; set; }
        public string ResourcePath { get; set; }
        public string id => guid;
        public override string ToString() => name ?? GetType().Name;
    }

    public sealed class ModelStore
    {
        readonly Dictionary<string,ConfigRecord> records = new Dictionary<string,ConfigRecord>();
        readonly Dictionary<string,MoveSetInfo> sets = new Dictionary<string,MoveSetInfo>(StringComparer.OrdinalIgnoreCase);
        readonly Dictionary<string,Object> media = new Dictionary<string,Object>();
        public IEnumerable<ConfigRecord> Records => records.Values;
        public IReadOnlyDictionary<string,Object> Media => media;

        public T Get<T>(string guid) where T : ConfigRecord
        {
            if (!string.IsNullOrEmpty(guid) && records.TryGetValue(guid,out var x) && x is T typed) return typed;
            throw new InvalidDataException($"Missing {typeof(T).Name} ID {guid}.");
        }

        public MoveSetInfo MoveSet(string path)
        {
            if(path != null && sets.TryGetValue(path.Replace('\\','/'),out var value)) return value;
            throw new InvalidDataException("Missing MoveSetInfo " + path);
        }

        public void Add(ConfigRecord row)
        {
            if(!Guid.TryParseExact(row.guid,"N",out _)) throw new InvalidDataException("Invalid record ID " + row.guid);
            records.Add(row.guid,row);
            if(row is MoveSetInfo set && !string.IsNullOrEmpty(row.ResourcePath))
                sets.Add(row.ResourcePath.Replace('\\','/'),set);
        }

        object Resolve(string key, Type t)
        {
            if(Root(t) && records.TryGetValue(key, out var value) && t.IsInstanceOfType(value)) return value;
            if(media.TryGetValue(key, out var obj) && obj != null && t.IsInstanceOfType(obj)) return obj;
            throw new InvalidDataException("Invalid " + t.Name + " reference " + key);
        }

        static string Required(JSONNode row, string column)
        {
            if (!row.HasKey(column) || row[column].IsNull) throw new InvalidDataException("Missing column " + column);
            return row[column].Value;
        }

        public static ModelStore Read(Tables tables, Func<string,JSONNode> read, MediaIndex assets)
        {
            var store = new ModelStore();
            if (!assets || assets.keys.Length != assets.objects.Length) throw new InvalidDataException("Invalid UfeMedia index");
            for(int i=0; i<assets.keys.Length; i++) store.media.Add(assets.keys[i], assets.objects[i]);

            // Resolve cyclic references only after all root objects have identities.
            var roots = new Dictionary<Type,JSONNode>();
            foreach(Type root in Roots)
            {
                var source=read("Models/" + Table(root,root).ToLowerInvariant());
                roots.Add(root,source);
                foreach(var row in source.Children)
                {
                    var obj=(ConfigRecord)Activator.CreateInstance(root);
                    obj.guid=Required(row,"owner");
                    obj.name=Unescape(Required(row,"title"));
                    var slot=Required(row,"slot");
                    obj.ResourcePath=slot=="$" ? null : slot;
                    store.Add(obj);
                }
            }
            foreach(Type root in Roots)
            {
                var rows = new Dictionary<Type,Dictionary<string,JSONNode>>();
                foreach(var child in NestedTypes(root).Skip(1))
                {
                    var map = rows[child] = new Dictionary<string,JSONNode>();
                    var data = read("Models/" + Table(root,child).ToLowerInvariant());
                    foreach(var row in data.Children)
                        map.Add(Required(row,"owner") + "/" + Required(row,"slot"),row);
                }
                foreach(var row in roots[root].Children)
                {
                    var obj=store.records[Required(row,"owner")];
                    store.Populate(obj,row,obj.guid,"$",rows);
                }
                foreach(var map in rows)
                    if(map.Value.Count != 0) throw new InvalidDataException($"Unreferenced {map.Key.Name} row {map.Value.Keys.First()}");
            }

            foreach(var rule in tables.TbRoundRule.DataList)
            {
                var target=store.Get<GlobalInfo>(rule.ConfigGuid).roundOptions;
                target.totalRounds=rule.TotalRounds;
                target.hasTimer=rule.HasTimer;
                target._timer=rule.TimerSeconds;
                target._timerSpeed=rule.TimerSpeedPercent;
            }
            foreach(var g in store.Records.OfType<GlobalInfo>())
                if(tables.TbRoundRule.GetOrDefault(g.guid)==null) throw new InvalidDataException("Missing RoundRule for "+g.name);
            foreach(var c in store.Records.OfType<UFE3D.CharacterInfo>())
                foreach(var s in c.moveSetReferences)
                    if(s.storageType==MoveSetStorageType.ResourcesFolder) store.MoveSet(s.resourcePath);
            return store;
        }

        void Populate(object obj, JSONNode row, string owner, string path, Dictionary<Type,Dictionary<string,JSONNode>> rows)
        {
            object Nested(Type type, string location)
            {
                string key=owner+"/"+location;
                var map=rows[type];
                if(!map.TryGetValue(key,out var child)) throw new InvalidDataException("Missing " + type.Name + " " + key);
                map.Remove(key);
                object value=Activator.CreateInstance(type);
                Populate(value,child,owner,location,rows);
                return value;
            }
            foreach(var f in Fields(obj.GetType()))
            {
                Type t=f.FieldType;
                string location=Child(path,f.Name);
                try
                {
                    string raw=Required(row,Field(f));
                    Type element=Element(t);
                    object value;
                    // A scalar list containing one empty asset slot is encoded as "~null".
                    if(raw=="~null" && !t.IsValueType && (element==null || !Scalar(element))) value=null;
                    else if(element != null)
                    {
                        bool simple=Scalar(element);
                        var parts=simple && raw!="~none" ? raw.Split('|') : Array.Empty<string>();
                        int n=simple ? parts.Length : int.Parse(raw,Invariant);
                        if(n<0 || !simple && n>rows[element].Count) throw new InvalidDataException("Invalid row count "+n);
                        var values=(IList)(t.IsArray ? (object)Array.CreateInstance(element,n) : Activator.CreateInstance(t));
                        for(int i=0;i<n;i++)
                        {
                            object next=simple ? Parse(parts[i],element,Resolve) : Nested(element,location+"["+i+"]");
                            if(t.IsArray) values[i]=next;
                            else values.Add(next);
                        }
                        value=values;
                    }
                    else if(Scalar(t)) value=Parse(raw,t,Resolve);
                    else if(raw=="1") value=Nested(t,location);
                    else throw new InvalidDataException("Expected child marker 1");
                    f.SetValue(obj,value);
                }
                catch(Exception ex) { throw new InvalidDataException(owner+" "+location,ex); }
            }
            if(obj is BasicMoves moves) moves.UpdateDictionary(false);
        }

        public static T Clone<T>(T source, bool instanceName=true) where T : ConfigRecord
        {
            if (source==null) return null;
            var result=(T)CopyNode(source,true);
            result.guid=source.guid;
            result.name=source.name + (instanceName ? "(Clone)" : "");
            result.ResourcePath=source.ResourcePath;
            return result;
        }

        // Unity cloned inline state, but kept references to other configuration roots and assets.
        static object CopyNode(object value, bool root=false)
        {
            if(value==null) return null;
            var t=value.GetType();
            if(t.IsValueType || value is string || value is Object || !root && value is ConfigRecord) return value;
            if(value is IList seq)
            {
                IList copy = t.IsArray ? (IList)Array.CreateInstance(t.GetElementType(),seq.Count) : (IList)Activator.CreateInstance(t);
                for(int i=0;i<seq.Count;i++)
                {
                    var item=CopyNode(seq[i]);
                    if(t.IsArray) copy[i]=item;
                    else copy.Add(item);
                }
                return copy;
            }
            object dest=Activator.CreateInstance(t);
            foreach(var field in Fields(t)) field.SetValue(dest,CopyNode(field.GetValue(value)));
            if(dest is BasicMoves moves) moves.UpdateDictionary(false);
            if(value is RoundOptions src && dest is RoundOptions dst)
            {
                dst.totalRounds=src.totalRounds; dst.hasTimer=src.hasTimer;
                dst._timer=src._timer; dst._timerSpeed=src._timerSpeed;
            }
            return dest;
        }
    }
}

using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text;
using UnityEngine;
using Object = UnityEngine.Object;
using UFE3D;
using static GameConfig.ModelSchema;

namespace GameConfig.Editor
{
    public sealed class ModelBook
    {
        public readonly Type RootType;
        public readonly Dictionary<Type, List<string[]>> Rows = new Dictionary<Type, List<string[]>>();
        private readonly Func<object,string> reference;

        public ModelBook(Type type, Func<object,string> reference)
        {
            RootType = type;
            this.reference = reference;
            foreach(var t in NestedTypes(type))
            {
                var columns = Fields(t);
                var rows = Rows[t] = new List<string[]>();
                bool main = t == type;
                rows.Add(new[] {"##var","owner","slot","title"}.Concat(columns.Select(Field)).ToArray());
                rows.Add(new[] {"##type","string","string","string"}.Concat(columns.Select(f => ColumnType(f.FieldType))).ToArray());
                rows.Add(new[] {"##","配置 ID", main ? "资源路径或 $" : "子项路径",main ? "名称" : "所属配置"}.Concat(columns.Select(Description)).ToArray());
            }
        }

        static string Description(FieldInfo f)
        {
            Type item = Element(f.FieldType);
            string kind = item == null ? f.FieldType.Name : item.Name + (Scalar(item) ? " 列表" : " 数量");
            return f.Name + " · " + kind;
        }

        public void Add(string id, string name, string resourcesPath, object record)
        {
            if (string.IsNullOrEmpty(name)) throw new InvalidDataException("Missing name for " + id);
            Write(record, RootType, id, Escape(name), "$", string.IsNullOrEmpty(resourcesPath) ? "$" : resourcesPath);
        }

        void Write(object instance, Type t, string owner, string title, string path, string slot)
        {
            var fields = Fields(t);
            var row = new string[fields.Length + 4];
            row[0] = "";
            row[1] = owner;
            row[2] = slot;
            row[3] = title;
            Rows[t].Add(row);
            for (int k=0; k<fields.Length; k++)
            {
                FieldInfo f = fields[k];
                object value = f.GetValue(instance);
                Type ft = f.FieldType;
                Type element = Element(ft);
                string child = Child(path, f.Name);
                string cell;
                if (value == null && element != null) cell = Scalar(element) ? "~none" : "0";
                else if (value == null || value is Object unity && unity == null) cell = "~null";
                else if (element != null)
                {
                    var items = (IList)value;
                    if (Scalar(element))
                    {
                        var values = new string[items.Count];
                        for(int i=0; i<values.Length; i++) values[i] = Format(items[i], element, reference);
                        cell = values.Length == 0 ? "~none" : string.Join("|", values);
                    }
                    else
                    {
                        cell = items.Count.ToString(Invariant);
                        for(int i=0; i<items.Count; i++)
                        {
                            string member = child + "[" + i + "]";
                            if(items[i] == null) throw new InvalidDataException("Empty nested row " + title + " " + member);
                            Write(items[i], element, owner, title, member, member);
                        }
                    }
                }
                else if (Scalar(ft)) cell = Format(value, ft, reference);
                else
                {
                    cell = "1";
                    Write(value, ft, owner, title, child, child);
                }
                if (cell.Length > 32767) throw new InvalidDataException(title + " " + child + " exceeds Excel cell limit");
                row[k+4] = cell;
            }
        }

        public string FileName(Type type) => RootType.Name + "/" + type.Name + ".xlsx";
        public IEnumerable<KeyValuePair<string,List<string[]>>> Sheets()
        {
            foreach (var p in Rows)
                yield return new KeyValuePair<string,List<string[]>>(SheetName(p.Key), p.Value);
        }

        static string SheetName(Type t) => t.Name.Length <= 31 ? t.Name : t.Name.Substring(0,31);

        public void Register(List<string[]> schema)
        {
            foreach(var t in Rows.Keys)
            {
                var table = Table(RootType,t);
                schema.Add(new [] {"",table,table.Substring(2)+"Row","true","Models/"+FileName(t),
                    "", "list","m",RootType.Name+" / "+t.Name,"",""});
            }
        }

        public static List<string[]> Definitions() => new List<string[]> {
            new[] {"##var","full_name","value_type","read_schema_from_file","input","index","mode","group","comment","tags","output"},
            new[] {"##","表名","记录类","原表定义","源表","主键","模式","分组","说明","标签","文件名"}
        };
    }
}

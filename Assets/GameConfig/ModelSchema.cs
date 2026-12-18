using System;
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Reflection;
using FPLibrary;
using UnityEngine;
using UFE3D;
using CharacterInfo = UFE3D.CharacterInfo;
using Object = UnityEngine.Object;

namespace GameConfig
{
    // A root record lives in one book. Nested rows are addressed by owner and field path.
    public static class ModelSchema
    {
        public static readonly Type[] Roots = {
            typeof(GlobalInfo), typeof(CharacterInfo), typeof(MoveSetInfo), typeof(MoveInfo),
            typeof(AIInfo), typeof(SimpleAIBehaviour), typeof(CustomHitBoxesInfo), typeof(AnimationMapData)
        };

        public static bool Root(Type t) => Array.IndexOf(Roots, t) >= 0;
        public static readonly CultureInfo Invariant = CultureInfo.InvariantCulture;
        private static readonly Dictionary<Type, FieldInfo[]> Cache = new Dictionary<Type, FieldInfo[]>();

        public static FieldInfo[] Fields(Type t)
        {
            if (!Cache.TryGetValue(t, out var result))
            {
                result = t.GetFields(BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic)
                    .Where(f => (f.IsPublic || f.IsDefined(typeof(SerializeField), true))
                        && !f.IsInitOnly && !f.IsNotSerialized && !typeof(IDictionary).IsAssignableFrom(f.FieldType)
                        && !(Root(t) && (f.Name == "guid" || f.Name == "fileId"))
                        && !(f.FieldType.IsArray && f.FieldType.GetElementType().IsArray)
                        && !(t == typeof(RoundOptions) && IsRoundField(f.Name)))
                    .OrderBy(f => f.MetadataToken).ToArray();
                Cache[t] = result;
            }
            return result;
        }

        public static bool IsRoundField(string field) =>
            field == "totalRounds" || field == "hasTimer" || field == "_timer" || field == "_timerSpeed";

        public static Type Element(Type t) => t.IsArray ? t.GetElementType() :
            t.IsGenericType && t.GetGenericTypeDefinition() == typeof(List<>) ? t.GetGenericArguments()[0] : null;

        public static bool Scalar(Type t) => t.IsPrimitive || t.IsEnum || t == typeof(string) ||
            t == typeof(Fix64) || t == typeof(Vector2) || t == typeof(Vector3) || t == typeof(Vector4) ||
            t == typeof(Quaternion) || t == typeof(Color) || t == typeof(Rect) ||
            t == typeof(FPVector) || t == typeof(FPVector2) || t == typeof(FPQuaternion) ||
            t == typeof(HitBoxMap) || Root(t) || typeof(Object).IsAssignableFrom(t);

        public static string Table(Type root, Type t) => "Tb" + root.Name + (root == t ? "" : "_" + t.Name);
        public static string Field(FieldInfo f) => "v_" + f.Name;
        public static string ColumnType(Type t) =>
            t == typeof(bool) ? "bool" : t == typeof(int) || t == typeof(byte) || t == typeof(short) ? "int" : "string";
        public static string Child(string path, string field) => path == "$" ? field : path + "." + field;

        public static IEnumerable<Type> NestedTypes(Type root)
        {
            var seen = new HashSet<Type>();
            var pending = new Queue<Type>();
            pending.Enqueue(root);
            while (pending.Count > 0)
            {
                var t = pending.Dequeue();
                if (!seen.Add(t)) continue;
                yield return t;
                foreach (var f in Fields(t))
                {
                    var child = Element(f.FieldType) ?? f.FieldType;
                    if (!Scalar(child)) pending.Enqueue(child);
                }
            }
        }

        public static string Fixed(Fix64 n) => (n._serializedValue / 4294967296m).ToString("0.############", Invariant);
        public static Fix64 ParseFixed(string s) => new Fix64 {
            _serializedValue = checked((long)decimal.Round(decimal.Parse(s, NumberStyles.Float, Invariant) * 4294967296m))
        };
        public static string Float(float n) => n.ToString("R", Invariant);
        public static float Number(string s) => float.Parse(s, NumberStyles.Float, Invariant);

        // Only strings that would be trimmed, escaped, or confused with markers need escaping.
        public static string Escape(string s)
        {
            if (s == null) return "~null";
            if (s.Length == 0) return "~empty";
            return s.Trim() != s || s.IndexOfAny(new[] { '|', '~', '\r', '\n', '\\' }) >= 0 || s.StartsWith("##", StringComparison.Ordinal)
                ? "~s" + Uri.EscapeDataString(s) : s;
        }
        public static string Unescape(string s) => s == "~null" ? null : s == "~empty" ? "" :
            s.StartsWith("~s", StringComparison.Ordinal) ? Uri.UnescapeDataString(s.Substring(2)) : s;

        public static string Format(object value, Type t, Func<object,string> reference)
        {
            if (value == null) return "~null";
            if (t == typeof(string)) return Escape((string)value);
            if (t == typeof(Fix64)) return Fixed((Fix64)value);
            if (t == typeof(float)) return Float((float)value);
            if (t == typeof(double)) return ((double)value).ToString("R", Invariant);
            if (t == typeof(bool)) return (bool)value ? "true" : "false";
            if (t.IsPrimitive || t.IsEnum) return Convert.ToString(value, Invariant);
            if (t == typeof(FPVector)) { var v=(FPVector)value; return Fixed(v.x)+","+Fixed(v.y)+","+Fixed(v.z); }
            if (t == typeof(FPVector2)) { var v=(FPVector2)value; return Fixed(v.x)+","+Fixed(v.y); }
            if (t == typeof(FPQuaternion)) { var v=(FPQuaternion)value; return Fixed(v.x)+","+Fixed(v.y)+","+Fixed(v.z)+","+Fixed(v.w); }
            if (t == typeof(Vector2)) { var v=(Vector2)value; return Float(v.x)+","+Float(v.y); }
            if (t == typeof(Vector3)) { var v=(Vector3)value; return Float(v.x)+","+Float(v.y)+","+Float(v.z); }
            if (t == typeof(Vector4)) { var v=(Vector4)value; return Float(v.x)+","+Float(v.y)+","+Float(v.z)+","+Float(v.w); }
            if (t == typeof(Quaternion)) { var v=(Quaternion)value; return Float(v.x)+","+Float(v.y)+","+Float(v.z)+","+Float(v.w); }
            if (t == typeof(Color)) { var v=(Color)value; return Float(v.r)+","+Float(v.g)+","+Float(v.b)+","+Float(v.a); }
            if (t == typeof(Rect)) { var v=(Rect)value; return Float(v.x)+","+Float(v.y)+","+Float(v.width)+","+Float(v.height); }
            if (t == typeof(HitBoxMap))
            {
                var h = (HitBoxMap)value;
                var p = h.mappedPosition;
                return ((int)h.bodyPart) + "," + p.x._serializedValue + "," + p.y._serializedValue + "," + p.z._serializedValue;
            }
            return reference(value);
        }

        public static object Parse(string s, Type t, Func<string,Type,object> resolve)
        {
            if (s == "~null") {
                if (t.IsValueType) throw new FormatException("Unexpected null " + t.Name);
                return null;
            }
            if (t == typeof(string)) return Unescape(s);
            if (t == typeof(Fix64)) return ParseFixed(s);
            if (t.IsEnum) return Enum.Parse(t, s);
            if (t.IsPrimitive) return Convert.ChangeType(s, t, Invariant);
            if (Root(t) || typeof(Object).IsAssignableFrom(t)) return resolve(s, t);
            string[] a = s.Split(',');
            if (t == typeof(HitBoxMap) && a.Length == 4) return new HitBoxMap {
                bodyPart=(BodyPart)int.Parse(a[0],Invariant),
                mappedPosition=new FPVector {
                    x=new Fix64 { _serializedValue=long.Parse(a[1],Invariant) },
                    y=new Fix64 { _serializedValue=long.Parse(a[2],Invariant) },
                    z=new Fix64 { _serializedValue=long.Parse(a[3],Invariant) }
                }
            };
            if (t == typeof(FPVector) && a.Length == 3) return new FPVector(ParseFixed(a[0]),ParseFixed(a[1]),ParseFixed(a[2]));
            if (t == typeof(FPVector2) && a.Length == 2) return new FPVector2(ParseFixed(a[0]),ParseFixed(a[1]));
            if (t == typeof(FPQuaternion) && a.Length == 4) return new FPQuaternion {x=ParseFixed(a[0]),y=ParseFixed(a[1]),z=ParseFixed(a[2]),w=ParseFixed(a[3])};
            if (t == typeof(Vector2) && a.Length == 2) return new Vector2(Number(a[0]),Number(a[1]));
            if (t == typeof(Vector3) && a.Length == 3) return new Vector3(Number(a[0]),Number(a[1]),Number(a[2]));
            if (t == typeof(Vector4) && a.Length == 4) return new Vector4(Number(a[0]),Number(a[1]),Number(a[2]),Number(a[3]));
            if (t == typeof(Quaternion) && a.Length == 4) return new Quaternion(Number(a[0]),Number(a[1]),Number(a[2]),Number(a[3]));
            if (t == typeof(Color) && a.Length == 4) return new Color(Number(a[0]),Number(a[1]),Number(a[2]),Number(a[3]));
            if (t == typeof(Rect) && a.Length == 4) return new Rect(Number(a[0]),Number(a[1]),Number(a[2]),Number(a[3]));
            throw new FormatException("Invalid " + t.Name + " value " + s);
        }
    }
}

using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using GameConfig;
using GameConfig.Editor;
using Luban.SimpleJSON;
using UnityEditor;
using UnityEngine;
using Object = UnityEngine.Object;

namespace UFE3D
{
    // Editors use an independent graph. A private Luban export also sees edits made outside Unity.
    public static partial class ExcelConfig
    {
        const string MediaPath="Assets/GameConfig/Resources/UfeMedia.prefab";
        const string Config="Config/";
        const string Output="Assets/GameConfig/Resources/Luban/";
        static ModelStore store;
        static Dictionary<string,string> versions, logical;
        static Dictionary<string,Object> media;
        public static ModelStore Store { get { if(store==null) Reload(); return store; } }

        static string FileHash(string file)
        {
            using var sha=SHA256.Create();
            using var s=File.Open(file,FileMode.Open,FileAccess.Read,FileShare.ReadWrite);
            return Convert.ToBase64String(sha.ComputeHash(s));
        }
        static Dictionary<string,string> Snapshot()
        {
            return Directory.EnumerateFiles(Config+"Datas","*.xlsx",SearchOption.AllDirectories)
                .Where(p=>!Path.GetFileName(p).StartsWith("~$"))
                .Concat(new[]{Config+"luban.conf",MediaPath})
                .Select(p=>p.Replace('\\','/')).ToDictionary(p=>p,FileHash);
        }
        static void Check(Dictionary<string,string> expected)
        {
            var actual=Snapshot();
            foreach(string path in expected.Keys.Union(actual.Keys))
                if(!actual.TryGetValue(path,out var a) || !expected.TryGetValue(path,out var b) || a!=b)
                    throw new IOException("文件已被外部修改，停止写入。请先核对改动并重新加载 XLSX。\n"+path);
        }
        static string NewWork()
        {
            var dir=Path.GetFullPath("Library/UfeXlsx/"+Guid.NewGuid().ToString("N"));
            Directory.CreateDirectory(dir);
            return dir;
        }
        static ModelStore Preview(string work, string source, MediaIndex assets)
        {
            var output=Path.Combine(work,"Preview");
            var info=new System.Diagnostics.ProcessStartInfo {
                FileName="powershell.exe", UseShellExecute=false, CreateNoWindow=true,
                RedirectStandardOutput=true, RedirectStandardError=true,
                Arguments="-NoProfile -ExecutionPolicy Bypass -File \""+Path.GetFullPath(Config+"Export.ps1")+
                    "\" -InputRoot \""+Path.GetFullPath(source).TrimEnd('\\','/')+"\" -Preview \""+output+"\""
            };
            info.EnvironmentVariables["PSModulePath"]=Environment.GetFolderPath(Environment.SpecialFolder.System)+@"\WindowsPowerShell\v1.0\Modules";
            using var process=System.Diagnostics.Process.Start(info);
            var log=process.StandardOutput.ReadToEndAsync();
            var error=process.StandardError.ReadToEndAsync();
            process.WaitForExit();
            if(process.ExitCode!=0) throw new InvalidDataException(error.Result+"\n"+log.Result);
            JSONNode Read(string id) => JSON.Parse(File.ReadAllText(Path.Combine(output,id+".json")));
            return ModelStore.Read(new Tables(Read),Read,assets);
        }
        static string Reference(object v)
        {
            if(v is ConfigRecord row)
            {
                if(string.IsNullOrEmpty(row.guid)) throw new InvalidDataException("未登记的配置引用 "+row.name);
                return row.guid;
            }
            var obj=(Object)v;
            if(!obj) return "~null";
            if(!AssetDatabase.TryGetGUIDAndLocalFileIdentifier(obj,out string guid,out long id))
                throw new InvalidDataException("请先将对象保存为工程资源 "+obj.name);
            string key=guid+":"+id;
            media[key]=obj;
            return key;
        }
        static void Sheets(ModelStore graph,IEnumerable<Type> types,Action<string,string,List<string[]>,string> accept)
        {
            void Visit(string path,string sheet,List<string[]> rows)
            {
                using var sha=SHA256.Create();
                using(var stream=new CryptoStream(Stream.Null,sha,CryptoStreamMode.Write))
                using(var writer=new BinaryWriter(stream,Encoding.UTF8))
                    foreach(var row in rows.Skip(3)) foreach(var value in row) writer.Write(value);
                accept(Config+"Datas/"+path,sheet,rows,Convert.ToBase64String(sha.Hash));
            }
            foreach(Type root in types)
            {
                var book=new ModelBook(root,Reference);
                foreach(var row in graph.Records.Where(root.IsInstanceOfType))
                    book.Add(row.guid,row.name,row.ResourcePath,row);
                foreach(var p in book.Rows)
                    Visit("Models/"+book.FileName(p.Key),p.Key.Name.Substring(0,Math.Min(31,p.Key.Name.Length)),p.Value);
                if(root!=typeof(GlobalInfo)) continue;
                var rules=new List<string[]> {
                    new[]{"##var","config_guid","config_name","total_rounds","has_timer","timer_seconds","timer_speed_percent"},
                    new[]{"##type","string","string","int","bool","int","int"},
                    new[]{"##","全局配置 ID","配置名称","总局数","启用计时","每局时长（秒）","计时速度（%）"}
                };
                foreach(var g in graph.Records.OfType<GlobalInfo>())
                {
                    var r=g.roundOptions;
                    rules.Add(new[]{"",g.guid,g.name,r.totalRounds.ToString(ModelSchema.Invariant),r.hasTimer?"true":"false",
                        ModelSchema.Fixed(r._timer),ModelSchema.Fixed(r._timerSpeed)});
                }
                Visit("RoundRule.xlsx","回合规则",rules);
            }
        }
        public static void Reload()
        {
            string work=NewWork();
            try
            {
                var stamp=Snapshot();
                var graph=Preview(work,Config,AssetDatabase.LoadAssetAtPath<GameObject>(MediaPath).GetComponent<MediaIndex>());
                Check(stamp);
                var digests=new Dictionary<string,string>();
                media=graph.Media.ToDictionary(p=>p.Key,p=>p.Value);
                Sheets(graph,ModelSchema.Roots,(path,sheet,rows,hash)=>digests.Add(path,hash));
                versions=stamp; logical=digests;
                store=graph;
                selection=null; undo.Clear(); redo.Clear(); dirty.Clear(); deadline=0;
            }
            finally { Directory.Delete(work,true); }
        }

        [MenuItem("Tools/Luban/Save XLSX and export")]
        public static void SaveAll()
        {
            if(store==null) Reload();
            deadline=0;
            Check(versions);
            var work=NewWork();
            var changes=new Dictionary<string,string>();
            var written=new Dictionary<string,string>();
            var digests=new Dictionary<string,string>(logical);
            GameObject host=null;
            bool retain=false;
            try
            {
                foreach(string path in versions.Keys.Where(p=>p.StartsWith(Config,StringComparison.Ordinal)))
                {
                    var dest=Path.Combine(work,path);
                    Directory.CreateDirectory(Path.GetDirectoryName(dest));
                    File.Copy(path,dest);
                }
                Sheets(store,dirty.Count==0 ? ModelSchema.Roots : dirty.ToArray(),(path,sheet,rows,hash)=>{
                    if(logical[path]==hash) return;
                    string next=Path.Combine(work,path);
                    File.Delete(next); // This is the temporary input copy only.
                    ExcelWriter.Write(next,new[]{new KeyValuePair<string,List<string[]>>(sheet,rows)});
                    digests[path]=hash;
                    changes[path]=Path.Combine(work,path);
                });

                host=new GameObject("UfeMedia"){hideFlags=HideFlags.HideAndDontSave};
                var index=host.AddComponent<MediaIndex>();
                index.keys=media.Keys.ToArray();
                index.objects=media.Values.ToArray();
                var verified=Preview(work,Path.Combine(work,Config),index);
                Sheets(verified,dirty.Count==0 ? ModelSchema.Roots : dirty.ToArray(),(path,sheet,rows,hash)=>{
                    if(digests[path]!=hash) throw new InvalidDataException("Luban 回读结果不匹配 "+path);
                });
                var output=Path.Combine(work,"Preview");
                foreach(var file in Directory.GetFiles(output,"*.json",SearchOption.AllDirectories))
                {
                    string path=Output+file.Substring(output.Length+1).Replace('\\','/');
                    if(!File.Exists(path) || FileHash(path)!=FileHash(file)) changes[path]=file;
                }
                Check(versions);
                string Backup(string path)
                {
                    string old=Path.Combine(work,"undo"+written.Count);
                    if(!File.Exists(path)) return null;
                    File.Copy(path,old);
                    return old;
                }
                try
                {
                    if(media.Count!=AssetDatabase.LoadAssetAtPath<GameObject>(MediaPath).GetComponent<MediaIndex>().keys.Length)
                    {
                        written.Add(MediaPath,Backup(MediaPath));
                        var prefab=PrefabUtility.LoadPrefabContents(MediaPath);
                        try {
                            var m=prefab.GetComponent<MediaIndex>();
                            m.keys=index.keys; m.objects=index.objects;
                            PrefabUtility.SaveAsPrefabAsset(prefab,MediaPath,out bool ok);
                            if(!ok) throw new IOException(MediaPath);
                        }
                        finally { PrefabUtility.UnloadPrefabContents(prefab); }
                    }
                    foreach(var pair in changes)
                    {
                        string path=pair.Key;
                        var old=Backup(path);
                        if(versions.TryGetValue(path,out var stamp) && FileHash(path)!=stamp)
                            throw new IOException("外部修改冲突 "+path);
                        if(old==null) File.Move(pair.Value,path);
                        else
                        {
                            for(int attempt=0;;attempt++)
                            {
                                try { File.Replace(pair.Value,path,null); break; }
                                catch(IOException) when(attempt<3 && File.Exists(pair.Value) && FileHash(path)==FileHash(old))
                                { System.Threading.Thread.Sleep(100); }
                            }
                        }
                        written.Add(path,old);
                    }
                }
                catch
                {
                    retain=true;
                    foreach(var entry in written.Reverse())
                        if(entry.Value==null) File.Delete(entry.Key);
                        else File.Copy(entry.Value,entry.Key,true);
                    retain=false;
                    throw;
                }
                versions=Snapshot();
                logical=digests;
                dirty.Clear();
                AssetDatabase.Refresh(ImportAssetOptions.ForceSynchronousImport);
                Debug.Log("[XLSX] Luban 验证完成，修改 "+written.Count+" 个文件。");
            }
            finally
            {
                if(host) Object.DestroyImmediate(host);
                if(!retain) Directory.Delete(work,true);
                else Debug.LogError("恢复文件时出错，备份位于 "+work);
            }
        }
    }
}

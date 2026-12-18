using System;
using System.Linq;
using UnityEditor;
using UnityEngine;
using UFE3D;

namespace GameConfig.Editor
{
    public static class LubanValidation
    {
        [MenuItem("Tools/Luban/Validate JSON")]
        public static void Validate()
        {
            var models = ModelStore.Read(GameTables.LoadFromResources(), Read, Resources.Load<MediaIndex>("UfeMedia"));
            foreach (var row in models.Records.OfType<GlobalInfo>())
                Debug.Log($"[Luban] {row.name} {row.fps} fps  {row.roundOptions.totalRounds} rounds  {row.roundOptions._timer} s");
            Debug.Log($"[Luban] Validated {models.Records.Count()} records / {models.Media.Count} media links.");
        }

        static Luban.SimpleJSON.JSONNode Read(string name)
        {
            var asset = Resources.Load<TextAsset>("Luban/" + name);
            if(!asset) throw new InvalidOperationException(name);
            return Luban.SimpleJSON.JSON.Parse(asset.text);
        }
    }
}

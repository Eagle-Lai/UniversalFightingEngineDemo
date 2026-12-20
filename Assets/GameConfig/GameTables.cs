using System;
using System.IO;
using Luban.SimpleJSON;
using UnityEngine;

namespace GameConfig
{
    public static class GameTables
    {
        public static Tables Current { get; private set; }
        private static ModelStore models;
        public static ModelStore Models {
            get {
                if (models == null) Initialize();
                return models;
            }
        }

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        public static void Initialize()
        {
            models = null;
            Current = null;
            var tables = LoadFromResources();
            var index = Resources.Load<MediaIndex>("UfeMedia");
            var loaded = ModelStore.Read(tables, LoadJson, index);
            Current = tables;
            if (Application.isPlaying) HarborRoster.Apply(loaded);
            models = loaded;
        }

        public static Tables LoadFromResources()
        {
            var tables = new Tables(LoadJson);
            if (tables.TbRoundRule.DataList.Count == 0)
                throw new InvalidDataException("TbRoundRule is empty.");
            foreach (var rule in tables.TbRoundRule.DataList)
                if (!Guid.TryParseExact(rule.ConfigGuid, "N", out _) ||
                    string.IsNullOrWhiteSpace(rule.ConfigName) || rule.TotalRounds < 1 ||
                    rule.TimerSeconds < 1 || rule.TimerSpeedPercent < 1)
                    throw new InvalidDataException("Invalid round rule " + rule.ConfigGuid);
            return tables;
        }

        private static JSONNode LoadJson(string fileName)
        {
            string path = "Luban/" + fileName;
            var asset = Resources.Load<TextAsset>(path);
            if (!asset) throw new FileNotFoundException("Resources/" + path + ".json");
            string text = asset.text.Trim();
            if (!text.StartsWith("[", StringComparison.Ordinal) || !text.EndsWith("]", StringComparison.Ordinal))
                throw new InvalidDataException("Invalid JSON array " + path);
            var json = JSON.Parse(text);
            if (json == null || !json.IsArray) throw new InvalidDataException(path);
            return json;
        }

#if UNITY_EDITOR
        public static Action<UFE3D.MoveSetInfo,UFE3D.AnimationMapData> SaveRecording;
#endif
    }
}

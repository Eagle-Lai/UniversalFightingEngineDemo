using UnityEditor;

namespace UFE3D
{
    public class GlobalAsset
    {
        [MenuItem("Assets/Create/UFE/Global Config File")]
        public static void CreateAsset()
        {
            ExcelConfig.Create<GlobalInfo>();
        }
    }
}
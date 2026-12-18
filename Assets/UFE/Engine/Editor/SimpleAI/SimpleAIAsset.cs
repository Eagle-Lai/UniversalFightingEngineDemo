using UnityEditor;

namespace UFE3D
{
    public class SimpleAIAsset
    {
        [MenuItem("Assets/Create/UFE/Simple A.I. File")]
        public static void CreateAsset()
        {
            ExcelConfig.Create<SimpleAIBehaviour>();
        }
    }
}
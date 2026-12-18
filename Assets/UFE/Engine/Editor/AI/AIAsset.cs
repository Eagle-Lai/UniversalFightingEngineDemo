#if !UFE_LITE
using UnityEditor;

namespace UFE3D
{
    public class AIAsset
    {
        [MenuItem("Assets/Create/UFE/A.I. File")]
        public static void CreateAsset()
        {
            ExcelConfig.Create<AIInfo>();
        }
    }
}
#endif
using UnityEditor;

namespace UFE3D
{
    public class MoveSetAsset
    {
        [MenuItem("Assets/Create/UFE/Move Set File")]
        public static void CreateAsset()
        {
            ExcelConfig.Create<MoveSetInfo>();
        }
    }
}
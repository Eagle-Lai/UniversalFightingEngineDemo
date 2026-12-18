using UnityEditor;

namespace UFE3D
{
    public class CharacterAsset
    {
        [MenuItem("Assets/Create/UFE/Character File")]
        public static void CreateAsset()
        {
            ExcelConfig.Create<UFE3D.CharacterInfo>();
        }
    }
}
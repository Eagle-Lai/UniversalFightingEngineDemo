using UnityEngine;
using UnityEngine.UI;

// Presentation only. The English identifiers still drive move overrides and saved selections.
public static class HarborRoster
{
    public static readonly string[] Names = { "沉钟", "炉叔", "阿闪", "绯折", "琢牙", "桃汐", "缆山", "听雨", "逐鸥", "墨潮", "驰轮", "双拍" };
    static readonly string[] Roman = { "Chen Zhong", "Lu Shu", "A Shan", "Fei Zhe", "Zhuo Ya", "Tao Xi", "Lan Shan", "Ting Yu", "Zhu Ou", "Mo Chao", "Chi Lun", "Shuang Pai" };
    static int Index(string id) => id switch {
        "Robot Kyle" or "Robot Kyle Arena" => 0, "Ethan" => 1, "Ellen" => 2,
        "Mecanim Bot" => 3, "Mike" => 4, "Suzan" => 5, "LanShan"=>6,"TingYu"=>7,"ZhuOu"=>8,"MoChao"=>9,"ChiLun"=>10,"ShuangPai"=>11, _ => -1
    };
    public static string Display(string id) { int i=Index(id); return i>=0 ? Names[i] : id; }
    static Font font;
    public static void Label(Text label, string id)
    {
        int i=Index(id);
        if(i<0){label.text=id;return;}
        if(!font) font=Font.CreateDynamicFontFromOSFont(new[]{"Microsoft YaHei","PingFang SC","Noto Sans CJK SC","SimHei"},32);
        if(font && font.HasCharacter(Names[i][0])) {label.font=font; label.text=Names[i];}
        else label.text=Roman[i];
    }

    public static void Apply(GameConfig.ModelStore store)
    {
        AShanCombat.Register(store);
        foreach(var record in store.Records)
        {
            if(record is not UFE3D.CharacterInfo fighter)continue;
            int i=Index(fighter.characterName);
            if(i<0)continue;
            var face=Resources.Load<Texture2D>("HarborFaces/"+i);
            if(face)fighter.profilePictureSmall=fighter.profilePictureBig=face;
        }
    }
}

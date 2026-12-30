using System;
namespace HarborV2 {
 public enum Strike { Mid, Overhead, Low, Sweep, Throw, Projectile }
 public enum Defense { Normal, HalfDamage, Deflected }
 // One copy per simulation frame. All caller-supplied move frames are 1-based.
 public struct FiveState {
  public int roster,stock,meter,idle,retreatSteps,parrySteps,comboMask;
  public bool stanceB,hitAward,stockAward,absorbed,pendingRelease,charged,followed,antiAir;
  public string move;
  public static FiveState Start(int id){
   if(id!=0&&id!=1&&id!=3&&id!=4&&id!=5)throw new ArgumentOutOfRangeException();
   return new FiveState{roster=id,stock=id==1?1:0};
  }
  public static int Cost(string id){
   if(id.Length!=2||!int.TryParse(id,out int n)||n<79||n>88)return 0;
   return n<83?25:n<87?50:100;
  }
  public bool Begin(string id){
   int cost=Cost(id),spend=id=="62"?(roster==1?2:1):0;
   if(stock<spend||meter<cost||id=="59"&&stanceB||id=="60"&&!stanceB)return false;
   if(roster==4&&followed&&(id=="45"||id=="46"||id=="47"||id=="73"))return false;
   if(roster==4&&id=="73"&&antiAir)followed=true;
   meter-=cost;stock-=spend;move=id;pendingRelease=charged=hitAward=stockAward=absorbed=false;parrySteps=0;
   return true;
  }
  public void Frame(int f){
   if(f==8&&(move=="59"||move=="60"))stanceB=move=="59";
   if(roster==0&&move=="41"&&f==18&&!charged){Gain();charged=true;}
  }
  public void End(bool complete){
   if(complete&&roster==5&&move=="20")retreatSteps=12;
   move=null;parrySteps=0;
  }
  public void InputStep(bool freeze){
   if(parrySteps>0){parrySteps--;return;}
   if(freeze)return;
   if(retreatSteps>0)retreatSteps--;
   if(roster==1&&++idle>=150){idle=0;stock=Math.Max(0,stock-1);}
  }
  public void Land(){followed=antiAir=false;}
  public void EndCombo(){comboMask=0;}
  void Gain(){stock=Math.Min(roster==1?4:3,stock+1);}
  public void StandBlock(bool heavy,bool firstContact){
   if(roster==0&&heavy&&firstContact)Gain();
   if(roster==1)idle=0;
  }
  public Defense Defend(int f,Strike kind){
   if(kind!=Strike.Mid&&kind!=Strike.Overhead)return Defense.Normal;
   if(roster==0&&move=="62"&&f>=5&&f<=10&&!absorbed){absorbed=true;return Defense.HalfDamage;}
   if(roster==5&&move=="41"&&f>=5&&f<=(stanceB?8:9)&&!absorbed){
    absorbed=true;parrySteps=4;Gain();return Defense.Deflected;
   }
   return Defense.Normal;
  }
  public void Contact(bool blocked,bool last,bool airborne=false,bool counter=false){
   if(move==null)return;
   if(roster==1)idle=0;
   if(!hitAward&&Cost(move)==0){meter=Math.Min(100,meter+(blocked?2:4));hitAward=true;}
   if(stockAward)return;
   if(roster==1&&(move=="35"||!blocked&&(move=="67"||move=="68"))){Gain();stockAward=true;}
   if(blocked)return;
   if(roster==3&&last){
    int bit=move=="38"?1:move=="40"?2:move=="45"?4:0;
    if(bit!=0&&(comboMask&bit)==0){comboMask|=bit;Gain();stockAward=true;}
   }
   if(roster==4&&(move=="45"||move=="46"||move=="47")&&(airborne||counter)){
    antiAir=airborne;Gain();stockAward=true;
   }
   if(roster==5&&move=="29"&&retreatSteps>0){Gain();stockAward=true;retreatSteps=0;}
  }
  public int Release(int frame,bool release,bool dash){
   if(roster!=0||move!="41")return 0;
   if(dash&&frame>=9&&frame<=25)return 19;
   if(frame>=36)return 69;
   pendingRelease|=release;
   if(!pendingRelease||frame<6)return 0;
   return frame<18?67:frame<30?68:69;
  }
  public int Branch(int frame,int button,bool finalHit,bool blocked=false,int postContactStep=0){
   int key=button==1?0:button==4?1:button==6?2:-1;
   if(key<0)return 0;
   if(roster==5&&move=="41")return parrySteps>0?67+key:0;
   if(roster==3&&move=="37")return (finalHit||blocked)&&postContactStep>=1&&postContactStep<=4?70+key:0;
   if(!finalHit||blocked)return 0;
   bool Window(int lo,int hi)=>frame>=lo&&frame<=hi;
   switch(roster){
    case 0:return move=="38"&&Window(12,16)?70+key:move=="45"&&Window(12,16)?73+key:move=="62"&&Window(13,17)?76+key:0;
    case 1:
     if(move=="35")return key==0&&Window(15,19)?67:0;
     if(move=="67")return Window(9,12)?(key==2?69:68):0;
     return (move=="A02"||move=="B02")&&Window(12,16)?70+key:move=="45"&&Window(11,15)?73+key:move=="38"&&Window(11,15)?76+key:0;
    case 3:return move=="38"&&Window(15,19)?67+key:move=="45"&&Window(10,14)?73+key:move=="62"&&Window(9,13)?76+key:0;
    case 4:return move=="38"&&Window(11,15)?67+key:move=="42"&&Window(10,14)?70+key:move=="45"&&Window(7,11)&&!(key==0&&followed)?73+key:move=="62"&&Window(10,14)?76+key:0;
    case 5:return move=="38"&&Window(15,19)?70+key:move=="45"&&Window(10,14)?73+key:move=="62"&&Window(10,14)?76+key:0;
   }
   return 0;
  }
  public static bool ThrowAllowed(bool airborne,bool inStun,int separation,int reach)=>!airborne&&!inStun&&separation>=0&&separation<=reach;
  public static bool Escape(int code,int step)=>step>=1&&((code==21||code==22)&&step<=7||(code==51||code==52)&&step<=5);
  public static string Victim(int attacker,int code){
   if(attacker<0||attacker>11||!Escape(code,1))throw new ArgumentOutOfRangeException();
   return "V"+attacker.ToString("00")+"C"+code;
  }
 }
}


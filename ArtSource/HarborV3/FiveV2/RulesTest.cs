using System;
using HarborV2;
public static class RulesTest {
 static int count;
 static void Assert(bool v,string name){if(!v)throw new Exception(name);count++;}
 public static string Test(){
 foreach(int i in new[]{0,1,3,4,5}){
  var s=FiveState.Start(i);
  Assert(!s.Begin("62"),"stock");s.stock=i==1?2:1;Assert(s.Begin("62")&&s.stock==0,"cost");
  s.Begin("59");s.Frame(7);s.End(false);Assert(!s.stanceB,"interrupt");s.Begin("59");s.Frame(8);Assert(s.stanceB&&!s.Begin("59"),"stance");
  s.Begin("60");s.Frame(8);Assert(!s.stanceB,"reset");
  for(int a=79;a<=88;a++){
   int cost=a<=82?25:a<=86?50:100;s.meter=cost-1;Assert(!s.Begin(a.ToString()),"meter");
   s.meter=cost;Assert(s.Begin(a.ToString())&&s.meter==0,"meter debit");s.Contact(false,true);Assert(s.meter==0,"refund");
  }
 }
 for(int t=1;t<=36;t++){
  var s=FiveState.Start(0);s.Begin("41");int result=0;
  for(int f=1;f<=Math.Max(6,t);f++){s.Frame(f);result=s.Release(f,f==t,false);}
  Assert(result==(t<18?67:t<30?68:69)&&s.stock==(t>=18?1:0),"charge");
  Assert(s.Release(t,true,true)==(t>=9&&t<=25?19:t<6?0:t<18?67:t<30?68:69),"dash");
 }
 for(int f=1;f<=12;f++)foreach(Strike type in Enum.GetValues(typeof(Strike))){
  var s=FiveState.Start(0);s.stock=1;s.Begin("62");
  bool eligible=type==Strike.Mid||type==Strike.Overhead;
  Assert((s.Defend(f,type)==Defense.HalfDamage)==(eligible&&f>=5&&f<=10),"armor");
  Assert(s.Defend(f,type)==Defense.Normal,"second");
  foreach(bool b in new[]{false,true}){
   s=FiveState.Start(5);s.stanceB=b;s.Begin("41");bool ok=eligible&&f>=5&&f<=(b?8:9);
   Assert((s.Defend(f,type)==Defense.Deflected)==ok,"parry");
   for(int j=0;j<5;j++){Assert(s.Branch(f,4,false)==(ok&&j<4?68:0),"follow");s.InputStep(true);}
  }
 }
 var h=FiveState.Start(1);h.Begin("35");h.Contact(true,true);h.Contact(true,true);
 Assert(h.stock==2&&h.meter==2&&h.Branch(15,1,false,true)==0,"block");for(int f=0;f<149;f++)h.InputStep(false);
 h.InputStep(true);Assert(h.stock==2,"freeze");h.InputStep(false);Assert(h.stock==1,"cool");
 for(int f=1;f<=33;f++)Assert(h.Branch(f,1,true)==(f>=15&&f<=19?67:0),"35 window");
 h.Begin("67");Assert(h.Branch(9,4,true)==68&&h.Branch(12,6,true)==69&&h.Branch(13,4,true)==0,"67");
 var z=FiveState.Start(4);z.Begin("45");z.Contact(false,true,true,true);
 Assert(z.stock==1&&z.Begin("73")&&!z.Begin("73")&&!z.Begin("47"),"air");z.Land();Assert(z.Begin("45"),"land");
 var g=FiveState.Start(3);g.Begin("38");g.Contact(false,false);Assert(g.stock==0,"first");g.Contact(false,true);g.Begin("38");g.Contact(false,true);Assert(g.stock==1,"repeat");g.EndCombo();g.Begin("38");g.Contact(false,true);Assert(g.stock==2,"combo");
 for(int a=0;a<12;a++)foreach(int k in new[]{21,22,51,52}){
  int n=k<50?7:5;Assert(FiveState.Victim(a,k)=="V"+a.ToString("00")+"C"+k,"victim");
  for(int step=0;step<=n+1;step++)Assert(FiveState.Escape(k,step)==(step>=1&&step<=n),"escape");
 }
 Assert(!FiveState.ThrowAllowed(true,false,20,80)&&!FiveState.ThrowAllowed(false,true,20,80)&&!FiveState.ThrowAllowed(false,false,81,80)&&FiveState.ThrowAllowed(false,false,80,80),"miss");
 return count+" assertions passed";
 }
}

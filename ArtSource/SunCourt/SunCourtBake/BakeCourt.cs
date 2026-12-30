#if UNITY_EDITOR
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using System;
using System.IO;
using V=UnityEngine.Vector3;
using Q=UnityEngine.Quaternion;
using M=UnityEngine.Mathf;
public partial class SunCourtBaker {
    static string Target => System.IO.Path.GetFullPath(System.IO.Path.Combine(Application.dataPath,"..","SunCourtLayers"));
    Camera eye;
    Material unwrap;
    public static void BakeCourt() {
        if(!Application.isBatchMode)return;
        try {
            EditorSceneManager.NewScene(NewSceneSetup.EmptyScene);
            if(Directory.Exists(Target)) throw new IOException("Output already exists. Choose a fresh bake workspace.");
            Directory.CreateDirectory(Target);
            new SunCourtBaker().BakeLayers();
            Debug.Log("BAKE_OK");
            EditorApplication.Exit(0);
        } catch(Exception ex){ Debug.LogException(ex); EditorApplication.Exit(1); }
    }
    void SavePlate(Texture2D tex,string name){
        tex.Apply(false);
        File.WriteAllBytes(System.IO.Path.Combine(Target,name+".png"),tex.EncodeToPNG());
        Debug.Log("PLATE "+name+" "+tex.width+"x"+tex.height);
        UnityEngine.Object.DestroyImmediate(tex);
    }
    void Panorama(string name,int first,int count,int width,int height,float low,float high,bool alpha){
        var tex=new Texture2D(width,height,alpha?TextureFormat.RGBA32:TextureFormat.RGB24,false,false);
        var src=RenderTexture.GetTemporary(1152,2560,24);
        var target=RenderTexture.GetTemporary(width/count,height,0);
        src.filterMode=FilterMode.Bilinear;
        eye.targetTexture=src;
        eye.transform.position=P(0,4,0);
        eye.projectionMatrix=Matrix4x4.Frustum(-.23f,.23f,-.36f,.66f,1,700);
        unwrap.SetVector("_Range",new Vector4(low,high,0,0));
        for(int i=0;i<count;i++){
            eye.transform.rotation=Q.Euler(0,(i+first)*22.5f,0);
            eye.Render();
            Graphics.Blit(src,target,unwrap);
            RenderTexture.active=target;
            tex.ReadPixels(new Rect(0,0,width/count,height),i*width/count,0,false);
        }
        eye.targetTexture=null;RenderTexture.active=null;
        RenderTexture.ReleaseTemporary(src);RenderTexture.ReleaseTemporary(target);
        SavePlate(tex,name);
    }
    void RearValley(){
        var saved=dice; dice=new System.Random(12673);
        for(int i=0;i<17;i++){
            float a=155+10.4f*i+R(-2,2);
            V v=Q.Euler(0,a,0)*Z*R(188,272);
            At(v.x,R(20,54),v.z,a); Crag(R(12,31),110,false);
            v=Q.Euler(0,a-3,0)*Z*R(119,172);
            At(v.x,R(4,21),v.z,a);Crag(R(10,17),82);
        }
        for(int i=0;i<11;i++){
            float a=129+15.7f*i;
            V v=Q.Euler(0,a,0)*Z*R(77,115);
            float y=R(-3,12);
            At(v.x,y,v.z,a);Crag(12,65);
            if(i==1||i==6||i==10){
                At(v.x,y+.3f,v.z,a+4);modelScale=.65f; Pagoda(i==6?5:3);modelScale=1;
            }
            if(i==0||i==3||i==8){
                v-=Q.Euler(0,a,0)*Z*7.4f;
                At(v.x,y+.61f,v.z,a); Falls(4.7f,40);
            }
        }
        dice=saved;At(0,0,0);
    }
    void BackGardens(){
        for(int i=0;i<10;i++){
            float a=136+i*14.9f;
            var v=Q.Euler(0,a,0)*Z*R(34,39);
            At(v.x,-.4f,v.z,a);
            RockGarden(6.1f);
            if(i==1||i==8){modelScale=i==1?.811f:.69f; Peach(false);modelScale=1;}
            else if (i==5) {modelScale=.8f;Pavilion();modelScale=1;}
            else {Pine(P(-2,0,0),R(3,7)); Pine(P(2,0,-1),R(3,5));}
        }
        At(0,0,0);
    }
    void BakeLayers(){
        eye=new GameObject("Bake").AddComponent<Camera>();
        eye.enabled=false;eye.clearFlags=CameraClearFlags.SolidColor;eye.backgroundColor=Color.clear;
        eye.nearClipPlane=1;eye.farClipPlane=700;eye.allowHDR=false;eye.allowMSAA=false;
        eye.useOcclusionCulling=false;
        unwrap=new Material(AssetDatabase.LoadAssetAtPath<Shader>("Assets/Editor/SunCourtBake/Cylinder.shader"));
        Valley();RearValley();
        var peaks=Flush("Mountains","PaintedSurface");
        Terrace(); BackGardens();
        var garden=Flush("Spring","PaintedSurface");
        SunShadow(garden);
        garden.enabled=false;
        B(0,0,0,760,660,760,dark);
        var sky=Flush("Clouds","Clouds");
        Panorama("CloudSea",-7,16,4096,512,-.295f,.52f,false);
        peaks.enabled=sky.enabled=false;
        garden.enabled=true;
        Panorama("Blossom",-2,8,4096,1024,-.18f,.526f,true);
        Panorama("Pines",6,8,2048,512,-.18f,.526f,true);
        garden.enabled=false;
        Railing();
        for(int i=0;i<ps.Count;i++){var p=ps[i];ps[i]=new V(p.x*1.55f,p.y*1.24f,p.z*1.55f);}
        var rails=Flush("Rail shadows","PaintedSurface");
        SunShadow(rails);rails.enabled=false;
        At(0,0,0);
        for(int i=0;i<1250;i++){
            float a=R(-3.14f,3.14f),r=R(9,40);
            V t=P(M.Cos(a)*r,.024f,M.Sin(a)*r);
            Petal(t,R(.039f,.128f),true);
        }
        for(int j=0;j<34;j++){
            V t=P(R(-25,29),.026f,R(-27,27));if(t.magnitude<8)continue;
            for(int i=0;i<14;i++)Petal(t+P(R(-1.7f,1.36f),0,R(-.92f,.76f)),R(.046f,.14f),true);
        }
        Flush("Fallen petals","PaintedSurface");
        B(0,-.08f,0,90,.16f,90,dark);Flush("Stone and gold","BakedStone");
        eye.ResetProjectionMatrix();eye.orthographic=true;eye.orthographicSize=42;
        eye.transform.SetPositionAndRotation(P(0,18,0),Q.Euler(90,0,0));
        eye.aspect=1;
        var tile=RenderTexture.GetTemporary(4096,4096,24);
        eye.targetTexture=tile;
        eye.Render();RenderTexture.active=tile;
        var tex=new Texture2D(4096,4096,TextureFormat.RGB24,false);
        tex.ReadPixels(new Rect(0,0,4096,4096),0,0,false);
        eye.targetTexture=null;RenderTexture.active=null;RenderTexture.ReleaseTemporary(tile);
        SavePlate(tex,"Taiji");
    }
}
#endif
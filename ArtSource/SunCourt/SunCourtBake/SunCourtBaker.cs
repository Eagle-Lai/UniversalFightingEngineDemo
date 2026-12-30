#if UNITY_EDITOR
using UnityEngine;
using UnityEditor;
using UnityEngine.Rendering;
using System.Collections.Generic;

using System;
using V=UnityEngine.Vector3;
using Q=UnityEngine.Quaternion;
using M=UnityEngine.Mathf;

public partial class SunCourtBaker {
    List<V> ps=new(),ns=new();
    List<Color> cs=new();
    List<Vector2> ts=new();
    List<int> ix=new();
    V U=V.up, X=V.right, Z=V.forward;
    V org=V.zero;
    Q q=Q.identity;
    System.Random dice=new(70506);
    const int dark=0x293d52, ink=0x284251, jade=0x126e72, lake=0x258786, turquoise=0x39a397, ivory=0xf6ebcc, marble=0xded8c1, warm=0xffdf8c, gold=0xf8b942, deepgold=0xbd712d, wood=0x94332a, scarlet=0xdf4129, red=0xf13027, plum=0x632f29, bark=0x623c36, leaf=0x448452;
    void Tri(V a,V b,V d,V n,Color col){
        int i=ps.Count;
        Vert(a,n,col,new Vector2(0,0));Vert(b,n,col,new Vector2(1,0));Vert(d,n,col,new Vector2(.5f,1));ix.AddRange(new[]{i,i+1,i+2});
    }
    void Panel(V a,V b,V c,V d,int color,float kind=0){
        var n=V.Cross(b-a,d-a).normalized;
        if(n.y<0)n=-n;
        Face(a,b,c,d,n,Col(color,kind));
    }
    float R(float a,float b)=>a+(b-a)*(float)dice.NextDouble();
    int Pick(params int[] a)=>a[dice.Next(a.Length)];
    V P(float x,float y,float z)=>new V(x,y,z);
    float modelScale=1;
    V Map(V a)=>org+q*(a*modelScale);
    void At(float x,float y,float z,float yaw=0){org=P(x,y,z);q=Q.Euler(0,yaw,0);}
    static Color Col(int c,float glow=0)=>new Color(((c>>16)&255)/255f,((c>>8)&255)/255f,(c&255)/255f,glow);
    static int Shade(int c,float f){var t=Col(c)*f;return ((int)(t.r*255)<<16)+((int)(t.g*255)<<8)+(int)(t.b*255);}
    void Vert(V a,V n,Color c,Vector2 uv){ps.Add(Map(a));ns.Add(q*n);cs.Add(c);ts.Add(uv);}
    void Face(V a,V b,V d,V e,V n,Color col){
        int i=ps.Count;
        Vert(a,n,col,new Vector2(0,0));Vert(b,n,col,new Vector2(1,0));Vert(d,n,col,new Vector2(1,1));Vert(e,n,col,new Vector2(0,1));
        ix.AddRange(new[]{i,i+1,i+2,i,i+2,i+3});
    }
    void Block(V o,V dim,Q rot,int c,float lit=0){
        var x=rot*X*dim.x*.5f; var y=rot*U*dim.y*.5f; var z=rot*Z*dim.z*.5f;
        var col=Col(c,lit);
        void Side(V center,V a,V b,V normal){Face(center-a-b,center+a-b,center+a+b,center-a+b,normal,col);}
        Side(o-z,x,y,rot*(-Z));Side(o+z,-x,y,rot*Z);
        Side(o-y,-x,z,rot*(-U));Side(o+y,x,z,rot*U);
        Side(o-x,-z,y,rot*(-X));Side(o+x,z,y,rot*X);
    }
    void B(float x,float y,float z,float w,float h,float d,int c,float g=0)=>Block(P(x,y,z),P(w,h,d),Q.identity,c,g);
    void Bar(V a,V b,float w,float h,int c,float g=0){
        V ab=b-a; if(ab.magnitude<.0001f)return;
        var up=Math.Abs(ab.normalized.y)>.999?Z:U;
        Block((a+b)*.5f,P(w,h,ab.magnitude),Q.LookRotation(ab,up),c,g);
    }
    void Tube(V a,V b,float r,int c,int n=12,float g=0,float end=-1,bool cap=true){
        if(end<0)end=r;
        V axis=(b-a).normalized;
        V x=V.Cross(axis,M.Abs(axis.y)<.99f?U:X).normalized, y=V.Cross(axis,x);
        V Circ(float t)=>x*M.Cos(t*6.2831853f/n)+y*M.Sin(t*6.2831853f/n);
        var col=Col(c,g);
        for(int i=0;i<n;i++){
            V f=Circ(i),t=Circ(i+1),nf=(f+t).normalized;
            Face(a+r*f,a+r*t,b+end*t,b+end*f,(nf+axis*((r-end)/Math.Max(.001f,(a-b).magnitude))).normalized,col);
            if(cap){Face(a,a+r*t,a+r*f,a,-axis,col);Face(b,b+end*f,b+end*t,b,axis,col);}
        }
    }
    void C(float x,float y,float z,float r,float h,int c,int n=16,float g=0,float end=-1)=>Tube(P(x,y,z),P(x,y+h,z),r,c,n,g,end);
    void Path(Func<float,V> f,int k,float radius,int c,int sides=7,float glow=0){
        V p=f(0);
        for(int i=1;i<=k;i++){V b=f((float)i/k);Tube(p,b,radius,c,sides,glow,-1,true);p=b;}
    }
    void Cable(V a,V b,float sag,float r,int c,int steps=14){
        Path(t=>V.Lerp(a,b,t)-U*(4*sag*t*(1-t)),steps,r,c);
    }
    void Ring(V p,V a,V b,float rad,float thick,int color,int k=24){
        Path(t=>p+(a*M.Cos(t*6.2831853f)+b*M.Sin(t*6.2831853f))*rad,k,thick,color,8);
    }
    MeshRenderer Flush(string name,string shader){
        var mesh=new Mesh {indexFormat=IndexFormat.UInt32,name=name};
        mesh.SetVertices(ps);mesh.SetColors(cs);mesh.SetNormals(ns);mesh.SetUVs(0,ts);mesh.SetTriangles(ix,0);mesh.RecalculateBounds();
        var obj=new GameObject(name,typeof(MeshFilter),typeof(MeshRenderer));obj.GetComponent<MeshFilter>().sharedMesh=mesh;
        var mr=obj.GetComponent<MeshRenderer>();
        mr.sharedMaterial=new Material(AssetDatabase.LoadAssetAtPath<Shader>("Assets/Editor/SunCourtBake/"+shader+".shader"));
        mr.shadowCastingMode=ShadowCastingMode.Off;
        ps.Clear();cs.Clear();ts.Clear();ns.Clear();ix.Clear();return mr;
    }


    static RenderTexture sun;
    void SunShadow(MeshRenderer all){
        if(!sun)sun=new RenderTexture(4096,4096,0,RenderTextureFormat.RFloat,RenderTextureReadWrite.Linear){filterMode=FilterMode.Point,wrapMode=TextureWrapMode.Clamp};
        var cb=new CommandBuffer();
        cb.SetRenderTarget(sun);cb.ClearRenderTarget(false,true,Color.black);
        var mat=new Material(AssetDatabase.LoadAssetAtPath<Shader>("Assets/Editor/SunCourtBake/SunDepth.shader"));
        cb.DrawMesh(all.GetComponent<MeshFilter>().sharedMesh,Matrix4x4.identity,mat);
        Graphics.ExecuteCommandBuffer(cb);cb.Release();
        Shader.SetGlobalTexture("_SunMask",sun);
    }
}
#endif

float3 surface(float2 uv, float3 ink, float k, float t) {
    float3 c=float3(.034,.027,.061);
    float2 p=plane(uv);
    for(int i=0;i<8;i++){
     float f=i/7.;
     float x=p.x*(2.4+3.*k)+t*.29+f*1.8;
     float y=p.y+.14*sin(x)+.06*sin(x*1.77-t*.4)+f*.56-.28;
     float3 satin=lerp(float3(.3,.32,.88),ink,f);
     float width=exp(-abs(y)*(14.+12.*f));
     c=c*(1.-.54*width)+satin*(.48*width+.7*exp(-abs(y)*155.));
    }
    return c;
}

float3 surface(float2 uv, float3 ink, float k, float t) {
    float2 p=plane(uv)*(2.+k*9.)+t*.1;
    float n=0.;
    float amp=.5;
    for(int i=0;i<5;i++){
     float2 a=floor(p);float2 f=frac(p);f=f*f*(3.-2.*f);
     n+=amp*lerp(lerp(hash2(a),hash2(a+float2(1,0)),f.x),lerp(hash2(a+float2(0,1)),hash2(a+1.),f.x),f.y);
     amp*=.55;p=p*2.04+41.;
    }
    return ink*n*n+float3(.03,.037,.084);
}

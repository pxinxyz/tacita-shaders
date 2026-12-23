float3 surface(float2 uv, float3 ink, float k, float t) {
    float3 c=sampleMap(uv).rgb;
    float3 blur=float3(0.);
    for(int i=0;i<20;i++){
     float a=float(i)*2.39996;
     float2 q=uv+float2(cos(a)*.5625,sin(a))*(.003+.0025*float(i));
     float3 s=sampleMap(q).rgb;
     blur+=s*smoothstep(k-.08,k+.08,max(s.r,max(s.g,s.b)));
    }
    return c+ink*blur*.087;
}

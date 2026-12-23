float3 surface(float2 uv, float3 ink, float k, float t) {
    float2 p=plane(uv);
    float r=length(p);
    float a=r*(18.+k*58.)-t*3.;
    float2 normal=p/max(r,.0001);
    float2 q=uv+normal*.032*cos(a)*exp(-r*2.);
    return sampleMap(q).rgb+ink*pow(saturate(sin(a)),5.)*.33*exp(-r*2.);
}

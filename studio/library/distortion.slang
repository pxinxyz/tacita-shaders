float3 surface(float2 uv, float3 ink, float k, float t) {
    float2 displacement=float2(sin(uv.y*17.+t*1.2),cos(uv.x*14.-t));
    float2 q=uv+k*displacement*.115;
    return sampleMap(q).rgb*lerp(float3(1.),ink,.15);
}

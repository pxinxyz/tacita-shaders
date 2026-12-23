float3 surface(float2 uv, float3 ink, float k, float t) {
    float2 q=(uv-.5)*(.5+2.5*k)+.5;
    float4 p=sampleMap(q);
    return p.rgb*p.a*lerp(float3(1.),ink,.18);
}

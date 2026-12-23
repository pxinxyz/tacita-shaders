float3 surface(float2 uv, float3 ink, float k, float t) {
    float2 p=plane(uv);
    float d=abs(length(p)-.27);
    return float3(.026,.019,.054)+ink*(exp(-d*310.)+.72*exp(-d/(.012+.17*k)));
}

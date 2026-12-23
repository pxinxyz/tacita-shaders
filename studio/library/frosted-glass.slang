float3 surface(float2 uv, float3 ink, float k, float t) {
    float2 grain=float2(hash2(uv*frame.resolution),hash2(uv.yx*frame.resolution))-.5;
    float3 f=blurMap(uv+grain*.016*k,.002+.039*k);
    return lerp(f,ink,.12+.14*k)+grain.x*.055+pow(1.-uv.y,6.)*.085;
}

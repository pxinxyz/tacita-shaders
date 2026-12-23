float3 surface(float2 uv, float3 ink, float k, float t) {
    float3 f=blurMap(uv,.018);
    float l=dot(f,float3(.3,.6,.1));
    float3 wash=lerp(float3(l),f,1.45);
    float noise=hash2(floor(uv*frame.resolution))-.5;
    return lerp(wash,ink*(.32+.32*l),k*.85)+noise*.04+.085*(1.-uv.y);
}

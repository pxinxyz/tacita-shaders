float3 surface(float2 uv, float3 ink, float k, float t) {
    float2 p=uv*frame.resolution;
    float grain=hash2(float2(floor(p.x/85.),floor(p.y)))-.5;
    float bands=hash2(float2(1.,floor(p.y*.52)))-.5;
    float shine=.18+.47*pow(.5+.5*cos(uv.x*8.+uv.y*.65+t*.35),3.);
    return ink*(shine+k*(grain*.26+bands*.19));
}

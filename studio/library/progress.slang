float3 surface(float2 uv, float3 ink, float k, float t) {
    float2 p=plane(uv);
    float progress=1.-smoothstep(k-.003,k+.003,uv.x);
    float band=1.-smoothstep(.146,.15,abs(p.y));
    float stripes=.88+.12*cos(48.*(p.x+p.y)-t*3.);
    return lerp(float3(.036,.043,.071),lerp(float3(.11,.12,.17),ink*stripes,progress),band);
}

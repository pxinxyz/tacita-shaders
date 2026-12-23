float3 surface(float2 uv, float3 ink, float k, float t) {
    float x=uv.x+.28*uv.y-frac(t*.23+.5)*2.+.35;
    float s=exp(-x*x/(.002+.04*k));
    return ink*(.13+.14*(1.-uv.y)+.44*s)+.26*s;
}

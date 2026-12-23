float3 surface(float2 uv, float3 ink, float k, float t) {
    float sweep=frac(t*.37+.5)*2.-.5;
    float d=abs(uv.x+.24*(uv.y-.5)-sweep);
    float band=1.-smoothstep(0.,.05+.38*k,d);
    float mask=1.-smoothstep(.26,.28,abs(frac(uv.y*4.)-.5));
    return float3(.04,.053,.08)+mask*ink*(.12+.65*band);
}

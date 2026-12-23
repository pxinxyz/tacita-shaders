float3 surface(float2 uv, float3 ink, float k, float t) {
    float4 source=sampleMap(uv);
    float mask=dot(source.rgb,float3(.38,.42,.20))*source.a;
    float cover=smoothstep(k-.045,k+.045,mask);
    return lerp(float3(.025,.031,.055),ink*(.55+.45*source.rgb),cover);
}

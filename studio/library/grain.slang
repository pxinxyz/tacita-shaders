float3 surface(float2 uv, float3 ink, float k, float t) {
    float2 px=floor(uv*frame.resolution/(1.+k*6.));
    float grain=(hash2(px)+hash2(px+53.))*.5;
    return ink*(.09+.62*grain*grain)+float3(.026,.031,.058);
}

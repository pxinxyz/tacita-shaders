float3 surface(float2 uv, float3 ink, float k, float t) {
    float a=k*6.2831853;
    float r=saturate(.5+dot(uv-.5,float2(cos(a),sin(a))));
    return lerp(float3(.062,.06,.19),ink,smoothstep(.03,.98,r));
}

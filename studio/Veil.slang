struct Params {
    [Knob(0.,1.,0.52)] float edge;
    [Knob(0.01,0.5,0.16)] float softness;
    [Knob(0.2,5.,1.)] float scale;
    [Knob(0.,1.,0.32)] float drift;
};

[ForceInline]
float4 apply(float2 uv, float4 under, float4 over,
             Texture2D<float4> mask, SamplerState linearTap, Params p) {
    float2 q = uv * p.scale + float2(frame.time*p.drift*0.12,0.);
    float4 texel = mask.Sample(linearTap,q);
    float v = dot(texel.rgb,float3(0.3,0.56,0.14))*texel.a;
    float w = smoothstep(p.edge-p.softness,p.edge+p.softness,0.58*uv.x+0.42*v);
    return lerp(under,over,w);
}

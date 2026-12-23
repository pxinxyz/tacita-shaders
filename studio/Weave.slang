struct Params {
    [Knob(0.,1.,0.5)] float balance;
    [Knob(0.2,4.,1.3)] float scale;
    [Knob(0.,1.,0.34)] float relief;
    [Knob(0.,1.,0.16)] float drift;
};

[ForceInline]
float4 apply(float2 uv, float4 ground, float4 light, float4 shadow,
             Texture2D<float4> warp, Texture2D<float4> grain, SamplerState warpTap, SamplerState grainTap, Params p) {
    float2 q = uv*p.scale + float2(frame.time*p.drift*0.08,0.);
    float a = warp.Sample(warpTap,q).r;
    float b = grain.Sample(grainTap,uv.yx + 0.15*a).g;
    float w = smoothstep(0.12,0.88,uv.x+0.4*(a-b)+p.balance-0.5);
    float4 dye = lerp(shadow,light,w);
    float4 result = lerp(ground,dye,0.25+0.35*w);
    result.rgb += p.relief*float3(0.62*a,0.33*b,0.5*(a+b));
    return result;
}

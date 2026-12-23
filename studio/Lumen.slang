struct Params {
    [Knob(0.,1.6,0.86)] float gain;
    [Knob(0.5,5.,1.9)] float scale;
    [Knob(0.,1.,0.35)] float drift;
};

struct Outputs {
    float4 surface;
    float4 bloom;
    float4 dust;
};

[ForceInline]
Outputs apply(float2 uv, float4 ground,
              Texture2D<float4> flow, Texture2D<float4> grain,
              SamplerState flowTap, SamplerState grainTap, Params p) {
    float time = frame.time*p.drift;
    float2 q = (uv-0.5)*p.scale+0.5;
    float a = flow.Sample(flowTap,q+float2(time*0.11,0.)).r;
    float b = grain.Sample(grainTap,q.yx+float2(0.13*a,time*0.065)).r;
    float curve = uv.y-0.51+0.15*sin(uv.x*5.4+time)+0.09*(a-0.4);
    float band = exp(-abs(curve)*17.);
    float3 hue = lerp(float3(0.18,0.52,0.96),float3(1.,0.14,0.38),smoothstep(0.24,0.79,uv.x));
    Outputs result;
    result.surface = float4(ground.rgb*(0.72+0.44*a)+hue*a*0.09,1.);
    result.bloom = float4(hue*p.gain*(band*0.83+0.32*exp(-abs(curve)*130.)),1.);
    result.dust = float4((0.5+hue)*b*(0.21+band),1.);
    return result;
}

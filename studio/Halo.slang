struct Params {
    [Knob(0.,1.,0.5)] float center;
    [Knob(0.04,0.46,0.26)] float radius;
    [Knob(0.,2.,0.86)] float glow;
    [Knob(0.,1.,0.34)] float motion;
    [Ink(1.,0.43,0.59,1.)] float4 tint;
};

[ForceInline]
float4 apply(float2 uv, float4 inputColor, Params p) {
    float2 q = plane(uv) - float2((p.center - 0.5) * 1.65, 0.);
    float a = atan2(q.y,q.x);
    float t = frame.time * p.motion;
    float d = length(q) - p.radius - 0.008 * sin(5. * a + 2. * t);
    float light = exp(-abs(d) * 120.) + 0.36 * exp(-abs(d) * 21.);
    float pulse = 0.74 + 0.26 * sin(a * 3. - t * 4.);
    float3 rgb = inputColor.rgb + p.tint.rgb * p.tint.a * (light * pulse * p.glow);
    return float4(saturate(rgb),inputColor.a);
}

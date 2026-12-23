struct Params {
    [Knob(0.,1.,0.64)] float amount;
    [Knob(1.,10.,3.)] float frequency;
    [Knob(0.,2.,0.44)] float drift;
    [Ink(0.42,0.77,1.,1.)] float4 tint;
};

[ForceInline]
float4 apply(float2 uv, float4 inputColor, Params p) {
    float2 q = plane(uv);
    float x = q.x + 0.25*sin(5.*q.y+frame.time*p.drift);
    float3 hue = 0.5 + 0.5*cos(6.28318*(x*p.frequency+float3(0.,0.33,0.67)));
    float3 rgb = inputColor.rgb*(0.5+hue)+p.tint.rgb*(hue*0.16);
    return float4(lerp(inputColor.rgb,rgb,p.amount*p.tint.a),inputColor.a);
}

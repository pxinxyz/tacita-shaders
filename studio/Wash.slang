struct Params {
    float amount;
    [Ink(0.82,0.4,0.64,1.)] float4 tint;
};

[ForceInline]
float4 apply(float2 uv, float4 inputColor, Params p) {
    float3 color = lerp(inputColor.rgb, p.tint.rgb, p.amount * p.tint.a * uv.x);
    return float4(color,inputColor.a);
}

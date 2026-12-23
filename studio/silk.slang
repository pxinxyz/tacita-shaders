struct Material {
    [Ink(0.18, 0.92, 0.77, 1.0)] float4 fiber;
    [Ink(0.28, 0.21, 0.94, 1.0)] float4 shadow;
    [Knob(0.1, 2.5, 1.15)] float folds;
    [Knob(0.0, 1.0, 0.44)] float speed;
    [Knob(0.0, 1.0, 0.62)] float shine;
};
[vk::binding(1,0)] ConstantBuffer<Material> mat;

[shader("fragment")]
float4 fs_main(Vertex v) : SV_Target {
    float2 p = plane(v.uv);
    float t = frame.time*mat.speed;
    float3 c = float3(.028,.03,.078);
    for (int i=0; i<9; i++) {
        float k = i*.125;
        float a = p.x * 4. * mat.folds + t + k * 2.;
        float y = p.y + .17*sin(a) + .09*cos(a*1.8-t) + .44*k-.21;
        float glow = exp(-abs(y)*12.);
        float line = exp(-abs(y)*120.);
        float3 color = lerp(mat.shadow.rgb*mat.shadow.a,
                            mat.fiber.rgb*mat.fiber.a,k);
        c *= 1.0 - .48*glow;
        c += color * (.35*glow + mat.shine*line);
    }
    c += (hash2(v.uv*frame.resolution)-.5)*.026;
    return float4(c,1.);
}

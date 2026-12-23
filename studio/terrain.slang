struct Material {
    [Knob(2.0, 32.0, 14.0)] float density;
    [Knob(0.0, 2.0, 0.9)] float warp;
    [Knob(0.0, 1.0, 0.38)] float speed;
    [Knob(0.5, 4.0, 1.2)] float width;
    [Ink(0.65, 0.96, 0.43, 1.0)] float4 contour;
};
[vk::binding(5,0)] ConstantBuffer<Material> mat;

[shader("fragment")]
float4 fs_main(Vertex v) : SV_Target {
    float2 p = plane(v.uv)*4.;
    float t = frame.time*mat.speed;
    p += .7*mat.warp*sin(1.7*p.yx+cos(p+t)+t);
    float h = sin(p.x+t)+sin(p.y)+.4*cos(2.*p.x-p.y);
    float f = .22*mat.density*h;
    float d = abs(frac(f+.5)-.5);
    float line = 1.-smoothstep(0.,max(.001,fwidth(f)*mat.width),d);
    float3 ink = mat.contour.rgb*mat.contour.a;
    float3 c = float3(.018,.062,.06) + ink*(.15+.04*h);
    c += ink * line * (.6+.32*cos(f*1.57));
    return float4(c,1.);
}

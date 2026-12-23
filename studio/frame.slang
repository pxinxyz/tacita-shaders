[__AttributeUsage(_AttributeTargets.Var)]
struct KnobAttribute { float low; float high; float initial; };
[__AttributeUsage(_AttributeTargets.Var)]
struct InkAttribute { float red; float green; float blue; float alpha; };
struct Frame { float2 resolution; float time; float pad; };
[vk::binding(0,0)] ConstantBuffer<Frame> frame;
struct Vertex { float4 position : SV_Position; float2 uv : TEXCOORD0; };
[shader("vertex")]
Vertex vs_main(uint id : SV_VertexID) {
    Vertex v;
    v.uv = float2((id << 1) & 2, id & 2);
    v.position = float4(v.uv * float2(2,-2) + float2(-1,1),0,1);
    return v;
}
float hash2(float2 p) {
    float3 q = frac(float3(p.xyx) * float3(.1031,.103,.0973));
    q += dot(q,q.yzx+33.33);
    return frac((q.x+q.y)*q.z);
}
float2 plane(float2 uv) {
    return (uv - .5) * float2(frame.resolution.x / frame.resolution.y,1.);
}

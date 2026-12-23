[vk::binding(0,1)] StructuredBuffer<float4> records;
struct Vertex {
    float4 position : SV_Position;
    float2 uv : TEXCOORD0;
    nointerpolation uint start : TEXCOORD1;
};
[shader("vertex")]
Vertex vs_main(uint id : SV_VertexID, uint index : SV_InstanceID) {
    Vertex v;
    v.start = index * RECORD_SIZE;
    float4 box = records[v.start];
    v.uv = float2(id & 1, id >> 1);
    float2 pos = box.xy + box.zw*v.uv;
    v.position = float4(pos*float2(2.,-2.)+float2(-1.,1.),0.,1.);
    return v;
}

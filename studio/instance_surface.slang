[shader("fragment")]
float4 fs_main(Vertex v) : SV_Target {
    SET_MATERIAL
    float4 style = records[v.start+1];
    float4 fill = shade(v);
    float2 extent = records[v.start].zw * float2(1280.,720.);
    float radius = min(12.,min(extent.x,extent.y)*0.12);
    float2 q = abs((v.uv-0.5)*extent)-0.5*extent+radius;
    float distance = length(max(q,0.))+min(max(q.x,q.y),0.)-radius;
    float3 rgb = fill.rgb*style.x;
    rgb = lerp(rgb,float3(0.067,0.084,0.108),style.w);
    float3 edge = lerp(float3(0.27,0.32,0.42),float3(1.,0.62,0.72),style.z);
    float width = 0.7 + style.y;
    rgb = lerp(rgb,edge,smoothstep(-width-0.5,-width+0.5,distance));
    return float4(lerp(rgb,float3(13.,16.,22.)/255.,smoothstep(-0.5,0.5,distance)),1.);
}

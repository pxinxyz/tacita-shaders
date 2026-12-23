[shader("fragment")]
float4 fs_main(Vertex v) : SV_Target {
    return float4(saturate(surface(v.uv,mat.tint.xyz,mat.value,frame.time)),1.);
}

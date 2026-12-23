[vk::binding(2,0)] Texture2D<float4> imageMap;
[vk::binding(3,0)] SamplerState imageTap;
float4 sampleMap(float2 uv) {
    return imageMap.SampleLevel(imageTap,uv,0.);
}
float3 blurMap(float2 uv,float spread) {
    float3 c = sampleMap(uv).rgb*2.;
    for (int j=0;j<20;j++) {
        float a=float(j)*2.39996;
        float r=sqrt((float(j)+.5)/20.);
        c+=sampleMap(uv+float2(.5625*cos(a),sin(a))*spread*r).rgb;
    }
    return c/22.;
}

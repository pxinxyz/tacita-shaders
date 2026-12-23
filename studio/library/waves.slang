float3 surface(float2 uv, float3 ink, float k, float t) {
    float2 p=plane(uv);
    float3 c=float3(.018,.044,.094);
    for(int i=0;i<16;i++){
     float f=i/15.;
     float y=p.y-.55*(f-.5)+k*.17*sin(7.*p.x+t+f*4.)+.042*cos(13.*p.x-t);
     c+=lerp(ink,float3(.73,.44,1.),f)*(.56*exp(-abs(y)*390.)+.06*exp(-abs(y)*48.));
    }
    return c;
}

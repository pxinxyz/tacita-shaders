float3 surface(float2 uv, float3 ink, float k, float t) {
    float2 p=plane(uv);
    float f=length(p+float2(.31,.16))+.16*sin(4.*p.y+t*.33)+.06*cos(8.*p.x-t*.27);
    float3 film=.52+.48*cos(f*(5.+k*16.)+float3(0.,2.1,4.2)+t*.35);
    return lerp(film,film*ink,.52)*(.46+.34*cos(f*5.))+float3(.071,.082,.16);
}

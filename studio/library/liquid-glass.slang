float3 surface(float2 uv, float3 ink, float k, float t) {
    float2 q=uv*2.-1.;
    float2 norm=q*q*q;
    float d=max(abs(q.x),abs(q.y));
    float2 off=norm*(.025+.13*k)+float2(sin(uv.y*9.+t),cos(uv.x*8.+t))*.025*k;
    float3 lens=float3(sampleMap(uv-off*(1.+.1*k)).r,sampleMap(uv-off).g,sampleMap(uv-off*(1.-.1*k)).b);
    float glint=pow(d,13.)*(.48+.46*sin(5.*q.x+6.*q.y+t));
    return lens*(1.06-.35*pow(d,6.))+ink*(glint+.035);
}

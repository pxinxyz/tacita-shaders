float3 surface(float2 uv, float3 ink, float k, float t) {
    float2 p=plane(uv);
    float a=p.y+.17*p.x+.07*sin(p.x*4.+t*.25);
    float r=.008+.24*k;
    float shine=exp(-abs(a-.13)/r)+.35*exp(-abs(a+.26)/(r*1.8));
    float horizon=.19+.27*smoothstep(-.12,.16,a)-.24*smoothstep(.09,.28,a);
    return ink*(horizon+.54*shine)+shine*.22;
}

float3 surface(float2 uv, float3 ink, float k, float t) {
    float2 p=plane(uv);
    float3 c=float3(.02,.023,.05);
    for(int i=0;i<4;i++){
     float f=float(i);
     float2 q=p*(9.+f*6.)+float2(t*(.12+f*.11),t*(.37+f*.16));
     float2 cell=floor(q);float seed=hash2(cell);
     float2 delta=frac(q)-(.2+.6*float2(seed,hash2(cell+21.)));
     float r=length(delta);
     float spark=exp(-r*15.)+.65*exp(-r*55.);
     c+=ink*spark*step(1.-k,hash2(cell-73.))*(.7+.3*cos(seed*24.+t));
    }
    return c;
}

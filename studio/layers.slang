struct Material {
    [Knob(0.,1.,0.18)] float opacity1;
    [Knob(0.,1.,0.22)] float opacity2;
    [Knob(0.1,6.,1.)] float tileA;
    [Knob(0.1,6.,1.6)] float tileB;
    [Knob(-1.,1.,0.)] float panA;
    [Knob(-1.,1.,0.)] float panB;
    [Knob(0.,1.,0.32)] float drift;
};
[vk::binding(4,0)] ConstantBuffer<Material> mat;
[vk::binding(8,0)] Texture2D<float4> cloth;
[vk::binding(9,0)] SamplerState repeatLinear;
[vk::binding(12,0)] Texture2D<float4> detail;

float4 pigment(float2 uv, int style) {
    float2 p = plane(uv);
    float t = frame.time * mat.drift;
    float3 ink = float3(.048,.024,.065);
    float3 rose = float3(1.,.51,.62);
    if(style == 3) {
        float x = p.x;
        float3 c = float3(.035,.053,.083);
        float3 moon = float3(.42,.55,.69);
        float3 blush = float3(.97,.52,.58);
        float t2 = t*.36;
        for(int j=0; j<7; j++) {
            float k = float(j)/6.;
            float y = .14*sin(x*3.9-1.0+2.9*k+t2) + .08*cos(2.4*x-2.*k+t2);
            y += .22*k-.1-.14*x+.035*sin(7.*x+k*3.+t2);
            float d = p.y-y;
            float l = pow(.5+.5*cos(x*4.5-4.*k+1.7+t2),2.);
            float3 silk = lerp(moon, blush,smoothstep(.1,.86,k));
            float light = (.09+.9*l)*exp(-abs(d)*11.);
            c += silk * light * (.22 + .5*exp(-abs(d)*165.));
            c = lerp(c, float3(.029,.043,.073),.75*smoothstep(0.,.003,d)*exp(-d*d*30.));
            c += silk*(.06+.43*l)*exp(-abs(d)*390.);
        }
        return float4(c,1.);
    }
    if(style == 1) return float4(lerp(ink,rose,uv.x*uv.y),1.);
    if(style == 2) return float4(ink,1.);
    float3 c = ink;
    for(int i=0;i<6;i++){
        float f = float(i)*.38;
        float a = p.y + .17*sin(4.*p.x+f+t) + .12*cos(p.x*2.5-f-t*.4) + .05*f;
        float s = .6+.38*cos(p.x*4.+f-t);
        c = lerp(c,ink,.55*smoothstep(.002,-.004,a));
        c += lerp(rose,float3(.47,.17,.44),f*.45)*s*(.62*exp(-abs(a)*64.)+.3*exp(-abs(a)*12.));
        c += rose*.28*exp(-abs(a)*430.);
    }
    return float4(saturate(c),1.);
}

struct Material {
    [Ink(1.0, 0.40, 0.55, 1.0)] float4 corona;
    [Knob(0.12, 0.42, 0.30)] float radius;
    [Knob(0.0, 2.0, 1.15)] float bloom;
    [Knob(0.0, 1.0, 0.72)] float turbulence;
    [Knob(0.0, 1.0, 0.36)] float speed;
    [Knob(0.0, 1.0, 0.64)] float dust;
};
[vk::binding(3,0)] ConstantBuffer<Material> mat;

[shader("fragment")]
float4 fs_main(Vertex v) : SV_Target {
    float2 p = plane(v.uv);
    float r = length(p);
    float a = atan2(p.y,p.x);
    float t = frame.time * mat.speed;
    float d = r - mat.radius;
    float h = sin(a*7+t) + .6*sin(a*17-t*3);
    float w = h + .4*sin(63*a+3*h-t) + .2*sin(157*a+t);
    float arc = .5 + .5*cos(a+2.3+.25*sin(t));
    float heat = (.1 + arc*arc) * mat.bloom;
    float g = max(0., d - mat.turbulence*w*.005);
    float fire = exp(-g*24.) * (.65+.22*w*mat.turbulence);
    float rays = pow(abs(sin(92.*a+h*5.)),9.) * exp(-g*19.);
    float rim = exp(-abs(d)*250.);
    float3 base = float3(.024,.013,.033);
    float2 pixel = floor(v.uv*frame.resolution);
    float star = pow(hash2(pixel),360.) * mat.dust;
    float3 ink = mat.corona.rgb * mat.corona.a;
    float3 sky = base + star + float3(.06,.035,.08)*exp(-g*6.);
    sky += ink*heat*(fire + .085*rays + .43*exp(-g*7.));
    float3 core = base + ink*heat*.28*exp(-abs(d)*35.);
    float3 c = lerp(core,sky,smoothstep(-.002,.001,d));
    c += (ink+.65)*rim*(.21+heat);
    c += ink*heat*exp(-abs(d)*80.)*.5;
    c += (hash2(pixel+45.)-.5)*.022;
    return float4(c,1.);
}

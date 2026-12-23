[shader("fragment")]
float4 fs_main(Vertex v) : SV_Target {
    SET_MATERIAL
    float4 tone = records[v.start+1];
    float4 data = records[v.start+2];
    float2 wh = records[v.start].zw*float2(1024.,768.);
    float2 uv = v.uv;
    float2 pixel = uv*wh;
    float radius = data.x == 2. ? wh.y * .5 : 7.;
    float2 d = abs(pixel - wh*.5)-wh*.5 + radius;
    float dist = length(max(d,0.))+min(max(d.x,d.y),0.)-radius;
    v.uv.y = .5+(uv.y-.5)*min(1.,wh.y*1.9/wh.x);
    if (data.x == 4.) v.uv.y = .5 + (uv.y-.5)*.62;
    float3 field = saturate(shade(v).rgb);
    float3 ink = tone.xyz;
    float bright = tone.w;
    float3 base = float3(.079,.096,.129);
    float3 col = base + bright*(field*.49+ink*.14);
    float rim = .16+bright*.44;
    if(data.x==2.) {
        col += ink*(.46*data.y);
        rim += data.y*.18;
    }
    if(data.x==3.) {
        float progress = 1.-smoothstep(-.6,.6,pixel.x-wh.x*data.y);
        col = lerp(base + field*.08,col + ink*.22,progress);
        col = lerp(col,ink,.84*(1.-smoothstep(.35,1.4,abs(pixel.x-wh.x*data.y))));
    }
    if(data.x==4.) {
        rim *= .6;
        col = base*.68 + (col-base)*.64;
        col = lerp(col,ink,.85*data.z*(1.-smoothstep(2.,4.,pixel.x)));
    }
    col = lerp(col,ink*rim,smoothstep(-1.45,-.45,dist));
    return float4(col,1.-smoothstep(-1.,0.,dist));
}

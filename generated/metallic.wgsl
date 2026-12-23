struct Material_std140_0
{
    @align(16) tint_0 : vec4<f32>,
    @align(16) value_0 : f32,
};

@binding(1) @group(0) var<uniform> mat_0 : Material_std140_0;
struct Frame_std140_0
{
    @align(16) resolution_0 : vec2<f32>,
    @align(8) time_0 : f32,
    @align(4) pad_0 : f32,
};

@binding(0) @group(0) var<uniform> frame_0 : Frame_std140_0;
struct Vertex_0
{
    @builtin(position) position_0 : vec4<f32>,
    @location(0) uv_0 : vec2<f32>,
};

@vertex
fn vs_main(@builtin(vertex_index) id_0 : u32) -> Vertex_0
{
    var v_0 : Vertex_0;
    var _S1 : vec2<f32> = vec2<f32>(f32((((id_0 << (u32(1)))) & (u32(2)))), f32((id_0 & (u32(2)))));
    v_0.uv_0 = _S1;
    v_0.position_0 = vec4<f32>(_S1 * vec2<f32>(2.0f, -2.0f) + vec2<f32>(-1.0f, 1.0f), 0.0f, 1.0f);
    return v_0;
}

fn plane_0( uv_1 : vec2<f32>) -> vec2<f32>
{
    return (uv_1 - vec2<f32>(0.5f)) * vec2<f32>(frame_0.resolution_0.x / frame_0.resolution_0.y, 1.0f);
}

fn surface_0( uv_2 : vec2<f32>,  ink_0 : vec3<f32>,  k_0 : f32,  t_0 : f32) -> vec3<f32>
{
    var p_0 : vec2<f32> = plane_0(uv_2);
    var _S2 : f32 = p_0.x;
    var a_0 : f32 = p_0.y + 0.17000000178813934f * _S2 + 0.070000000298023224f * sin(_S2 * 4.0f + t_0 * 0.25f);
    var r_0 : f32 = 0.0080000003799796104f + 0.23999999463558197f * k_0;
    var shine_0 : f32 = exp(- abs(a_0 - 0.12999999523162842f) / r_0) + 0.34999999403953552f * exp(- abs(a_0 + 0.25999999046325684f) / (r_0 * 1.7999999523162842f));
    return ink_0 * vec3<f32>((0.18999999761581421f + 0.27000001072883606f * smoothstep(-0.11999999731779099f, 0.15999999642372131f, a_0) - 0.23999999463558197f * smoothstep(0.090000003576278687f, 0.2800000011920929f, a_0) + 0.54000002145767212f * shine_0)) + vec3<f32>((shine_0 * 0.2199999988079071f));
}

struct pixelOutput_0
{
    @location(0) output_0 : vec4<f32>,
};

struct pixelInput_0
{
    @location(0) uv_3 : vec2<f32>,
};

@fragment
fn fs_main( _S3 : pixelInput_0, @builtin(position) position_1 : vec4<f32>) -> pixelOutput_0
{
    var _S4 : pixelOutput_0 = pixelOutput_0( vec4<f32>(saturate(surface_0(_S3.uv_3, mat_0.tint_0.xyz, mat_0.value_0, frame_0.time_0)), 1.0f) );
    return _S4;
}


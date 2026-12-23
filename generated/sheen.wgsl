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

fn surface_0( uv_1 : vec2<f32>,  ink_0 : vec3<f32>,  k_0 : f32,  t_0 : f32) -> vec3<f32>
{
    var _S2 : f32 = uv_1.y;
    var x_0 : f32 = uv_1.x + 0.2800000011920929f * _S2 - fract(t_0 * 0.23000000417232513f + 0.5f) * 2.0f + 0.34999999403953552f;
    var s_0 : f32 = exp(- x_0 * x_0 / (0.0020000000949949026f + 0.039999999105930328f * k_0));
    return ink_0 * vec3<f32>((0.12999999523162842f + 0.14000000059604645f * (1.0f - _S2) + 0.43999999761581421f * s_0)) + vec3<f32>((0.25999999046325684f * s_0));
}

struct pixelOutput_0
{
    @location(0) output_0 : vec4<f32>,
};

struct pixelInput_0
{
    @location(0) uv_2 : vec2<f32>,
};

@fragment
fn fs_main( _S3 : pixelInput_0, @builtin(position) position_1 : vec4<f32>) -> pixelOutput_0
{
    var _S4 : pixelOutput_0 = pixelOutput_0( vec4<f32>(saturate(surface_0(_S3.uv_2, mat_0.tint_0.xyz, mat_0.value_0, frame_0.time_0)), 1.0f) );
    return _S4;
}


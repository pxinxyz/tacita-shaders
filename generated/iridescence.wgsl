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
    var f_0 : f32 = length(p_0 + vec2<f32>(0.31000000238418579f, 0.15999999642372131f)) + 0.15999999642372131f * sin(4.0f * p_0.y + t_0 * 0.33000001311302185f) + 0.059999998658895493f * cos(8.0f * p_0.x - t_0 * 0.27000001072883606f);
    var film_0 : vec3<f32> = vec3<f32>(0.51999998092651367f) + vec3<f32>(0.47999998927116394f) * cos(vec3<f32>((f_0 * (5.0f + k_0 * 16.0f))) + vec3<f32>(0.0f, 2.0999999046325684f, 4.1999998092651367f) + vec3<f32>((t_0 * 0.34999999403953552f)));
    return mix(film_0, film_0 * ink_0, vec3<f32>(0.51999998092651367f)) * vec3<f32>((0.46000000834465027f + 0.34000000357627869f * cos(f_0 * 5.0f))) + vec3<f32>(0.071000002324581146f, 0.082000002264976501f, 0.15999999642372131f);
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
fn fs_main( _S2 : pixelInput_0, @builtin(position) position_1 : vec4<f32>) -> pixelOutput_0
{
    var _S3 : pixelOutput_0 = pixelOutput_0( vec4<f32>(saturate(surface_0(_S2.uv_3, mat_0.tint_0.xyz, mat_0.value_0, frame_0.time_0)), 1.0f) );
    return _S3;
}


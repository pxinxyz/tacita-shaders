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

fn hash2_0( p_0 : vec2<f32>) -> f32
{
    var q_0 : vec3<f32> = fract(p_0.xyx * vec3<f32>(0.1031000018119812f, 0.10300000011920929f, 0.097300000488758087f));
    var q_1 : vec3<f32> = q_0 + vec3<f32>(dot(q_0, q_0.yzx + vec3<f32>(33.330001831054688f)));
    return fract((q_1.x + q_1.y) * q_1.z);
}

fn surface_0( uv_1 : vec2<f32>,  ink_0 : vec3<f32>,  k_0 : f32,  t_0 : f32) -> vec3<f32>
{
    var p_1 : vec2<f32> = uv_1 * frame_0.resolution_0;
    var _S2 : f32 = p_1.y;
    return ink_0 * vec3<f32>((0.18000000715255737f + 0.4699999988079071f * pow(0.5f + 0.5f * cos(uv_1.x * 8.0f + uv_1.y * 0.64999997615814209f + t_0 * 0.34999999403953552f), 3.0f) + k_0 * ((hash2_0(vec2<f32>(floor(p_1.x / 85.0f), floor(_S2))) - 0.5f) * 0.25999999046325684f + (hash2_0(vec2<f32>(1.0f, floor(_S2 * 0.51999998092651367f))) - 0.5f) * 0.18999999761581421f)));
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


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
@binding(2) @group(0) var imageMap_0 : texture_2d<f32>;

@binding(3) @group(0) var imageTap_0 : sampler;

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

fn sampleMap_0( uv_1 : vec2<f32>) -> vec4<f32>
{
    return (textureSampleLevel((imageMap_0), (imageTap_0), (uv_1), (0.0f)));
}

fn surface_0( uv_2 : vec2<f32>,  ink_0 : vec3<f32>,  k_0 : f32,  t_0 : f32) -> vec3<f32>
{
    var q_0 : vec2<f32> = uv_2 * vec2<f32>(2.0f) - vec2<f32>(1.0f);
    var _S2 : f32 = q_0.x;
    var _S3 : f32 = q_0.y;
    var _S4 : f32 = max(abs(_S2), abs(_S3));
    var off_0 : vec2<f32> = q_0 * q_0 * q_0 * vec2<f32>((0.02500000037252903f + 0.12999999523162842f * k_0)) + vec2<f32>(sin(uv_2.y * 9.0f + t_0), cos(uv_2.x * 8.0f + t_0)) * vec2<f32>(0.02500000037252903f) * vec2<f32>(k_0);
    var _S5 : f32 = 0.10000000149011612f * k_0;
    return vec3<f32>(sampleMap_0(uv_2 - off_0 * vec2<f32>((1.0f + _S5))).x, sampleMap_0(uv_2 - off_0).y, sampleMap_0(uv_2 - off_0 * vec2<f32>((1.0f - _S5))).z) * vec3<f32>((1.059999942779541f - 0.34999999403953552f * pow(_S4, 6.0f))) + ink_0 * vec3<f32>((pow(_S4, 13.0f) * (0.47999998927116394f + 0.46000000834465027f * sin(5.0f * _S2 + 6.0f * _S3 + t_0)) + 0.035000000149011612f));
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
fn fs_main( _S6 : pixelInput_0, @builtin(position) position_1 : vec4<f32>) -> pixelOutput_0
{
    var _S7 : pixelOutput_0 = pixelOutput_0( vec4<f32>(saturate(surface_0(_S6.uv_3, mat_0.tint_0.xyz, mat_0.value_0, frame_0.time_0)), 1.0f) );
    return _S7;
}


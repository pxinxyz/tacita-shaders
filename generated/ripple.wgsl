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

fn plane_0( uv_1 : vec2<f32>) -> vec2<f32>
{
    return (uv_1 - vec2<f32>(0.5f)) * vec2<f32>(frame_0.resolution_0.x / frame_0.resolution_0.y, 1.0f);
}

fn sampleMap_0( uv_2 : vec2<f32>) -> vec4<f32>
{
    return (textureSampleLevel((imageMap_0), (imageTap_0), (uv_2), (0.0f)));
}

fn surface_0( uv_3 : vec2<f32>,  ink_0 : vec3<f32>,  k_0 : f32,  t_0 : f32) -> vec3<f32>
{
    var p_0 : vec2<f32> = plane_0(uv_3);
    var r_0 : f32 = length(p_0);
    var a_0 : f32 = r_0 * (18.0f + k_0 * 58.0f) - t_0 * 3.0f;
    var _S2 : f32 = exp(- r_0 * 2.0f);
    return sampleMap_0(uv_3 + p_0 / vec2<f32>(max(r_0, 9.9999997473787516e-05f)) * vec2<f32>(0.032000001519918442f) * vec2<f32>(cos(a_0)) * vec2<f32>(_S2)).xyz + ink_0 * vec3<f32>(pow(saturate(sin(a_0)), 5.0f)) * vec3<f32>(0.33000001311302185f) * vec3<f32>(_S2);
}

struct pixelOutput_0
{
    @location(0) output_0 : vec4<f32>,
};

struct pixelInput_0
{
    @location(0) uv_4 : vec2<f32>,
};

@fragment
fn fs_main( _S3 : pixelInput_0, @builtin(position) position_1 : vec4<f32>) -> pixelOutput_0
{
    var _S4 : pixelOutput_0 = pixelOutput_0( vec4<f32>(saturate(surface_0(_S3.uv_4, mat_0.tint_0.xyz, mat_0.value_0, frame_0.time_0)), 1.0f) );
    return _S4;
}


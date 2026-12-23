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
    var c_0 : vec3<f32> = sampleMap_0(uv_2).xyz;
    var _S2 : vec3<f32> = vec3<f32>(0.0f);
    var i_0 : i32 = i32(0);
    var blur_0 : vec3<f32> = _S2;
    loop
    {
        if((i_0 < i32(20)))
        {
        }
        else
        {
            break;
        }
        var _S3 : f32 = f32(i_0);
        var a_0 : f32 = _S3 * 2.3999600410461426f;
        var s_0 : vec3<f32> = sampleMap_0(uv_2 + vec2<f32>(cos(a_0) * 0.5625f, sin(a_0)) * vec2<f32>((0.0030000000260770321f + 0.0024999999441206455f * _S3))).xyz;
        var blur_1 : vec3<f32> = blur_0 + s_0 * vec3<f32>(smoothstep(k_0 - 0.079999998211860657f, k_0 + 0.079999998211860657f, max(s_0.x, max(s_0.y, s_0.z))));
        i_0 = i_0 + i32(1);
        blur_0 = blur_1;
    }
    return c_0 + ink_0 * blur_0 * vec3<f32>(0.086999997496604919f);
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
fn fs_main( _S4 : pixelInput_0, @builtin(position) position_1 : vec4<f32>) -> pixelOutput_0
{
    var _S5 : pixelOutput_0 = pixelOutput_0( vec4<f32>(saturate(surface_0(_S4.uv_3, mat_0.tint_0.xyz, mat_0.value_0, frame_0.time_0)), 1.0f) );
    return _S5;
}


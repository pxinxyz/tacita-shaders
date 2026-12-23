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

fn blurMap_0( uv_2 : vec2<f32>,  spread_0 : f32) -> vec3<f32>
{
    var _S2 : vec3<f32> = sampleMap_0(uv_2).xyz * vec3<f32>(2.0f);
    var j_0 : i32 = i32(0);
    var c_0 : vec3<f32> = _S2;
    loop
    {
        if((j_0 < i32(20)))
        {
        }
        else
        {
            break;
        }
        var _S3 : f32 = f32(j_0);
        var a_0 : f32 = _S3 * 2.3999600410461426f;
        var c_1 : vec3<f32> = c_0 + sampleMap_0(uv_2 + vec2<f32>(0.5625f * cos(a_0), sin(a_0)) * vec2<f32>(spread_0) * vec2<f32>(sqrt((_S3 + 0.5f) / 20.0f))).xyz;
        j_0 = j_0 + i32(1);
        c_0 = c_1;
    }
    return c_0 / vec3<f32>(22.0f);
}

fn hash2_0( p_0 : vec2<f32>) -> f32
{
    var q_0 : vec3<f32> = fract(p_0.xyx * vec3<f32>(0.1031000018119812f, 0.10300000011920929f, 0.097300000488758087f));
    var q_1 : vec3<f32> = q_0 + vec3<f32>(dot(q_0, q_0.yzx + vec3<f32>(33.330001831054688f)));
    return fract((q_1.x + q_1.y) * q_1.z);
}

fn surface_0( uv_3 : vec2<f32>,  ink_0 : vec3<f32>,  k_0 : f32,  t_0 : f32) -> vec3<f32>
{
    var f_0 : vec3<f32> = blurMap_0(uv_3, 0.017999999225139618f);
    var l_0 : f32 = dot(f_0, vec3<f32>(0.30000001192092896f, 0.60000002384185791f, 0.10000000149011612f));
    return mix(mix(vec3<f32>(l_0), f_0, vec3<f32>(1.4500000476837158f)), ink_0 * vec3<f32>((0.31999999284744263f + 0.31999999284744263f * l_0)), vec3<f32>((k_0 * 0.85000002384185791f))) + vec3<f32>(((hash2_0(floor(uv_3 * frame_0.resolution_0)) - 0.5f) * 0.039999999105930328f)) + vec3<f32>((0.085000000894069672f * (1.0f - uv_3.y)));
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
fn fs_main( _S4 : pixelInput_0, @builtin(position) position_1 : vec4<f32>) -> pixelOutput_0
{
    var _S5 : pixelOutput_0 = pixelOutput_0( vec4<f32>(saturate(surface_0(_S4.uv_4, mat_0.tint_0.xyz, mat_0.value_0, frame_0.time_0)), 1.0f) );
    return _S5;
}


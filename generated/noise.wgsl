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

fn hash2_0( p_0 : vec2<f32>) -> f32
{
    var q_0 : vec3<f32> = fract(p_0.xyx * vec3<f32>(0.1031000018119812f, 0.10300000011920929f, 0.097300000488758087f));
    var q_1 : vec3<f32> = q_0 + vec3<f32>(dot(q_0, q_0.yzx + vec3<f32>(33.330001831054688f)));
    return fract((q_1.x + q_1.y) * q_1.z);
}

fn surface_0( uv_2 : vec2<f32>,  ink_0 : vec3<f32>,  k_0 : f32,  t_0 : f32) -> vec3<f32>
{
    var p_1 : vec2<f32> = plane_0(uv_2) * vec2<f32>((2.0f + k_0 * 9.0f)) + vec2<f32>((t_0 * 0.10000000149011612f));
    var i_0 : i32 = i32(0);
    var amp_0 : f32 = 0.5f;
    var n_0 : f32 = 0.0f;
    loop
    {
        if((i_0 < i32(5)))
        {
        }
        else
        {
            break;
        }
        var a_0 : vec2<f32> = floor(p_1);
        var f_0 : vec2<f32> = fract(p_1);
        var f_1 : vec2<f32> = f_0 * f_0 * (vec2<f32>(3.0f) - vec2<f32>(2.0f) * f_0);
        var _S2 : f32 = f_1.x;
        var n_1 : f32 = n_0 + amp_0 * mix(mix(hash2_0(a_0), hash2_0(a_0 + vec2<f32>(1.0f, 0.0f)), _S2), mix(hash2_0(a_0 + vec2<f32>(0.0f, 1.0f)), hash2_0(a_0 + vec2<f32>(1.0f)), _S2), f_1.y);
        var amp_1 : f32 = amp_0 * 0.55000001192092896f;
        var _S3 : vec2<f32> = p_1 * vec2<f32>(2.0399999618530273f) + vec2<f32>(41.0f);
        var _S4 : i32 = i_0 + i32(1);
        p_1 = _S3;
        i_0 = _S4;
        amp_0 = amp_1;
        n_0 = n_1;
    }
    return ink_0 * vec3<f32>(n_0) * vec3<f32>(n_0) + vec3<f32>(0.029999999329447746f, 0.037000000476837158f, 0.083999998867511749f);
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
fn fs_main( _S5 : pixelInput_0, @builtin(position) position_1 : vec4<f32>) -> pixelOutput_0
{
    var _S6 : pixelOutput_0 = pixelOutput_0( vec4<f32>(saturate(surface_0(_S5.uv_3, mat_0.tint_0.xyz, mat_0.value_0, frame_0.time_0)), 1.0f) );
    return _S6;
}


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
    var _S2 : vec2<f32> = plane_0(uv_2);
    const _S3 : vec3<f32> = vec3<f32>(0.019999999552965164f, 0.023000000044703484f, 0.05000000074505806f);
    var i_0 : i32 = i32(0);
    var c_0 : vec3<f32> = _S3;
    loop
    {
        if((i_0 < i32(4)))
        {
        }
        else
        {
            break;
        }
        var f_0 : f32 = f32(i_0);
        var q_2 : vec2<f32> = _S2 * vec2<f32>((9.0f + f_0 * 6.0f)) + vec2<f32>(t_0 * (0.11999999731779099f + f_0 * 0.10999999940395355f), t_0 * (0.37000000476837158f + f_0 * 0.15999999642372131f));
        var cell_0 : vec2<f32> = floor(q_2);
        var seed_0 : f32 = hash2_0(cell_0);
        var _S4 : f32 = - length(fract(q_2) - (vec2<f32>(0.20000000298023224f) + vec2<f32>(0.60000002384185791f) * vec2<f32>(seed_0, hash2_0(cell_0 + vec2<f32>(21.0f)))));
        var c_1 : vec3<f32> = c_0 + ink_0 * vec3<f32>((exp(_S4 * 15.0f) + 0.64999997615814209f * exp(_S4 * 55.0f))) * vec3<f32>(step(1.0f - k_0, hash2_0(cell_0 - vec2<f32>(73.0f)))) * vec3<f32>((0.69999998807907104f + 0.30000001192092896f * cos(seed_0 * 24.0f + t_0)));
        i_0 = i_0 + i32(1);
        c_0 = c_1;
    }
    return c_0;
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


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
    var _S2 : vec2<f32> = plane_0(uv_2);
    const _S3 : vec3<f32> = vec3<f32>(0.017999999225139618f, 0.043999999761581421f, 0.093999996781349182f);
    var i_0 : i32 = i32(0);
    var c_0 : vec3<f32> = _S3;
    loop
    {
        if((i_0 < i32(16)))
        {
        }
        else
        {
            break;
        }
        var f_0 : f32 = f32(i_0) / 15.0f;
        var _S4 : f32 = _S2.x;
        var _S5 : f32 = - abs(_S2.y - 0.55000001192092896f * (f_0 - 0.5f) + k_0 * 0.17000000178813934f * sin(7.0f * _S4 + t_0 + f_0 * 4.0f) + 0.041999999433755875f * cos(13.0f * _S4 - t_0));
        var c_1 : vec3<f32> = c_0 + mix(ink_0, vec3<f32>(0.73000001907348633f, 0.43999999761581421f, 1.0f), vec3<f32>(f_0)) * vec3<f32>((0.56000000238418579f * exp(_S5 * 390.0f) + 0.059999998658895493f * exp(_S5 * 48.0f)));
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
fn fs_main( _S6 : pixelInput_0, @builtin(position) position_1 : vec4<f32>) -> pixelOutput_0
{
    var _S7 : pixelOutput_0 = pixelOutput_0( vec4<f32>(saturate(surface_0(_S6.uv_3, mat_0.tint_0.xyz, mat_0.value_0, frame_0.time_0)), 1.0f) );
    return _S7;
}


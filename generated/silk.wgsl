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
    var c_0 : vec3<f32> = vec3<f32>(0.034000001847743988f, 0.027000000700354576f, 0.061000000685453415f);
    var i_0 : i32 = i32(0);
    loop
    {
        if((i_0 < i32(8)))
        {
        }
        else
        {
            break;
        }
        var f_0 : f32 = f32(i_0) / 7.0f;
        var x_0 : f32 = _S2.x * (2.4000000953674316f + 3.0f * k_0) + t_0 * 0.28999999165534973f + f_0 * 1.7999999523162842f;
        var _S3 : f32 = - abs(_S2.y + 0.14000000059604645f * sin(x_0) + 0.059999998658895493f * sin(x_0 * 1.7699999809265137f - t_0 * 0.40000000596046448f) + f_0 * 0.56000000238418579f - 0.2800000011920929f);
        var width_0 : f32 = exp(_S3 * (14.0f + 12.0f * f_0));
        var _S4 : vec3<f32> = c_0 * vec3<f32>((1.0f - 0.54000002145767212f * width_0)) + mix(vec3<f32>(0.30000001192092896f, 0.31999999284744263f, 0.87999999523162842f), ink_0, vec3<f32>(f_0)) * vec3<f32>((0.47999998927116394f * width_0 + 0.69999998807907104f * exp(_S3 * 155.0f)));
        var _S5 : i32 = i_0 + i32(1);
        c_0 = _S4;
        i_0 = _S5;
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


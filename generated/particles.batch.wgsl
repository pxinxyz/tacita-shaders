@binding(0) @group(1) var<storage, read> records_0 : array<vec4<f32>>;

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
    @interpolate(flat) @location(1) start_0 : u32,
};

@vertex
fn vs_main(@builtin(vertex_index) id_0 : u32, @builtin(instance_index) index_0 : u32) -> Vertex_0
{
    var v_0 : Vertex_0;
    var _S1 : u32 = index_0 * u32(5);
    v_0.start_0 = _S1;
    var box_0 : vec4<f32> = records_0[_S1];
    var _S2 : vec2<f32> = vec2<f32>(f32((id_0 & (u32(1)))), f32((id_0 >> (u32(1)))));
    v_0.uv_0 = _S2;
    v_0.position_0 = vec4<f32>((box_0.xy + box_0.zw * _S2) * vec2<f32>(2.0f, -2.0f) + vec2<f32>(-1.0f, 1.0f), 0.0f, 1.0f);
    return v_0;
}

struct Material_0
{
     tint_0 : vec4<f32>,
     value_0 : f32,
};

var<private> mat_0 : Material_0;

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
    var _S3 : vec2<f32> = plane_0(uv_2);
    const _S4 : vec3<f32> = vec3<f32>(0.019999999552965164f, 0.023000000044703484f, 0.05000000074505806f);
    var i_0 : i32 = i32(0);
    var c_0 : vec3<f32> = _S4;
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
        var q_2 : vec2<f32> = _S3 * vec2<f32>((9.0f + f_0 * 6.0f)) + vec2<f32>(t_0 * (0.11999999731779099f + f_0 * 0.10999999940395355f), t_0 * (0.37000000476837158f + f_0 * 0.15999999642372131f));
        var cell_0 : vec2<f32> = floor(q_2);
        var seed_0 : f32 = hash2_0(cell_0);
        var _S5 : f32 = - length(fract(q_2) - (vec2<f32>(0.20000000298023224f) + vec2<f32>(0.60000002384185791f) * vec2<f32>(seed_0, hash2_0(cell_0 + vec2<f32>(21.0f)))));
        var c_1 : vec3<f32> = c_0 + ink_0 * vec3<f32>((exp(_S5 * 15.0f) + 0.64999997615814209f * exp(_S5 * 55.0f))) * vec3<f32>(step(1.0f - k_0, hash2_0(cell_0 - vec2<f32>(73.0f)))) * vec3<f32>((0.69999998807907104f + 0.30000001192092896f * cos(seed_0 * 24.0f + t_0)));
        i_0 = i_0 + i32(1);
        c_0 = c_1;
    }
    return c_0;
}

fn shade_0( v_1 : Vertex_0) -> vec4<f32>
{
    return vec4<f32>(saturate(surface_0(v_1.uv_0, mat_0.tint_0.xyz, mat_0.value_0, frame_0.time_0)), 1.0f);
}

struct pixelOutput_0
{
    @location(0) output_0 : vec4<f32>,
};

struct pixelInput_0
{
    @location(0) uv_3 : vec2<f32>,
    @interpolate(flat) @location(1) start_1 : u32,
};

@fragment
fn fs_main( _S6 : pixelInput_0, @builtin(position) position_1 : vec4<f32>) -> pixelOutput_0
{
    var _S7 : Vertex_0;
    _S7.position_0 = position_1;
    _S7.uv_0 = _S6.uv_3;
    _S7.start_0 = _S6.start_1;
    mat_0.tint_0 = records_0[_S7.start_0 + u32(3)];
    mat_0.value_0 = records_0[_S7.start_0 + u32(4)].x;
    var tone_0 : vec4<f32> = records_0[_S7.start_0 + u32(1)];
    var data_0 : vec4<f32> = records_0[_S7.start_0 + u32(2)];
    var wh_0 : vec2<f32> = records_0[_S7.start_0].zw * vec2<f32>(1024.0f, 768.0f);
    var uv_4 : vec2<f32> = _S7.uv_0;
    var pixel_0 : vec2<f32> = _S7.uv_0 * wh_0;
    var _S8 : f32 = data_0.x;
    var _S9 : bool = _S8 == 2.0f;
    var radius_0 : f32;
    if(_S9)
    {
        radius_0 = wh_0.y * 0.5f;
    }
    else
    {
        radius_0 = 7.0f;
    }
    var _S10 : vec2<f32> = wh_0 * vec2<f32>(0.5f);
    var d_0 : vec2<f32> = abs(pixel_0 - _S10) - _S10 + vec2<f32>(radius_0);
    var dist_0 : f32 = length(max(d_0, vec2<f32>(0.0f))) + min(max(d_0.x, d_0.y), 0.0f) - radius_0;
    var _S11 : f32 = uv_4.y - 0.5f;
    var _S12 : f32 = wh_0.x;
    _S7.uv_0[i32(1)] = 0.5f + _S11 * min(1.0f, wh_0.y * 1.8999999761581421f / _S12);
    var _S13 : bool = _S8 == 4.0f;
    if(_S13)
    {
        _S7.uv_0[i32(1)] = 0.5f + _S11 * 0.62000000476837158f;
    }
    var field_0 : vec3<f32> = saturate(shade_0(_S7).xyz);
    var ink_1 : vec3<f32> = tone_0.xyz;
    var bright_0 : f32 = tone_0.w;
    const base_0 : vec3<f32> = vec3<f32>(0.079000003635883331f, 0.096000000834465027f, 0.1289999932050705f);
    var col_0 : vec3<f32> = base_0 + vec3<f32>(bright_0) * (field_0 * vec3<f32>(0.49000000953674316f) + ink_1 * vec3<f32>(0.14000000059604645f));
    var rim_0 : f32 = 0.15999999642372131f + bright_0 * 0.43999999761581421f;
    var rim_1 : f32;
    var col_1 : vec3<f32>;
    if(_S9)
    {
        var _S14 : f32 = data_0.y;
        var rim_2 : f32 = rim_0 + _S14 * 0.18000000715255737f;
        col_1 = col_0 + ink_1 * vec3<f32>((0.46000000834465027f * _S14));
        rim_1 = rim_2;
    }
    else
    {
        col_1 = col_0;
        rim_1 = rim_0;
    }
    if(_S8 == 3.0f)
    {
        var _S15 : f32 = pixel_0.x - _S12 * data_0.y;
        col_1 = mix(mix(base_0 + field_0 * vec3<f32>(0.079999998211860657f), col_1 + ink_1 * vec3<f32>(0.2199999988079071f), vec3<f32>((1.0f - smoothstep(-0.60000002384185791f, 0.60000002384185791f, _S15)))), ink_1, vec3<f32>((0.8399999737739563f * (1.0f - smoothstep(0.34999999403953552f, 1.3999999761581421f, abs(_S15))))));
    }
    else
    {
    }
    if(_S13)
    {
        var rim_3 : f32 = rim_1 * 0.60000002384185791f;
        col_1 = mix(base_0 * vec3<f32>(0.68000000715255737f) + (col_1 - base_0) * vec3<f32>(0.63999998569488525f), ink_1, vec3<f32>((0.85000002384185791f * data_0.z * (1.0f - smoothstep(2.0f, 4.0f, pixel_0.x)))));
        rim_1 = rim_3;
    }
    else
    {
    }
    var _S16 : pixelOutput_0 = pixelOutput_0( vec4<f32>(mix(col_1, ink_1 * vec3<f32>(rim_1), vec3<f32>(smoothstep(-1.4500000476837158f, -0.44999998807907104f, dist_0))), 1.0f - smoothstep(-1.0f, 0.0f, dist_0)) );
    return _S16;
}


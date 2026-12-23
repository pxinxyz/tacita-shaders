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

fn surface_0( uv_2 : vec2<f32>,  ink_0 : vec3<f32>,  k_0 : f32,  t_0 : f32) -> vec3<f32>
{
    var p_0 : vec2<f32> = plane_0(uv_2);
    var f_0 : f32 = length(p_0 + vec2<f32>(0.31000000238418579f, 0.15999999642372131f)) + 0.15999999642372131f * sin(4.0f * p_0.y + t_0 * 0.33000001311302185f) + 0.059999998658895493f * cos(8.0f * p_0.x - t_0 * 0.27000001072883606f);
    var film_0 : vec3<f32> = vec3<f32>(0.51999998092651367f) + vec3<f32>(0.47999998927116394f) * cos(vec3<f32>((f_0 * (5.0f + k_0 * 16.0f))) + vec3<f32>(0.0f, 2.0999999046325684f, 4.1999998092651367f) + vec3<f32>((t_0 * 0.34999999403953552f)));
    return mix(film_0, film_0 * ink_0, vec3<f32>(0.51999998092651367f)) * vec3<f32>((0.46000000834465027f + 0.34000000357627869f * cos(f_0 * 5.0f))) + vec3<f32>(0.071000002324581146f, 0.082000002264976501f, 0.15999999642372131f);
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
fn fs_main( _S3 : pixelInput_0, @builtin(position) position_1 : vec4<f32>) -> pixelOutput_0
{
    var _S4 : Vertex_0;
    _S4.position_0 = position_1;
    _S4.uv_0 = _S3.uv_3;
    _S4.start_0 = _S3.start_1;
    mat_0.tint_0 = records_0[_S4.start_0 + u32(3)];
    mat_0.value_0 = records_0[_S4.start_0 + u32(4)].x;
    var tone_0 : vec4<f32> = records_0[_S4.start_0 + u32(1)];
    var data_0 : vec4<f32> = records_0[_S4.start_0 + u32(2)];
    var wh_0 : vec2<f32> = records_0[_S4.start_0].zw * vec2<f32>(1024.0f, 768.0f);
    var uv_4 : vec2<f32> = _S4.uv_0;
    var pixel_0 : vec2<f32> = _S4.uv_0 * wh_0;
    var _S5 : f32 = data_0.x;
    var _S6 : bool = _S5 == 2.0f;
    var radius_0 : f32;
    if(_S6)
    {
        radius_0 = wh_0.y * 0.5f;
    }
    else
    {
        radius_0 = 7.0f;
    }
    var _S7 : vec2<f32> = wh_0 * vec2<f32>(0.5f);
    var d_0 : vec2<f32> = abs(pixel_0 - _S7) - _S7 + vec2<f32>(radius_0);
    var dist_0 : f32 = length(max(d_0, vec2<f32>(0.0f))) + min(max(d_0.x, d_0.y), 0.0f) - radius_0;
    var _S8 : f32 = uv_4.y - 0.5f;
    var _S9 : f32 = wh_0.x;
    _S4.uv_0[i32(1)] = 0.5f + _S8 * min(1.0f, wh_0.y * 1.8999999761581421f / _S9);
    var _S10 : bool = _S5 == 4.0f;
    if(_S10)
    {
        _S4.uv_0[i32(1)] = 0.5f + _S8 * 0.62000000476837158f;
    }
    var field_0 : vec3<f32> = saturate(shade_0(_S4).xyz);
    var ink_1 : vec3<f32> = tone_0.xyz;
    var bright_0 : f32 = tone_0.w;
    const base_0 : vec3<f32> = vec3<f32>(0.079000003635883331f, 0.096000000834465027f, 0.1289999932050705f);
    var col_0 : vec3<f32> = base_0 + vec3<f32>(bright_0) * (field_0 * vec3<f32>(0.49000000953674316f) + ink_1 * vec3<f32>(0.14000000059604645f));
    var rim_0 : f32 = 0.15999999642372131f + bright_0 * 0.43999999761581421f;
    var rim_1 : f32;
    var col_1 : vec3<f32>;
    if(_S6)
    {
        var _S11 : f32 = data_0.y;
        var rim_2 : f32 = rim_0 + _S11 * 0.18000000715255737f;
        col_1 = col_0 + ink_1 * vec3<f32>((0.46000000834465027f * _S11));
        rim_1 = rim_2;
    }
    else
    {
        col_1 = col_0;
        rim_1 = rim_0;
    }
    if(_S5 == 3.0f)
    {
        var _S12 : f32 = pixel_0.x - _S9 * data_0.y;
        col_1 = mix(mix(base_0 + field_0 * vec3<f32>(0.079999998211860657f), col_1 + ink_1 * vec3<f32>(0.2199999988079071f), vec3<f32>((1.0f - smoothstep(-0.60000002384185791f, 0.60000002384185791f, _S12)))), ink_1, vec3<f32>((0.8399999737739563f * (1.0f - smoothstep(0.34999999403953552f, 1.3999999761581421f, abs(_S12))))));
    }
    else
    {
    }
    if(_S10)
    {
        var rim_3 : f32 = rim_1 * 0.60000002384185791f;
        col_1 = mix(base_0 * vec3<f32>(0.68000000715255737f) + (col_1 - base_0) * vec3<f32>(0.63999998569488525f), ink_1, vec3<f32>((0.85000002384185791f * data_0.z * (1.0f - smoothstep(2.0f, 4.0f, pixel_0.x)))));
        rim_1 = rim_3;
    }
    else
    {
    }
    var _S13 : pixelOutput_0 = pixelOutput_0( vec4<f32>(mix(col_1, ink_1 * vec3<f32>(rim_1), vec3<f32>(smoothstep(-1.4500000476837158f, -0.44999998807907104f, dist_0))), 1.0f - smoothstep(-1.0f, 0.0f, dist_0)) );
    return _S13;
}


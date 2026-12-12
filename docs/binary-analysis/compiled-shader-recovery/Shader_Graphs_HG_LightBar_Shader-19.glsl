#ifdef VERTEX
#version 300 es

#define HLSLCC_ENABLE_UNIFORM_BUFFERS 1
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
#define UNITY_UNIFORM
#else
#define UNITY_UNIFORM uniform
#endif
#define UNITY_SUPPORTS_UNIFORM_LOCATION 1
#if UNITY_SUPPORTS_UNIFORM_LOCATION
#define UNITY_LOCATION(x) layout(location = x)
#define UNITY_BINDING(x) layout(binding = x, std140)
#else
#define UNITY_LOCATION(x)
#define UNITY_BINDING(x) layout(std140)
#endif
uniform 	vec4 hlslcc_mtx4x4unity_MatrixVP[4];
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
UNITY_BINDING(0) uniform UnityPerDraw {
#endif
	UNITY_UNIFORM vec4                hlslcc_mtx4x4unity_ObjectToWorld[4];
	UNITY_UNIFORM vec4                hlslcc_mtx4x4unity_WorldToObject[4];
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_LODFade;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_WorldTransformParams;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_RenderingLayer;
	UNITY_UNIFORM mediump vec4                unity_LightData;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_LightIndices[2];
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_ProbesOcclusion;
	UNITY_UNIFORM mediump vec4                unity_SpecCube0_HDR;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_SpecCube1_HDR;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube0_BoxMax;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube0_BoxMin;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube0_ProbePosition;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube0_Rotation;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube1_BoxMax;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube1_BoxMin;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube1_ProbePosition;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube1_Rotation;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_LightmapST;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_DynamicLightmapST;
	UNITY_UNIFORM mediump vec4                unity_SHAr;
	UNITY_UNIFORM mediump vec4                unity_SHAg;
	UNITY_UNIFORM mediump vec4                unity_SHAb;
	UNITY_UNIFORM mediump vec4                unity_SHBr;
	UNITY_UNIFORM mediump vec4                unity_SHBg;
	UNITY_UNIFORM mediump vec4                unity_SHBb;
	UNITY_UNIFORM mediump vec4                unity_SHC;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_RendererBounds_Min;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_RendererBounds_Max;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXhlslcc_mtx4x4unity_MatrixPreviousM[4];
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXhlslcc_mtx4x4unity_MatrixPreviousMI[4];
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MotionVectorsParams;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpriteColor;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpriteProps;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
in highp vec3 in_POSITION0;
in highp vec3 in_NORMAL0;
in highp vec4 in_TANGENT0;
in highp vec4 in_TEXCOORD0;
out highp vec3 vs_INTERP2;
highp vec4 vs_INTERP5;
out highp vec4 vs_INTERP6;
highp vec4 vs_INTERP7;
out highp vec3 vs_INTERP8;
out highp vec3 vs_INTERP9;
vec4 u_xlat0;
vec4 u_xlat1;
mediump vec4 u_xlat16_1;
mediump vec3 u_xlat16_2;
mediump vec3 u_xlat16_3;
float u_xlat12;
void main()
{
    u_xlat0.xyz = in_POSITION0.yyy * hlslcc_mtx4x4unity_ObjectToWorld[1].xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[0].xyz * in_POSITION0.xxx + u_xlat0.xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[2].xyz * in_POSITION0.zzz + u_xlat0.xyz;
    u_xlat0.xyz = u_xlat0.xyz + hlslcc_mtx4x4unity_ObjectToWorld[3].xyz;
    u_xlat1 = u_xlat0.yyyy * hlslcc_mtx4x4unity_MatrixVP[1];
    u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[0] * u_xlat0.xxxx + u_xlat1;
    u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[2] * u_xlat0.zzzz + u_xlat1;
    vs_INTERP8.xyz = u_xlat0.xyz;
    gl_Position = u_xlat1 + hlslcc_mtx4x4unity_MatrixVP[3];
    u_xlat0.x = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[0].xyz);
    u_xlat0.y = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[1].xyz);
    u_xlat0.z = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[2].xyz);
    u_xlat12 = dot(u_xlat0.xyz, u_xlat0.xyz);
    u_xlat12 = max(u_xlat12, 1.17549435e-38);
    u_xlat12 = inversesqrt(u_xlat12);
    u_xlat0.xyz = vec3(u_xlat12) * u_xlat0.xyz;
    u_xlat16_2.x = u_xlat0.y * u_xlat0.y;
    u_xlat16_2.x = u_xlat0.x * u_xlat0.x + (-u_xlat16_2.x);
    u_xlat16_1 = u_xlat0.yzzx * u_xlat0.xyzz;
    u_xlat16_3.x = dot(unity_SHBr, u_xlat16_1);
    u_xlat16_3.y = dot(unity_SHBg, u_xlat16_1);
    u_xlat16_3.z = dot(unity_SHBb, u_xlat16_1);
    u_xlat16_2.xyz = unity_SHC.xyz * u_xlat16_2.xxx + u_xlat16_3.xyz;
    vs_INTERP9.xyz = u_xlat0.xyz;
    u_xlat0.w = 1.0;
    u_xlat16_3.x = dot(unity_SHAr, u_xlat0);
    u_xlat16_3.y = dot(unity_SHAg, u_xlat0);
    u_xlat16_3.z = dot(unity_SHAb, u_xlat0);
    u_xlat16_2.xyz = u_xlat16_2.xyz + u_xlat16_3.xyz;
    vs_INTERP2.xyz = u_xlat16_2.xyz;
    u_xlat0.xyz = in_TANGENT0.yyy * hlslcc_mtx4x4unity_ObjectToWorld[1].xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[0].xyz * in_TANGENT0.xxx + u_xlat0.xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[2].xyz * in_TANGENT0.zzz + u_xlat0.xyz;
    u_xlat12 = dot(u_xlat0.xyz, u_xlat0.xyz);
    u_xlat12 = max(u_xlat12, 1.17549435e-38);
    u_xlat12 = inversesqrt(u_xlat12);
    vs_INTERP5.xyz = vec3(u_xlat12) * u_xlat0.xyz;
    vs_INTERP5.w = in_TANGENT0.w;
    vs_INTERP6 = in_TEXCOORD0;
    vs_INTERP7 = vec4(0.0, 0.0, 0.0, 0.0);
    return;
}

#endif
#ifdef FRAGMENT
#version 300 es
#ifdef GL_EXT_shader_texture_lod
#extension GL_EXT_shader_texture_lod : enable
#endif

precision highp float;
precision highp int;
#define HLSLCC_ENABLE_UNIFORM_BUFFERS 1
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
#define UNITY_UNIFORM
#else
#define UNITY_UNIFORM uniform
#endif
#define UNITY_SUPPORTS_UNIFORM_LOCATION 1
#if UNITY_SUPPORTS_UNIFORM_LOCATION
#define UNITY_LOCATION(x) layout(location = x)
#define UNITY_BINDING(x) layout(binding = x, std140)
#else
#define UNITY_LOCATION(x)
#define UNITY_BINDING(x) layout(std140)
#endif
uniform 	vec4 _MainLightPosition;
uniform 	mediump vec4 _MainLightColor;
uniform 	vec3 _WorldSpaceCameraPos;
uniform 	vec4 unity_OrthoParams;
uniform 	vec4 hlslcc_mtx4x4unity_MatrixV[4];
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
UNITY_BINDING(0) uniform UnityPerDraw {
#endif
	UNITY_UNIFORM vec4                hlslcc_mtx4x4unity_ObjectToWorld[4];
	UNITY_UNIFORM vec4                hlslcc_mtx4x4unity_WorldToObject[4];
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_LODFade;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_WorldTransformParams;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_RenderingLayer;
	UNITY_UNIFORM mediump vec4                unity_LightData;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_LightIndices[2];
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_ProbesOcclusion;
	UNITY_UNIFORM mediump vec4                unity_SpecCube0_HDR;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_SpecCube1_HDR;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube0_BoxMax;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube0_BoxMin;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube0_ProbePosition;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube0_Rotation;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube1_BoxMax;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube1_BoxMin;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube1_ProbePosition;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpecCube1_Rotation;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_LightmapST;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_DynamicLightmapST;
	UNITY_UNIFORM mediump vec4                unity_SHAr;
	UNITY_UNIFORM mediump vec4                unity_SHAg;
	UNITY_UNIFORM mediump vec4                unity_SHAb;
	UNITY_UNIFORM mediump vec4                unity_SHBr;
	UNITY_UNIFORM mediump vec4                unity_SHBg;
	UNITY_UNIFORM mediump vec4                unity_SHBb;
	UNITY_UNIFORM mediump vec4                unity_SHC;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_RendererBounds_Min;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_RendererBounds_Max;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXhlslcc_mtx4x4unity_MatrixPreviousM[4];
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXhlslcc_mtx4x4unity_MatrixPreviousMI[4];
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MotionVectorsParams;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpriteColor;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_SpriteProps;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
UNITY_BINDING(1) uniform UnityPerMaterial {
#endif
	UNITY_UNIFORM float                _Light_2;
	UNITY_UNIFORM float                _Light_3;
	UNITY_UNIFORM float                _Light_4;
	UNITY_UNIFORM float                _Light_5;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedX_LIght_Green_hai;
	UNITY_UNIFORM float                _Light_1;
	UNITY_UNIFORM vec4                _Dark_Green;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_ST;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_TexelSize;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_MipInfo;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_StreamInfo;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
UNITY_LOCATION(0) uniform mediump samplerCube unity_SpecCube0;
in highp  vec3 vs_INTERP2;
in highp  vec4 vs_INTERP6;
in highp  vec3 vs_INTERP8;
in highp  vec3 vs_INTERP9;
layout(location = 0) out mediump vec4 SV_Target0;
vec3 u_xlat0;
vec4 u_xlat1;
bvec2 u_xlatb1;
vec4 u_xlat2;
mediump vec4 u_xlat16_2;
bvec4 u_xlatb2;
vec4 u_xlat3;
vec4 u_xlat4;
mediump vec3 u_xlat16_5;
mediump vec3 u_xlat16_6;
mediump vec3 u_xlat16_7;
vec3 u_xlat8;
vec3 u_xlat9;
vec2 u_xlat16;
vec2 u_xlat17;
float u_xlat24;
bool u_xlatb24;
float u_xlat25;
mediump float u_xlat16_29;
void main()
{
    u_xlat0.x = _Light_1;
    u_xlat0.y = float(0.0);
    u_xlat16.y = float(0.109999999);
    u_xlat0.xy = vs_INTERP6.xy * vec2(1.0, 0.550000012) + u_xlat0.xy;
    u_xlat0.xy = u_xlat0.xy * vec2(2.0, 2.0) + vec2(-1.0, -1.0);
    u_xlat0.xy = abs(u_xlat0.xy) + vec2(-0.99000001, -0.100000001);
    u_xlat1.xy = dFdx(u_xlat0.xy);
    u_xlat17.xy = dFdy(u_xlat0.xy);
    u_xlat1.xy = abs(u_xlat17.xy) + abs(u_xlat1.xy);
    u_xlat0.xy = u_xlat0.xy / u_xlat1.xy;
    u_xlat0.xy = (-u_xlat0.xy) + vec2(1.0, 1.0);
    u_xlat0.xy = clamp(u_xlat0.xy, 0.0, 1.0);
    u_xlat0.x = min(u_xlat0.y, u_xlat0.x);
    u_xlatb1.xy = lessThan(vec4(_Light_1), vec4(0.800000012, 0.5, 0.0, 0.0)).xy;
    u_xlat9.xyz = (u_xlatb1.y) ? vec3(0.0, 1.0, 0.00638783909) : vec3(1.0, 0.912746131, 0.0);
    u_xlat1.xyz = (u_xlatb1.x) ? u_xlat9.xyz : vec3(1.0, 0.0605960302, 0.0);
    u_xlat1.xyz = u_xlat1.xyz + (-_Dark_Green.xyz);
    u_xlat1.xyz = u_xlat0.xxx * u_xlat1.xyz + _Dark_Green.xyz;
    u_xlat16.x = _Light_2;
    u_xlat0.xy = vs_INTERP6.xy * vec2(1.0, 0.550000012) + u_xlat16.xy;
    u_xlat0.xy = u_xlat0.xy * vec2(2.0, 2.0) + vec2(-1.0, -1.0);
    u_xlat0.xy = abs(u_xlat0.xy) + vec2(-0.99000001, -0.100000001);
    u_xlat16.xy = dFdx(u_xlat0.xy);
    u_xlat2.xy = dFdy(u_xlat0.xy);
    u_xlat16.xy = abs(u_xlat16.xy) + abs(u_xlat2.xy);
    u_xlat0.xy = u_xlat0.xy / u_xlat16.xy;
    u_xlat0.xy = (-u_xlat0.xy) + vec2(1.0, 1.0);
    u_xlat0.xy = clamp(u_xlat0.xy, 0.0, 1.0);
    u_xlat0.x = min(u_xlat0.y, u_xlat0.x);
    u_xlatb2 = lessThan(vec4(_Light_2, _Light_2, _Light_3, _Light_3), vec4(0.800000012, 0.5, 0.800000012, 0.5));
    u_xlat8.xyz = (u_xlatb2.y) ? vec3(0.0, 1.0, 0.00638783909) : vec3(1.0, 0.912746131, 0.0);
    u_xlat8.xyz = (u_xlatb2.x) ? u_xlat8.xyz : vec3(1.0, 0.0605960302, 0.0);
    u_xlat0.xyz = u_xlat0.xxx * u_xlat8.xyz + u_xlat1.xyz;
    u_xlat1.xz = vec2(_Light_3, _Light_4);
    u_xlat1.y = float(0.219999999);
    u_xlat1.w = float(0.330000013);
    u_xlat1 = vs_INTERP6.xyxy * vec4(1.0, 0.550000012, 1.0, 0.550000012) + u_xlat1;
    u_xlat1 = u_xlat1 * vec4(2.0, 2.0, 2.0, 2.0) + vec4(-1.0, -1.0, -1.0, -1.0);
    u_xlat1 = abs(u_xlat1) + vec4(-0.99000001, -0.100000001, -0.99000001, -0.0900000036);
    u_xlat3 = dFdx(u_xlat1);
    u_xlat4 = dFdy(u_xlat1);
    u_xlat3 = abs(u_xlat3) + abs(u_xlat4);
    u_xlat1 = u_xlat1 / u_xlat3;
    u_xlat1 = (-u_xlat1) + vec4(1.0, 1.0, 1.0, 1.0);
    u_xlat1 = clamp(u_xlat1, 0.0, 1.0);
    u_xlat1.xy = min(u_xlat1.yw, u_xlat1.xz);
    u_xlat2.xyw = (u_xlatb2.w) ? vec3(0.0, 1.0, 0.00638783909) : vec3(1.0, 0.912746131, 0.0);
    u_xlat2.xyz = (u_xlatb2.z) ? u_xlat2.xyw : vec3(1.0, 0.0605960302, 0.0);
    u_xlat0.xyz = u_xlat1.xxx * u_xlat2.xyz + u_xlat0.xyz;
    u_xlatb2 = lessThan(vec4(_Light_4, _Light_4, _Light_5, _Light_5), vec4(0.800000012, 0.5, 0.800000012, 0.5));
    u_xlat1.xzw = (u_xlatb2.y) ? vec3(0.0, 1.0, 0.00638783909) : vec3(1.0, 0.912746131, 0.0);
    u_xlat1.xzw = (u_xlatb2.x) ? u_xlat1.xzw : vec3(1.0, 0.0605960302, 0.0);
    u_xlat0.xyz = u_xlat1.yyy * u_xlat1.xzw + u_xlat0.xyz;
    u_xlat1.x = _Light_5;
    u_xlat1.y = 0.449999988;
    u_xlat1.xy = vs_INTERP6.xy * vec2(1.0, 0.550000012) + u_xlat1.xy;
    u_xlat1.xy = u_xlat1.xy * vec2(2.0, 2.0) + vec2(-1.0, -1.0);
    u_xlat1.xy = abs(u_xlat1.xy) + vec2(-0.99000001, -0.100000001);
    u_xlat17.xy = dFdx(u_xlat1.xy);
    u_xlat2.xy = dFdy(u_xlat1.xy);
    u_xlat17.xy = abs(u_xlat17.xy) + abs(u_xlat2.xy);
    u_xlat1.xy = u_xlat1.xy / u_xlat17.xy;
    u_xlat1.xy = (-u_xlat1.xy) + vec2(1.0, 1.0);
    u_xlat1.xy = clamp(u_xlat1.xy, 0.0, 1.0);
    u_xlat24 = min(u_xlat1.y, u_xlat1.x);
    u_xlat1.xyz = (u_xlatb2.w) ? vec3(0.0, 1.0, 0.00638783909) : vec3(1.0, 0.912746131, 0.0);
    u_xlat1.xyz = (u_xlatb2.z) ? u_xlat1.xyz : vec3(1.0, 0.0605960302, 0.0);
    u_xlat0.xyz = vec3(u_xlat24) * u_xlat1.xyz + u_xlat0.xyz;
    u_xlat16_5.xyz = u_xlat0.xyz * vec3(0.959999979, 0.959999979, 0.959999979);
    u_xlat1.xyz = (-vs_INTERP8.xyz) + _WorldSpaceCameraPos.xyz;
    u_xlat24 = dot(u_xlat1.xyz, u_xlat1.xyz);
    u_xlat24 = inversesqrt(u_xlat24);
    u_xlat1.xyz = vec3(u_xlat24) * u_xlat1.xyz;
    u_xlatb24 = unity_OrthoParams.w==0.0;
    u_xlat16_6.x = (u_xlatb24) ? u_xlat1.x : hlslcc_mtx4x4unity_MatrixV[0].z;
    u_xlat16_6.y = (u_xlatb24) ? u_xlat1.y : hlslcc_mtx4x4unity_MatrixV[1].z;
    u_xlat16_6.z = (u_xlatb24) ? u_xlat1.z : hlslcc_mtx4x4unity_MatrixV[2].z;
    u_xlat24 = dot(vs_INTERP9.xyz, vs_INTERP9.xyz);
    u_xlat24 = inversesqrt(u_xlat24);
    u_xlat1.xyz = vec3(u_xlat24) * vs_INTERP9.xyz;
    u_xlat16_29 = dot((-u_xlat16_6.xyz), u_xlat1.xyz);
    u_xlat16_29 = u_xlat16_29 + u_xlat16_29;
    u_xlat16_7.xyz = u_xlat1.xyz * (-vec3(u_xlat16_29)) + (-u_xlat16_6.xyz);
    u_xlat16_2 = textureLod(unity_SpecCube0, u_xlat16_7.xyz, 4.05000019);
    u_xlat16_29 = u_xlat16_2.w + -1.0;
    u_xlat16_29 = unity_SpecCube0_HDR.w * u_xlat16_29 + 1.0;
    u_xlat16_29 = max(u_xlat16_29, 0.0);
    u_xlat16_29 = log2(u_xlat16_29);
    u_xlat16_29 = u_xlat16_29 * unity_SpecCube0_HDR.y;
    u_xlat16_29 = exp2(u_xlat16_29);
    u_xlat16_29 = u_xlat16_29 * unity_SpecCube0_HDR.x;
    u_xlat16_7.xyz = u_xlat16_2.xyz * vec3(u_xlat16_29);
    u_xlat16_29 = dot(u_xlat1.xyz, u_xlat16_6.xyz);
    u_xlat16_29 = clamp(u_xlat16_29, 0.0, 1.0);
    u_xlat2.xyz = u_xlat16_6.xyz + _MainLightPosition.xyz;
    u_xlat16_29 = (-u_xlat16_29) + 1.0;
    u_xlat16_29 = u_xlat16_29 * u_xlat16_29;
    u_xlat16_29 = u_xlat16_29 * u_xlat16_29;
    u_xlat16_29 = u_xlat16_29 * 0.5 + 0.0399999991;
    u_xlat24 = u_xlat16_29 * 0.941176474;
    u_xlat16_6.xyz = vec3(u_xlat24) * u_xlat16_7.xyz;
    u_xlat16_6.xyz = vs_INTERP2.xyz * u_xlat16_5.xyz + u_xlat16_6.xyz;
    u_xlat24 = dot(u_xlat2.xyz, u_xlat2.xyz);
    u_xlat24 = max(u_xlat24, 1.17549435e-38);
    u_xlat24 = inversesqrt(u_xlat24);
    u_xlat2.xyz = vec3(u_xlat24) * u_xlat2.xyz;
    u_xlat24 = dot(u_xlat1.xyz, u_xlat2.xyz);
    u_xlat24 = clamp(u_xlat24, 0.0, 1.0);
    u_xlat25 = dot(_MainLightPosition.xyz, u_xlat2.xyz);
    u_xlat25 = clamp(u_xlat25, 0.0, 1.0);
    u_xlat16_29 = u_xlat25 * u_xlat25;
    u_xlat25 = max(u_xlat16_29, 0.100000001);
    u_xlat16_29 = dot(u_xlat1.xyz, _MainLightPosition.xyz);
    u_xlat16_29 = clamp(u_xlat16_29, 0.0, 1.0);
    u_xlat1.x = u_xlat16_29 * unity_LightData.z;
    u_xlat1.xyz = u_xlat1.xxx * _MainLightColor.xyz;
    u_xlat24 = u_xlat24 * u_xlat24;
    u_xlat24 = u_xlat24 * -0.9375 + 1.00001001;
    u_xlat24 = u_xlat24 * u_xlat24;
    u_xlat24 = u_xlat25 * u_xlat24;
    u_xlat24 = u_xlat24 * 3.0;
    u_xlat24 = 0.0625 / u_xlat24;
    u_xlat16_29 = u_xlat24 + -6.10351562e-05;
    u_xlat16_5.xyz = vec3(u_xlat16_29) * vec3(0.0399999991, 0.0399999991, 0.0399999991) + u_xlat16_5.xyz;
    u_xlat16_5.xyz = u_xlat16_5.xyz * u_xlat1.xyz + u_xlat16_6.xyz;
    u_xlat16_5.xyz = u_xlat0.xyz + u_xlat16_5.xyz;
    SV_Target0.xyz = min(u_xlat16_5.xyz, vec3(65504.0, 65504.0, 65504.0));
    SV_Target0.w = 1.0;
    return;
}

#endif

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
UNITY_BINDING(1) uniform UnityPerDraw {
#endif
	UNITY_UNIFORM vec4                hlslcc_mtx4x4unity_ObjectToWorld[4];
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXhlslcc_mtx4x4unity_WorldToObject[4];
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_LODFade;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_WorldTransformParams;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_RenderingLayer;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_LightData;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_LightIndices[2];
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_ProbesOcclusion;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_SpecCube0_HDR;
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
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_SHAr;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_SHAg;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_SHAb;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_SHBr;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_SHBg;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_SHBb;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedXunity_SHC;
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
in highp vec4 in_TEXCOORD0;
out highp vec4 vs_INTERP0;
vec4 u_xlat0;
vec4 u_xlat1;
void main()
{
    u_xlat0.xyz = in_POSITION0.yyy * hlslcc_mtx4x4unity_ObjectToWorld[1].xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[0].xyz * in_POSITION0.xxx + u_xlat0.xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[2].xyz * in_POSITION0.zzz + u_xlat0.xyz;
    u_xlat0.xyz = u_xlat0.xyz + hlslcc_mtx4x4unity_ObjectToWorld[3].xyz;
    u_xlat1 = u_xlat0.yyyy * hlslcc_mtx4x4unity_MatrixVP[1];
    u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[0] * u_xlat0.xxxx + u_xlat1;
    u_xlat0 = hlslcc_mtx4x4unity_MatrixVP[2] * u_xlat0.zzzz + u_xlat1;
    gl_Position = u_xlat0 + hlslcc_mtx4x4unity_MatrixVP[3];
    vs_INTERP0 = in_TEXCOORD0;
    return;
}

#endif
#ifdef FRAGMENT
#version 300 es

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
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
UNITY_BINDING(0) uniform UnityPerMaterial {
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
in highp  vec4 vs_INTERP0;
layout(location = 0) out mediump vec4 SV_TARGET0;
vec3 u_xlat0;
vec4 u_xlat1;
bvec2 u_xlatb1;
vec4 u_xlat2;
bvec4 u_xlatb2;
vec4 u_xlat3;
vec4 u_xlat4;
vec3 u_xlat5;
vec3 u_xlat6;
vec2 u_xlat10;
vec2 u_xlat11;
float u_xlat15;
void main()
{
    u_xlat0.x = _Light_1;
    u_xlat0.y = float(0.0);
    u_xlat10.y = float(0.109999999);
    u_xlat0.xy = vs_INTERP0.xy * vec2(1.0, 0.550000012) + u_xlat0.xy;
    u_xlat0.xy = u_xlat0.xy * vec2(2.0, 2.0) + vec2(-1.0, -1.0);
    u_xlat0.xy = abs(u_xlat0.xy) + vec2(-0.99000001, -0.100000001);
    u_xlat1.xy = dFdx(u_xlat0.xy);
    u_xlat11.xy = dFdy(u_xlat0.xy);
    u_xlat1.xy = abs(u_xlat11.xy) + abs(u_xlat1.xy);
    u_xlat0.xy = u_xlat0.xy / u_xlat1.xy;
    u_xlat0.xy = (-u_xlat0.xy) + vec2(1.0, 1.0);
    u_xlat0.xy = clamp(u_xlat0.xy, 0.0, 1.0);
    u_xlat0.x = min(u_xlat0.y, u_xlat0.x);
    u_xlatb1.xy = lessThan(vec4(_Light_1), vec4(0.800000012, 0.5, 0.0, 0.0)).xy;
    u_xlat6.xyz = (u_xlatb1.y) ? vec3(0.0, 1.0, 0.00638783909) : vec3(1.0, 0.912746131, 0.0);
    u_xlat1.xyz = (u_xlatb1.x) ? u_xlat6.xyz : vec3(1.0, 0.0605960302, 0.0);
    u_xlat1.xyz = u_xlat1.xyz + (-_Dark_Green.xyz);
    u_xlat1.xyz = u_xlat0.xxx * u_xlat1.xyz + _Dark_Green.xyz;
    u_xlat10.x = _Light_2;
    u_xlat0.xy = vs_INTERP0.xy * vec2(1.0, 0.550000012) + u_xlat10.xy;
    u_xlat0.xy = u_xlat0.xy * vec2(2.0, 2.0) + vec2(-1.0, -1.0);
    u_xlat0.xy = abs(u_xlat0.xy) + vec2(-0.99000001, -0.100000001);
    u_xlat10.xy = dFdx(u_xlat0.xy);
    u_xlat2.xy = dFdy(u_xlat0.xy);
    u_xlat10.xy = abs(u_xlat10.xy) + abs(u_xlat2.xy);
    u_xlat0.xy = u_xlat0.xy / u_xlat10.xy;
    u_xlat0.xy = (-u_xlat0.xy) + vec2(1.0, 1.0);
    u_xlat0.xy = clamp(u_xlat0.xy, 0.0, 1.0);
    u_xlat0.x = min(u_xlat0.y, u_xlat0.x);
    u_xlatb2 = lessThan(vec4(_Light_2, _Light_2, _Light_3, _Light_3), vec4(0.800000012, 0.5, 0.800000012, 0.5));
    u_xlat5.xyz = (u_xlatb2.y) ? vec3(0.0, 1.0, 0.00638783909) : vec3(1.0, 0.912746131, 0.0);
    u_xlat5.xyz = (u_xlatb2.x) ? u_xlat5.xyz : vec3(1.0, 0.0605960302, 0.0);
    u_xlat0.xyz = u_xlat0.xxx * u_xlat5.xyz + u_xlat1.xyz;
    u_xlat1.xz = vec2(_Light_3, _Light_4);
    u_xlat1.y = float(0.219999999);
    u_xlat1.w = float(0.330000013);
    u_xlat1 = vs_INTERP0.xyxy * vec4(1.0, 0.550000012, 1.0, 0.550000012) + u_xlat1;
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
    u_xlat1.xy = vs_INTERP0.xy * vec2(1.0, 0.550000012) + u_xlat1.xy;
    u_xlat1.xy = u_xlat1.xy * vec2(2.0, 2.0) + vec2(-1.0, -1.0);
    u_xlat1.xy = abs(u_xlat1.xy) + vec2(-0.99000001, -0.100000001);
    u_xlat11.xy = dFdx(u_xlat1.xy);
    u_xlat2.xy = dFdy(u_xlat1.xy);
    u_xlat11.xy = abs(u_xlat11.xy) + abs(u_xlat2.xy);
    u_xlat1.xy = u_xlat1.xy / u_xlat11.xy;
    u_xlat1.xy = (-u_xlat1.xy) + vec2(1.0, 1.0);
    u_xlat1.xy = clamp(u_xlat1.xy, 0.0, 1.0);
    u_xlat15 = min(u_xlat1.y, u_xlat1.x);
    u_xlat1.xyz = (u_xlatb2.w) ? vec3(0.0, 1.0, 0.00638783909) : vec3(1.0, 0.912746131, 0.0);
    u_xlat1.xyz = (u_xlatb2.z) ? u_xlat1.xyz : vec3(1.0, 0.0605960302, 0.0);
    u_xlat0.xyz = vec3(u_xlat15) * u_xlat1.xyz + u_xlat0.xyz;
    SV_TARGET0.xyz = u_xlat0.xyz;
    SV_TARGET0.w = 1.0;
    return;
}

#endif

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
UNITY_BINDING(2) uniform UnityPerDraw {
#endif
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXhlslcc_mtx4x4unity_ObjectToWorld[4];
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
	UNITY_UNIFORM vec4                unity_LightmapST;
	UNITY_UNIFORM vec4                unity_DynamicLightmapST;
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
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
UNITY_BINDING(0) uniform UnityMetaPass {
#endif
	UNITY_UNIFORM bvec4                unity_MetaVertexControl;
	UNITY_UNIFORM bvec4                unity_MetaFragmentControl;
	UNITY_UNIFORM int Xhlslcc_UnusedXunity_VisualizationMode;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
in highp vec3 in_POSITION0;
in highp vec4 in_TEXCOORD0;
in highp vec4 in_TEXCOORD1;
in highp vec4 in_TEXCOORD2;
out highp vec4 vs_INTERP0;
highp vec4 vs_INTERP1;
highp vec4 vs_INTERP2;
vec4 u_xlat0;
bool u_xlatb0;
vec4 u_xlat1;
bool u_xlatb6;
void main()
{
    u_xlatb0 = 0.0<in_POSITION0.z;
    u_xlat0.z = u_xlatb0 ? 6.10351562e-05 : float(0.0);
    u_xlat0.xy = in_TEXCOORD1.xy * unity_LightmapST.xy + unity_LightmapST.zw;
    u_xlat0.xyz = (unity_MetaVertexControl.x) ? u_xlat0.xyz : in_POSITION0.xyz;
    u_xlatb6 = 0.0<u_xlat0.z;
    u_xlat1.z = u_xlatb6 ? 6.10351562e-05 : float(0.0);
    u_xlat1.xy = in_TEXCOORD2.xy * unity_DynamicLightmapST.xy + unity_DynamicLightmapST.zw;
    u_xlat0.xyz = (unity_MetaVertexControl.y) ? u_xlat1.xyz : u_xlat0.xyz;
    u_xlat1 = u_xlat0.yyyy * hlslcc_mtx4x4unity_MatrixVP[1];
    u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[0] * u_xlat0.xxxx + u_xlat1;
    u_xlat0 = hlslcc_mtx4x4unity_MatrixVP[2] * u_xlat0.zzzz + u_xlat1;
    gl_Position = u_xlat0 + hlslcc_mtx4x4unity_MatrixVP[3];
    vs_INTERP0 = in_TEXCOORD0;
    vs_INTERP1 = in_TEXCOORD1;
    vs_INTERP2 = in_TEXCOORD2;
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
uniform 	float unity_OneOverOutputBoost;
uniform 	float unity_MaxOutputValue;
uniform 	float unity_UseLinearSpace;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
UNITY_BINDING(0) uniform UnityMetaPass {
#endif
	UNITY_UNIFORM bvec4                unity_MetaVertexControl;
	UNITY_UNIFORM bvec4                unity_MetaFragmentControl;
	UNITY_UNIFORM int Xhlslcc_UnusedXunity_VisualizationMode;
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
in highp  vec4 vs_INTERP0;
layout(location = 0) out mediump vec4 SV_TARGET0;
vec3 u_xlat0;
mediump vec4 u_xlat16_0;
vec4 u_xlat1;
mediump vec4 u_xlat16_1;
bvec2 u_xlatb1;
vec4 u_xlat2;
bvec4 u_xlatb2;
vec4 u_xlat3;
vec4 u_xlat4;
mediump vec3 u_xlat16_5;
vec3 u_xlat6;
vec3 u_xlat7;
vec2 u_xlat12;
vec2 u_xlat13;
float u_xlat18;
bool u_xlatb18;
void main()
{
    u_xlat0.x = _Light_1;
    u_xlat0.y = float(0.0);
    u_xlat12.y = float(0.109999999);
    u_xlat0.xy = vs_INTERP0.xy * vec2(1.0, 0.550000012) + u_xlat0.xy;
    u_xlat0.xy = u_xlat0.xy * vec2(2.0, 2.0) + vec2(-1.0, -1.0);
    u_xlat0.xy = abs(u_xlat0.xy) + vec2(-0.99000001, -0.100000001);
    u_xlat1.xy = dFdx(u_xlat0.xy);
    u_xlat13.xy = dFdy(u_xlat0.xy);
    u_xlat1.xy = abs(u_xlat13.xy) + abs(u_xlat1.xy);
    u_xlat0.xy = u_xlat0.xy / u_xlat1.xy;
    u_xlat0.xy = (-u_xlat0.xy) + vec2(1.0, 1.0);
    u_xlat0.xy = clamp(u_xlat0.xy, 0.0, 1.0);
    u_xlat0.x = min(u_xlat0.y, u_xlat0.x);
    u_xlatb1.xy = lessThan(vec4(_Light_1), vec4(0.800000012, 0.5, 0.0, 0.0)).xy;
    u_xlat7.xyz = (u_xlatb1.y) ? vec3(0.0, 1.0, 0.00638783909) : vec3(1.0, 0.912746131, 0.0);
    u_xlat1.xyz = (u_xlatb1.x) ? u_xlat7.xyz : vec3(1.0, 0.0605960302, 0.0);
    u_xlat1.xyz = u_xlat1.xyz + (-_Dark_Green.xyz);
    u_xlat1.xyz = u_xlat0.xxx * u_xlat1.xyz + _Dark_Green.xyz;
    u_xlat12.x = _Light_2;
    u_xlat0.xy = vs_INTERP0.xy * vec2(1.0, 0.550000012) + u_xlat12.xy;
    u_xlat0.xy = u_xlat0.xy * vec2(2.0, 2.0) + vec2(-1.0, -1.0);
    u_xlat0.xy = abs(u_xlat0.xy) + vec2(-0.99000001, -0.100000001);
    u_xlat12.xy = dFdx(u_xlat0.xy);
    u_xlat2.xy = dFdy(u_xlat0.xy);
    u_xlat12.xy = abs(u_xlat12.xy) + abs(u_xlat2.xy);
    u_xlat0.xy = u_xlat0.xy / u_xlat12.xy;
    u_xlat0.xy = (-u_xlat0.xy) + vec2(1.0, 1.0);
    u_xlat0.xy = clamp(u_xlat0.xy, 0.0, 1.0);
    u_xlat0.x = min(u_xlat0.y, u_xlat0.x);
    u_xlatb2 = lessThan(vec4(_Light_2, _Light_2, _Light_3, _Light_3), vec4(0.800000012, 0.5, 0.800000012, 0.5));
    u_xlat6.xyz = (u_xlatb2.y) ? vec3(0.0, 1.0, 0.00638783909) : vec3(1.0, 0.912746131, 0.0);
    u_xlat6.xyz = (u_xlatb2.x) ? u_xlat6.xyz : vec3(1.0, 0.0605960302, 0.0);
    u_xlat0.xyz = u_xlat0.xxx * u_xlat6.xyz + u_xlat1.xyz;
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
    u_xlat13.xy = dFdx(u_xlat1.xy);
    u_xlat2.xy = dFdy(u_xlat1.xy);
    u_xlat13.xy = abs(u_xlat13.xy) + abs(u_xlat2.xy);
    u_xlat1.xy = u_xlat1.xy / u_xlat13.xy;
    u_xlat1.xy = (-u_xlat1.xy) + vec2(1.0, 1.0);
    u_xlat1.xy = clamp(u_xlat1.xy, 0.0, 1.0);
    u_xlat18 = min(u_xlat1.y, u_xlat1.x);
    u_xlat1.xyz = (u_xlatb2.w) ? vec3(0.0, 1.0, 0.00638783909) : vec3(1.0, 0.912746131, 0.0);
    u_xlat1.xyz = (u_xlatb2.z) ? u_xlat1.xyz : vec3(1.0, 0.0605960302, 0.0);
    u_xlat0.xyz = vec3(u_xlat18) * u_xlat1.xyz + u_xlat0.xyz;
    u_xlat16_5.xyz = u_xlat0.xyz * u_xlat0.xyz;
    u_xlatb18 = vec4(0.0, 0.0, 0.0, 0.0)!=vec4(unity_UseLinearSpace);
    u_xlat16_1.xyz = (bool(u_xlatb18)) ? u_xlat0.xyz : u_xlat16_5.xyz;
    u_xlat0.xyz = log2(abs(u_xlat0.xyz));
    u_xlat18 = unity_OneOverOutputBoost;
    u_xlat18 = clamp(u_xlat18, 0.0, 1.0);
    u_xlat0.xyz = u_xlat0.xyz * vec3(u_xlat18);
    u_xlat0.xyz = exp2(u_xlat0.xyz);
    u_xlat0.xyz = min(u_xlat0.xyz, vec3(vec3(unity_MaxOutputValue, unity_MaxOutputValue, unity_MaxOutputValue)));
    u_xlat16_0.xyz = (unity_MetaFragmentControl.x) ? u_xlat0.xyz : vec3(0.0, 0.0, 0.0);
    u_xlat16_0.w = (unity_MetaFragmentControl.x) ? 1.0 : 0.0;
    u_xlat16_1.w = 1.0;
    SV_TARGET0 = (unity_MetaFragmentControl.y) ? u_xlat16_1 : u_xlat16_0;
    return;
}

#endif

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
uniform 	vec4 hlslcc_mtx4x4_MainLightWorldToShadow[20];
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
out highp vec4 vs_INTERP4;
highp vec4 vs_INTERP5;
out highp vec4 vs_INTERP6;
highp vec4 vs_INTERP7;
out highp vec3 vs_INTERP8;
out highp vec3 vs_INTERP9;
vec3 u_xlat0;
vec4 u_xlat1;
mediump vec3 u_xlat16_2;
mediump vec4 u_xlat16_3;
mediump vec3 u_xlat16_4;
float u_xlat15;
void main()
{
    u_xlat0.xyz = in_POSITION0.yyy * hlslcc_mtx4x4unity_ObjectToWorld[1].xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[0].xyz * in_POSITION0.xxx + u_xlat0.xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[2].xyz * in_POSITION0.zzz + u_xlat0.xyz;
    u_xlat0.xyz = u_xlat0.xyz + hlslcc_mtx4x4unity_ObjectToWorld[3].xyz;
    u_xlat1 = u_xlat0.yyyy * hlslcc_mtx4x4unity_MatrixVP[1];
    u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[0] * u_xlat0.xxxx + u_xlat1;
    u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[2] * u_xlat0.zzzz + u_xlat1;
    gl_Position = u_xlat1 + hlslcc_mtx4x4unity_MatrixVP[3];
    u_xlat1.x = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[0].xyz);
    u_xlat1.y = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[1].xyz);
    u_xlat1.z = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[2].xyz);
    u_xlat15 = dot(u_xlat1.xyz, u_xlat1.xyz);
    u_xlat15 = max(u_xlat15, 1.17549435e-38);
    u_xlat15 = inversesqrt(u_xlat15);
    u_xlat1.xyz = vec3(u_xlat15) * u_xlat1.xyz;
    u_xlat16_2.x = u_xlat1.y * u_xlat1.y;
    u_xlat16_2.x = u_xlat1.x * u_xlat1.x + (-u_xlat16_2.x);
    u_xlat16_3 = u_xlat1.yzzx * u_xlat1.xyzz;
    u_xlat16_4.x = dot(unity_SHBr, u_xlat16_3);
    u_xlat16_4.y = dot(unity_SHBg, u_xlat16_3);
    u_xlat16_4.z = dot(unity_SHBb, u_xlat16_3);
    u_xlat16_2.xyz = unity_SHC.xyz * u_xlat16_2.xxx + u_xlat16_4.xyz;
    vs_INTERP9.xyz = u_xlat1.xyz;
    u_xlat1.w = 1.0;
    u_xlat16_3.x = dot(unity_SHAr, u_xlat1);
    u_xlat16_3.y = dot(unity_SHAg, u_xlat1);
    u_xlat16_3.z = dot(unity_SHAb, u_xlat1);
    u_xlat16_2.xyz = u_xlat16_2.xyz + u_xlat16_3.xyz;
    vs_INTERP2.xyz = u_xlat16_2.xyz;
    u_xlat1.xyz = u_xlat0.yyy * hlslcc_mtx4x4_MainLightWorldToShadow[1].xyz;
    u_xlat1.xyz = hlslcc_mtx4x4_MainLightWorldToShadow[0].xyz * u_xlat0.xxx + u_xlat1.xyz;
    u_xlat1.xyz = hlslcc_mtx4x4_MainLightWorldToShadow[2].xyz * u_xlat0.zzz + u_xlat1.xyz;
    vs_INTERP8.xyz = u_xlat0.xyz;
    vs_INTERP4.xyz = u_xlat1.xyz + hlslcc_mtx4x4_MainLightWorldToShadow[3].xyz;
    vs_INTERP4.w = 0.0;
    u_xlat0.xyz = in_TANGENT0.yyy * hlslcc_mtx4x4unity_ObjectToWorld[1].xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[0].xyz * in_TANGENT0.xxx + u_xlat0.xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[2].xyz * in_TANGENT0.zzz + u_xlat0.xyz;
    u_xlat15 = dot(u_xlat0.xyz, u_xlat0.xyz);
    u_xlat15 = max(u_xlat15, 1.17549435e-38);
    u_xlat15 = inversesqrt(u_xlat15);
    vs_INTERP5.xyz = vec3(u_xlat15) * u_xlat0.xyz;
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
uniform 	vec2 _GlobalMipBias;
uniform 	float _AlphaToMaskAvailable;
uniform 	vec4 _MainLightPosition;
uniform 	mediump vec4 _MainLightColor;
uniform 	vec3 _WorldSpaceCameraPos;
uniform 	vec4 unity_OrthoParams;
uniform 	vec4 hlslcc_mtx4x4unity_MatrixV[4];
uniform 	vec4 _MainLightShadowParams;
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
	UNITY_UNIFORM float                _Mask;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedX_TextureMap_TexelSize;
	UNITY_UNIFORM float                _Rotation;
	UNITY_UNIFORM float                _BlueMask;
	UNITY_UNIFORM vec4                _Secondary_Colour;
	UNITY_UNIFORM vec4                _Primary_Colour;
	UNITY_UNIFORM float                _Emission_Intensity;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_ST;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_TexelSize;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_MipInfo;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_StreamInfo;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
UNITY_LOCATION(0) uniform mediump samplerCube unity_SpecCube0;
UNITY_LOCATION(1) uniform mediump sampler2D _MainLightShadowmapTexture;
UNITY_LOCATION(2) uniform mediump sampler2DShadow hlslcc_zcmp_MainLightShadowmapTexture;
UNITY_LOCATION(3) uniform mediump sampler2D _TextureMap;
in highp  vec3 vs_INTERP2;
in highp  vec4 vs_INTERP4;
in highp  vec4 vs_INTERP6;
in highp  vec3 vs_INTERP8;
in highp  vec3 vs_INTERP9;
layout(location = 0) out mediump vec4 SV_Target0;
vec4 u_xlat0;
bvec2 u_xlatb0;
float u_xlat1;
mediump vec4 u_xlat16_1;
bool u_xlatb1;
vec3 u_xlat2;
mediump vec3 u_xlat16_2;
bool u_xlatb2;
vec3 u_xlat3;
mediump vec4 u_xlat16_3;
mediump vec3 u_xlat16_4;
mediump vec3 u_xlat16_5;
mediump vec3 u_xlat16_6;
float u_xlat7;
float u_xlat8;
bool u_xlatb9;
mediump float u_xlat16_11;
mediump vec3 u_xlat16_12;
vec2 u_xlat14;
bool u_xlatb14;
bool u_xlatb15;
mediump float u_xlat16_18;
float u_xlat21;
bool u_xlatb21;
float u_xlat23;
bool u_xlatb23;
mediump float u_xlat16_25;
void main()
{
    u_xlat0.xy = vs_INTERP6.xy + vec2(-0.5, -0.5);
    u_xlat14.xy = vec2(_BlueMask, _Rotation) * vec2(0.00277777785, 0.0174532924);
    u_xlat1 = sin(u_xlat14.y);
    u_xlat2.x = cos(u_xlat14.y);
    u_xlat14.x = u_xlat14.x;
    u_xlat14.x = clamp(u_xlat14.x, 0.0, 1.0);
    u_xlat3.z = u_xlat1;
    u_xlat3.y = u_xlat2.x;
    u_xlat3.x = (-u_xlat1);
    u_xlat21 = dot(u_xlat0.xy, u_xlat3.xy);
    u_xlat0.x = dot(u_xlat0.xy, u_xlat3.yz);
    u_xlat7 = max(abs(u_xlat21), abs(u_xlat0.x));
    u_xlat7 = float(1.0) / u_xlat7;
    u_xlat1 = min(abs(u_xlat21), abs(u_xlat0.x));
    u_xlat7 = u_xlat7 * u_xlat1;
    u_xlat1 = u_xlat7 * u_xlat7;
    u_xlat8 = u_xlat1 * 0.0208350997 + -0.0851330012;
    u_xlat8 = u_xlat1 * u_xlat8 + 0.180141002;
    u_xlat8 = u_xlat1 * u_xlat8 + -0.330299497;
    u_xlat1 = u_xlat1 * u_xlat8 + 0.999866009;
    u_xlat8 = u_xlat7 * u_xlat1;
    u_xlat8 = u_xlat8 * -2.0 + 1.57079637;
    u_xlatb15 = abs(u_xlat21)<abs(u_xlat0.x);
    u_xlat8 = u_xlatb15 ? u_xlat8 : float(0.0);
    u_xlat7 = u_xlat7 * u_xlat1 + u_xlat8;
    u_xlatb1 = u_xlat21<(-u_xlat21);
    u_xlat1 = u_xlatb1 ? -3.14159274 : float(0.0);
    u_xlat7 = u_xlat7 + u_xlat1;
    u_xlat1 = min(u_xlat21, u_xlat0.x);
    u_xlat0.x = max(u_xlat21, u_xlat0.x);
    u_xlatb0.x = u_xlat0.x>=(-u_xlat0.x);
    u_xlatb21 = u_xlat1<(-u_xlat1);
    u_xlatb0.x = u_xlatb0.x && u_xlatb21;
    u_xlat0.x = (u_xlatb0.x) ? (-u_xlat7) : u_xlat7;
    u_xlat0.x = u_xlat0.x + 3.1400001;
    u_xlat7 = _Mask * 0.00277777785;
    u_xlat7 = clamp(u_xlat7, 0.0, 1.0);
    u_xlat0.y = u_xlat7 * 6.28000021 + (-u_xlat0.x);
    u_xlat0.x = u_xlat14.x * 6.28000021 + (-u_xlat0.x);
    u_xlatb0.xy = greaterThanEqual(vec4(0.0, 0.0, 0.0, 0.0), u_xlat0.xyxx).xy;
    u_xlat16_4.x = (u_xlatb0.y) ? -0.5 : 0.5;
    u_xlat0.x = (u_xlatb0.x) ? float(0.0) : float(1.0);
    u_xlat0.y = (u_xlatb0.y) ? float(0.0) : float(1.0);
    u_xlat16_11 = dFdx(u_xlat0.y);
    u_xlat16_18 = dFdy(u_xlat0.y);
    u_xlat16_11 = abs(u_xlat16_18) + abs(u_xlat16_11);
    u_xlat16_18 = (-u_xlat16_11) * 0.5 + u_xlat16_4.x;
    u_xlat16_11 = max(u_xlat16_11, 9.99999975e-05);
    u_xlat16_11 = u_xlat16_18 / u_xlat16_11;
    u_xlat16_11 = u_xlat16_11 + 1.0;
    u_xlat16_11 = clamp(u_xlat16_11, 0.0, 1.0);
    u_xlat16_18 = u_xlat16_11 + -9.99999975e-05;
    u_xlatb14 = _AlphaToMaskAvailable!=0.0;
    u_xlat16_4.x = (u_xlatb14) ? u_xlat16_18 : u_xlat16_4.x;
    u_xlatb21 = u_xlat16_4.x<0.0;
    if(u_xlatb21){discard;}
    u_xlat16_1.w = (u_xlatb14) ? u_xlat16_11 : u_xlat0.y;
    u_xlat16_2.xyz = texture(_TextureMap, vs_INTERP6.xy, _GlobalMipBias.x).xyz;
    u_xlat3.xyz = u_xlat16_2.xyz * _Secondary_Colour.xyz;
    u_xlat2.xyz = _Primary_Colour.xyz * u_xlat16_2.xyz + (-u_xlat3.xyz);
    u_xlat0.xyw = u_xlat0.xxx * u_xlat2.xyz + u_xlat3.xyz;
    u_xlat16_4.xyz = u_xlat0.xyw * vec3(0.959999979, 0.959999979, 0.959999979);
    u_xlat2.x = dot(vs_INTERP9.xyz, vs_INTERP9.xyz);
    u_xlat2.x = inversesqrt(u_xlat2.x);
    u_xlat2.xyz = u_xlat2.xxx * vs_INTERP9.xyz;
    u_xlat3.xyz = (-vs_INTERP8.xyz) + _WorldSpaceCameraPos.xyz;
    u_xlat23 = dot(u_xlat3.xyz, u_xlat3.xyz);
    u_xlat23 = inversesqrt(u_xlat23);
    u_xlat3.xyz = vec3(u_xlat23) * u_xlat3.xyz;
    u_xlatb23 = unity_OrthoParams.w==0.0;
    u_xlat16_5.x = (u_xlatb23) ? u_xlat3.x : hlslcc_mtx4x4unity_MatrixV[0].z;
    u_xlat16_5.y = (u_xlatb23) ? u_xlat3.y : hlslcc_mtx4x4unity_MatrixV[1].z;
    u_xlat16_5.z = (u_xlatb23) ? u_xlat3.z : hlslcc_mtx4x4unity_MatrixV[2].z;
    u_xlat16_25 = dot((-u_xlat16_5.xyz), u_xlat2.xyz);
    u_xlat16_25 = u_xlat16_25 + u_xlat16_25;
    u_xlat16_6.xyz = u_xlat2.xyz * (-vec3(u_xlat16_25)) + (-u_xlat16_5.xyz);
    u_xlat16_3 = textureLod(unity_SpecCube0, u_xlat16_6.xyz, 6.0);
    u_xlat16_25 = u_xlat16_3.w + -1.0;
    u_xlat16_25 = unity_SpecCube0_HDR.w * u_xlat16_25 + 1.0;
    u_xlat16_25 = max(u_xlat16_25, 0.0);
    u_xlat16_25 = log2(u_xlat16_25);
    u_xlat16_25 = u_xlat16_25 * unity_SpecCube0_HDR.y;
    u_xlat16_25 = exp2(u_xlat16_25);
    u_xlat16_25 = u_xlat16_25 * unity_SpecCube0_HDR.x;
    u_xlat16_6.xyz = u_xlat16_3.xyz * vec3(u_xlat16_25);
    u_xlat16_25 = dot(u_xlat2.xyz, u_xlat16_5.xyz);
    u_xlat16_25 = clamp(u_xlat16_25, 0.0, 1.0);
    u_xlat3.xyz = u_xlat16_5.xyz + _MainLightPosition.xyz;
    u_xlat16_5.x = dot(u_xlat2.xyz, _MainLightPosition.xyz);
    u_xlat16_5.x = clamp(u_xlat16_5.x, 0.0, 1.0);
    u_xlat16_25 = (-u_xlat16_25) + 1.0;
    u_xlat16_25 = u_xlat16_25 * u_xlat16_25;
    u_xlat16_25 = u_xlat16_25 * u_xlat16_25;
    u_xlat16_25 = u_xlat16_25 * 2.23517418e-08 + 0.0399999991;
    u_xlat2.x = u_xlat16_25 * 0.5;
    u_xlat16_12.xyz = u_xlat2.xxx * u_xlat16_6.xyz;
    u_xlat16_12.xyz = vs_INTERP2.xyz * u_xlat16_4.xyz + u_xlat16_12.xyz;
    u_xlat2.x = dot(u_xlat3.xyz, u_xlat3.xyz);
    u_xlat2.x = max(u_xlat2.x, 1.17549435e-38);
    u_xlat2.x = inversesqrt(u_xlat2.x);
    u_xlat2.xyz = u_xlat2.xxx * u_xlat3.xyz;
    u_xlat2.x = dot(_MainLightPosition.xyz, u_xlat2.xyz);
    u_xlat2.x = clamp(u_xlat2.x, 0.0, 1.0);
    u_xlat16_25 = u_xlat2.x * u_xlat2.x;
    u_xlat2.x = max(u_xlat16_25, 0.100000001);
    u_xlat2.x = u_xlat2.x * 6.00012016;
    u_xlat2.x = float(1.0) / u_xlat2.x;
    u_xlat16_25 = u_xlat2.x + -6.10351562e-05;
    u_xlat16_4.xyz = vec3(u_xlat16_25) * vec3(0.0399999991, 0.0399999991, 0.0399999991) + u_xlat16_4.xyz;
    vec3 txVec0 = vec3(vs_INTERP4.xy,vs_INTERP4.z);
    u_xlat16_2.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec0, 0.0);
    u_xlat16_25 = (-_MainLightShadowParams.x) + 1.0;
    u_xlat16_25 = u_xlat16_2.x * _MainLightShadowParams.x + u_xlat16_25;
    u_xlatb2 = 0.0>=vs_INTERP4.z;
    u_xlatb9 = vs_INTERP4.z>=1.0;
    u_xlatb2 = u_xlatb9 || u_xlatb2;
    u_xlat16_25 = (u_xlatb2) ? 1.0 : u_xlat16_25;
    u_xlat16_6.x = (-u_xlat16_25) + 1.0;
    u_xlat2.xyz = vs_INTERP8.xyz + (-_WorldSpaceCameraPos.xyz);
    u_xlat2.x = dot(u_xlat2.xyz, u_xlat2.xyz);
    u_xlat2.x = u_xlat2.x * _MainLightShadowParams.z + _MainLightShadowParams.w;
    u_xlat2.x = clamp(u_xlat2.x, 0.0, 1.0);
    u_xlat16_25 = u_xlat2.x * u_xlat16_6.x + u_xlat16_25;
    u_xlat2.x = u_xlat16_25 * unity_LightData.z;
    u_xlat2.x = u_xlat16_5.x * u_xlat2.x;
    u_xlat2.xyz = u_xlat2.xxx * _MainLightColor.xyz;
    u_xlat16_4.xyz = u_xlat16_4.xyz * u_xlat2.xyz + u_xlat16_12.xyz;
    u_xlat16_1.xyz = u_xlat0.xyw * vec3(_Emission_Intensity) + u_xlat16_4.xyz;
    u_xlat16_1 = min(u_xlat16_1, vec4(65504.0, 65504.0, 65504.0, 65504.0));
    SV_Target0.w = (u_xlatb14) ? u_xlat16_1.w : 1.0;
    SV_Target0.xyz = u_xlat16_1.xyz;
    return;
}

#endif

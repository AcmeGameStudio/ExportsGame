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
uniform 	vec4 _ShadowBias;
uniform 	vec3 _LightDirection;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
UNITY_BINDING(1) uniform UnityPerDraw {
#endif
	UNITY_UNIFORM vec4                hlslcc_mtx4x4unity_ObjectToWorld[4];
	UNITY_UNIFORM vec4                hlslcc_mtx4x4unity_WorldToObject[4];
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
in highp vec3 in_NORMAL0;
out highp vec3 vs_INTERP0;
highp vec3 vs_INTERP1;
vec4 u_xlat0;
vec3 u_xlat1;
vec3 u_xlat2;
mediump float u_xlat16_3;
float u_xlat5;
bool u_xlatb5;
float u_xlat12;
void main()
{
    u_xlat0.x = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[0].xyz);
    u_xlat0.y = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[1].xyz);
    u_xlat0.z = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[2].xyz);
    u_xlat12 = dot(u_xlat0.xyz, u_xlat0.xyz);
    u_xlat12 = max(u_xlat12, 1.17549435e-38);
    u_xlat12 = inversesqrt(u_xlat12);
    u_xlat0.xyz = vec3(u_xlat12) * u_xlat0.xyz;
    u_xlat12 = dot(_LightDirection.xyz, u_xlat0.xyz);
    u_xlat12 = clamp(u_xlat12, 0.0, 1.0);
    u_xlat12 = (-u_xlat12) + 1.0;
    u_xlat12 = u_xlat12 * _ShadowBias.y;
    u_xlat1.xyz = in_POSITION0.yyy * hlslcc_mtx4x4unity_ObjectToWorld[1].xyz;
    u_xlat1.xyz = hlslcc_mtx4x4unity_ObjectToWorld[0].xyz * in_POSITION0.xxx + u_xlat1.xyz;
    u_xlat1.xyz = hlslcc_mtx4x4unity_ObjectToWorld[2].xyz * in_POSITION0.zzz + u_xlat1.xyz;
    u_xlat1.xyz = u_xlat1.xyz + hlslcc_mtx4x4unity_ObjectToWorld[3].xyz;
    u_xlat2.xyz = _LightDirection.xyz * _ShadowBias.xxx + u_xlat1.xyz;
    vs_INTERP0.xyz = u_xlat1.xyz;
    u_xlat1.xyz = u_xlat0.xyz * vec3(u_xlat12) + u_xlat2.xyz;
    vs_INTERP1.xyz = u_xlat0.xyz;
    u_xlat0 = u_xlat1.yyyy * hlslcc_mtx4x4unity_MatrixVP[1];
    u_xlat0 = hlslcc_mtx4x4unity_MatrixVP[0] * u_xlat1.xxxx + u_xlat0;
    u_xlat0 = hlslcc_mtx4x4unity_MatrixVP[2] * u_xlat1.zzzz + u_xlat0;
    u_xlat0 = u_xlat0 + hlslcc_mtx4x4unity_MatrixVP[3];
    u_xlat1.x = max((-u_xlat0.w), u_xlat0.z);
    u_xlat1.x = (-u_xlat0.z) + u_xlat1.x;
    u_xlat5 = roundEven(_ShadowBias.z);
    u_xlatb5 = u_xlat5==1.0;
    u_xlat16_3 = (u_xlatb5) ? 1.0 : 0.0;
    gl_Position.z = u_xlat16_3 * u_xlat1.x + u_xlat0.z;
    gl_Position.xyw = u_xlat0.xyw;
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
uniform 	vec2 _GlobalMipBias;
uniform 	vec4 _ProjectionParams;
uniform 	vec4 _ZBufferParams;
uniform 	vec4 unity_OrthoParams;
uniform 	vec4 _RTHandleScale;
uniform 	vec4 hlslcc_mtx4x4unity_MatrixV[4];
uniform 	vec4 hlslcc_mtx4x4unity_MatrixVP[4];
uniform 	vec4 hlslcc_mtx4x4unity_MatrixInvVP[4];
uniform 	vec4 _CameraDepthTexture_TexelSize;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
UNITY_BINDING(0) uniform UnityPerMaterial {
#endif
	UNITY_UNIFORM vec4                Color_36218622185947c6a5ae36366d8e21d8;
	UNITY_UNIFORM vec4                Color_93e06cd551a5449091bcde90b46765a0;
	UNITY_UNIFORM float                Vector1_6f56a0970372485390c6587863c2374e;
	UNITY_UNIFORM float                Vector1_6c82dffdd68049bcb019d3a9c64c92a0;
	UNITY_UNIFORM float Xhlslcc_UnusedXVector1_6269b1025b26473ca8bc61634f34b537;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXTexture2D_6d0f902902b04ba687ee00a51db7ba6d_TexelSize;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXTexture2D_786b67b3efe14204b2f06f9afb9d8cf1_TexelSize;
	UNITY_UNIFORM float Xhlslcc_UnusedXVector1_687f54e8c371429f86b9eaab0e7dfe3e;
	UNITY_UNIFORM vec2 Xhlslcc_UnusedXVector2_4351ac2be1d74054986ec5378db9d578;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXTexture2D_28de85506601443d82b6148f21ccc69c_TexelSize;
	UNITY_UNIFORM float Xhlslcc_UnusedX_Normal_Rotation;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_ST;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_TexelSize;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_MipInfo;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_StreamInfo;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
UNITY_LOCATION(0) uniform highp sampler2D _CameraDepthTexture;
in highp  vec3 vs_INTERP0;
layout(location = 0) out mediump vec4 SV_TARGET0;
vec4 u_xlat0;
bool u_xlatb0;
vec4 u_xlat1;
vec4 u_xlat2;
float u_xlat3;
float u_xlat9;
bool u_xlatb9;
void main()
{
    u_xlat0 = vs_INTERP0.yyyy * hlslcc_mtx4x4unity_MatrixVP[1];
    u_xlat0 = hlslcc_mtx4x4unity_MatrixVP[0] * vs_INTERP0.xxxx + u_xlat0;
    u_xlat0 = hlslcc_mtx4x4unity_MatrixVP[2] * vs_INTERP0.zzzz + u_xlat0;
    u_xlat0 = u_xlat0 + hlslcc_mtx4x4unity_MatrixVP[3];
    u_xlat1.xz = u_xlat0.xw * vec2(0.5, 0.5);
    u_xlat0.x = u_xlat0.y * _ProjectionParams.x;
    u_xlat1.w = u_xlat0.x * 0.5;
    u_xlat0.xy = u_xlat1.zz + u_xlat1.xw;
    u_xlatb9 = unity_OrthoParams.w==1.0;
    if(u_xlatb9){
        u_xlat1.xy = (-_CameraDepthTexture_TexelSize.xy) * vec2(0.5, 0.5) + vec2(1.0, 1.0);
        u_xlat1.xy = min(u_xlat0.xy, u_xlat1.xy);
        u_xlat1.xy = u_xlat1.xy * _RTHandleScale.xy;
        u_xlat9 = texture(_CameraDepthTexture, u_xlat1.xy, _GlobalMipBias.x).x;
        u_xlat1.xy = u_xlat0.xy * vec2(2.0, 2.0) + vec2(-1.0, -1.0);
        u_xlat2 = u_xlat1.yyyy * hlslcc_mtx4x4unity_MatrixInvVP[1];
        u_xlat1 = hlslcc_mtx4x4unity_MatrixInvVP[0] * u_xlat1.xxxx + u_xlat2;
        u_xlat1 = hlslcc_mtx4x4unity_MatrixInvVP[2] * vec4(u_xlat9) + u_xlat1;
        u_xlat1 = u_xlat1 + hlslcc_mtx4x4unity_MatrixInvVP[3];
        u_xlat1.xyz = u_xlat1.xyz / u_xlat1.www;
        u_xlat9 = u_xlat1.y * hlslcc_mtx4x4unity_MatrixV[1].z;
        u_xlat9 = hlslcc_mtx4x4unity_MatrixV[0].z * u_xlat1.x + u_xlat9;
        u_xlat9 = hlslcc_mtx4x4unity_MatrixV[2].z * u_xlat1.z + u_xlat9;
        u_xlat9 = u_xlat9 + hlslcc_mtx4x4unity_MatrixV[3].z;
        u_xlat9 = abs(u_xlat9);
    } else {
        u_xlat1.xy = (-_CameraDepthTexture_TexelSize.xy) * vec2(0.5, 0.5) + vec2(1.0, 1.0);
        u_xlat0.xy = min(u_xlat0.xy, u_xlat1.xy);
        u_xlat0.xy = u_xlat0.xy * _RTHandleScale.xy;
        u_xlat0.x = texture(_CameraDepthTexture, u_xlat0.xy, _GlobalMipBias.x).x;
        u_xlat0.x = _ZBufferParams.z * u_xlat0.x + _ZBufferParams.w;
        u_xlat9 = float(1.0) / u_xlat0.x;
    }
    u_xlat0.x = u_xlat0.z + Vector1_6f56a0970372485390c6587863c2374e;
    u_xlat0.x = u_xlat9 * unity_OrthoParams.y + (-u_xlat0.x);
    u_xlat0.x = u_xlat0.x * Vector1_6c82dffdd68049bcb019d3a9c64c92a0;
    u_xlat0.x = clamp(u_xlat0.x, 0.0, 1.0);
    u_xlat3 = Color_36218622185947c6a5ae36366d8e21d8.w + (-Color_93e06cd551a5449091bcde90b46765a0.w);
    u_xlat0.x = u_xlat0.x * u_xlat3 + Color_93e06cd551a5449091bcde90b46765a0.w;
    u_xlatb0 = u_xlat0.x<0.0;
    if(u_xlatb0){discard;}
    SV_TARGET0 = vec4(0.0, 0.0, 0.0, 0.0);
    return;
}

#endif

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
	UNITY_UNIFORM mediump vec4                unity_WorldTransformParams;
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
out highp vec4 vs_INTERP5;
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
uniform 	vec2 _GlobalMipBias;
uniform 	float _AlphaToMaskAvailable;
uniform 	vec4 _MainLightPosition;
uniform 	mediump vec4 _MainLightColor;
uniform 	vec4 _TimeParameters;
uniform 	vec3 _WorldSpaceCameraPos;
uniform 	vec4 _ProjectionParams;
uniform 	vec4 _ZBufferParams;
uniform 	vec4 unity_OrthoParams;
uniform 	vec4 _RTHandleScale;
uniform 	vec4 hlslcc_mtx4x4unity_MatrixV[4];
uniform 	vec4 hlslcc_mtx4x4unity_MatrixVP[4];
uniform 	vec4 hlslcc_mtx4x4unity_MatrixInvVP[4];
uniform 	vec4 _CameraDepthTexture_TexelSize;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
UNITY_BINDING(0) uniform UnityPerDraw {
#endif
	UNITY_UNIFORM vec4                hlslcc_mtx4x4unity_ObjectToWorld[4];
	UNITY_UNIFORM vec4                hlslcc_mtx4x4unity_WorldToObject[4];
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_LODFade;
	UNITY_UNIFORM mediump vec4                unity_WorldTransformParams;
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
	UNITY_UNIFORM vec4                Color_36218622185947c6a5ae36366d8e21d8;
	UNITY_UNIFORM vec4                Color_93e06cd551a5449091bcde90b46765a0;
	UNITY_UNIFORM float                Vector1_6f56a0970372485390c6587863c2374e;
	UNITY_UNIFORM float                Vector1_6c82dffdd68049bcb019d3a9c64c92a0;
	UNITY_UNIFORM float                Vector1_6269b1025b26473ca8bc61634f34b537;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXTexture2D_6d0f902902b04ba687ee00a51db7ba6d_TexelSize;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXTexture2D_786b67b3efe14204b2f06f9afb9d8cf1_TexelSize;
	UNITY_UNIFORM float                Vector1_687f54e8c371429f86b9eaab0e7dfe3e;
	UNITY_UNIFORM vec2                Vector2_4351ac2be1d74054986ec5378db9d578;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXTexture2D_28de85506601443d82b6148f21ccc69c_TexelSize;
	UNITY_UNIFORM float                _Normal_Rotation;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_ST;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_TexelSize;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_MipInfo;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_StreamInfo;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
UNITY_LOCATION(0) uniform mediump samplerCube unity_SpecCube0;
UNITY_LOCATION(1) uniform highp sampler2D _CameraDepthTexture;
UNITY_LOCATION(2) uniform mediump sampler2D Texture2D_6d0f902902b04ba687ee00a51db7ba6d;
UNITY_LOCATION(3) uniform mediump sampler2D Texture2D_786b67b3efe14204b2f06f9afb9d8cf1;
in highp  vec3 vs_INTERP2;
in highp  vec4 vs_INTERP5;
in highp  vec4 vs_INTERP6;
in highp  vec3 vs_INTERP8;
in highp  vec3 vs_INTERP9;
layout(location = 0) out mediump vec4 SV_Target0;
vec4 u_xlat0;
bool u_xlatb0;
vec4 u_xlat1;
mediump vec4 u_xlat16_1;
bvec2 u_xlatb1;
vec4 u_xlat2;
vec4 u_xlat3;
mediump vec4 u_xlat16_3;
vec3 u_xlat4;
vec3 u_xlat5;
mediump vec3 u_xlat16_6;
mediump vec3 u_xlat16_7;
mediump float u_xlat16_8;
mediump vec3 u_xlat16_9;
mediump vec2 u_xlat16_10;
vec3 u_xlat11;
mediump vec3 u_xlat16_11;
bvec2 u_xlatb11;
mediump float u_xlat16_19;
mediump float u_xlat16_30;
float u_xlat33;
mediump float u_xlat16_39;
mediump float u_xlat16_40;
mediump float u_xlat16_41;
mediump float u_xlat16_42;
void main()
{
    u_xlat0 = vs_INTERP8.yyyy * hlslcc_mtx4x4unity_MatrixVP[1];
    u_xlat0 = hlslcc_mtx4x4unity_MatrixVP[0] * vs_INTERP8.xxxx + u_xlat0;
    u_xlat0 = hlslcc_mtx4x4unity_MatrixVP[2] * vs_INTERP8.zzzz + u_xlat0;
    u_xlat0 = u_xlat0 + hlslcc_mtx4x4unity_MatrixVP[3];
    u_xlat1.xz = u_xlat0.xw * vec2(0.5, 0.5);
    u_xlat0.x = u_xlat0.y * _ProjectionParams.x;
    u_xlat1.w = u_xlat0.x * 0.5;
    u_xlat0.xy = u_xlat1.zz + u_xlat1.xw;
    u_xlatb1.xy = equal(unity_OrthoParams.wwww, vec4(1.0, 0.0, 0.0, 0.0)).xy;
    if(u_xlatb1.x){
        u_xlat1.xz = (-_CameraDepthTexture_TexelSize.xy) * vec2(0.5, 0.5) + vec2(1.0, 1.0);
        u_xlat1.xz = min(u_xlat0.xy, u_xlat1.xz);
        u_xlat1.xz = u_xlat1.xz * _RTHandleScale.xy;
        u_xlat33 = texture(_CameraDepthTexture, u_xlat1.xz, _GlobalMipBias.x).x;
        u_xlat1.xz = u_xlat0.xy * vec2(2.0, 2.0) + vec2(-1.0, -1.0);
        u_xlat2 = u_xlat1.zzzz * hlslcc_mtx4x4unity_MatrixInvVP[1];
        u_xlat2 = hlslcc_mtx4x4unity_MatrixInvVP[0] * u_xlat1.xxxx + u_xlat2;
        u_xlat2 = hlslcc_mtx4x4unity_MatrixInvVP[2] * vec4(u_xlat33) + u_xlat2;
        u_xlat2 = u_xlat2 + hlslcc_mtx4x4unity_MatrixInvVP[3];
        u_xlat1.xzw = u_xlat2.xyz / u_xlat2.www;
        u_xlat33 = u_xlat1.z * hlslcc_mtx4x4unity_MatrixV[1].z;
        u_xlat33 = hlslcc_mtx4x4unity_MatrixV[0].z * u_xlat1.x + u_xlat33;
        u_xlat33 = hlslcc_mtx4x4unity_MatrixV[2].z * u_xlat1.w + u_xlat33;
        u_xlat33 = u_xlat33 + hlslcc_mtx4x4unity_MatrixV[3].z;
        u_xlat33 = abs(u_xlat33);
    } else {
        u_xlat1.xz = (-_CameraDepthTexture_TexelSize.xy) * vec2(0.5, 0.5) + vec2(1.0, 1.0);
        u_xlat0.xy = min(u_xlat0.xy, u_xlat1.xz);
        u_xlat0.xy = u_xlat0.xy * _RTHandleScale.xy;
        u_xlat0.x = texture(_CameraDepthTexture, u_xlat0.xy, _GlobalMipBias.x).x;
        u_xlat0.x = _ZBufferParams.z * u_xlat0.x + _ZBufferParams.w;
        u_xlat33 = float(1.0) / u_xlat0.x;
    }
    u_xlat0.x = u_xlat0.z + Vector1_6f56a0970372485390c6587863c2374e;
    u_xlat0.x = u_xlat33 * unity_OrthoParams.y + (-u_xlat0.x);
    u_xlat0.x = u_xlat0.x * Vector1_6c82dffdd68049bcb019d3a9c64c92a0;
    u_xlat0.x = clamp(u_xlat0.x, 0.0, 1.0);
    u_xlat2 = Color_36218622185947c6a5ae36366d8e21d8 + (-Color_93e06cd551a5449091bcde90b46765a0);
    u_xlat2 = u_xlat0.xxxx * u_xlat2.wxyz + Color_93e06cd551a5449091bcde90b46765a0.wxyz;
    u_xlat3 = _TimeParameters.xxxx * vec4(0.00999999978, 0.00999999978, -0.0199999996, -0.0199999996);
    u_xlat3 = vs_INTERP6.xyxy * vec4(Vector2_4351ac2be1d74054986ec5378db9d578.x, Vector2_4351ac2be1d74054986ec5378db9d578.y, Vector2_4351ac2be1d74054986ec5378db9d578.x, Vector2_4351ac2be1d74054986ec5378db9d578.y) + u_xlat3;
    u_xlat11.x = _Normal_Rotation * 0.0174532924;
    u_xlat3 = u_xlat3 + vec4(-0.5, -0.5, -0.5, -0.5);
    u_xlat1.x = sin(u_xlat11.x);
    u_xlat4.x = cos(u_xlat11.x);
    u_xlat5.x = (-u_xlat1.x);
    u_xlat5.y = u_xlat4.x;
    u_xlat4.y = dot(u_xlat3.xy, u_xlat5.xy);
    u_xlat5.z = u_xlat1.x;
    u_xlat4.x = dot(u_xlat3.xy, u_xlat5.yz);
    u_xlat11.xy = u_xlat4.xy + vec2(0.5, 0.5);
    u_xlat16_11.xyz = texture(Texture2D_6d0f902902b04ba687ee00a51db7ba6d, u_xlat11.xy, _GlobalMipBias.x).xyz;
    u_xlat3.y = dot(u_xlat3.zw, u_xlat5.xy);
    u_xlat3.x = dot(u_xlat3.zw, u_xlat5.yz);
    u_xlat1.xz = u_xlat3.xy + vec2(0.5, 0.5);
    u_xlat16_1.xzw = texture(Texture2D_786b67b3efe14204b2f06f9afb9d8cf1, u_xlat1.xz, _GlobalMipBias.x).xyz;
    u_xlat11.xyz = u_xlat16_11.xyz + u_xlat16_1.xzw;
    u_xlat0.x = u_xlat0.x * Vector1_687f54e8c371429f86b9eaab0e7dfe3e;
    u_xlat3.xy = u_xlat0.xx * u_xlat11.xy;
    u_xlat0.x = u_xlat0.x;
    u_xlat0.x = clamp(u_xlat0.x, 0.0, 1.0);
    u_xlat11.x = u_xlat11.z + -1.0;
    u_xlat3.z = u_xlat0.x * u_xlat11.x + 1.0;
    u_xlatb0 = _AlphaToMaskAvailable!=0.0;
    u_xlatb11.x = u_xlat2.x<0.0;
    if(u_xlatb11.x){discard;}
    u_xlatb11.x = 0.0<vs_INTERP5.w;
    u_xlatb11.y = unity_WorldTransformParams.w>=0.0;
    u_xlat11.x = (u_xlatb11.x) ? float(1.0) : float(-1.0);
    u_xlat11.y = (u_xlatb11.y) ? float(1.0) : float(-1.0);
    u_xlat16_6.x = u_xlat11.y * u_xlat11.x;
    u_xlat11.xyz = vs_INTERP5.yzx * vs_INTERP9.zxy;
    u_xlat11.xyz = vs_INTERP9.yzx * vs_INTERP5.zxy + (-u_xlat11.xyz);
    u_xlat11.xyz = u_xlat11.xzy * u_xlat16_6.xxx;
    u_xlat4.x = vs_INTERP5.x;
    u_xlat4.y = u_xlat11.x;
    u_xlat4.z = vs_INTERP9.x;
    u_xlat4.x = dot(u_xlat3.xyz, u_xlat4.xyz);
    u_xlat5.x = vs_INTERP5.y;
    u_xlat5.y = u_xlat11.z;
    u_xlat5.z = vs_INTERP9.y;
    u_xlat4.y = dot(u_xlat3.xyz, u_xlat5.xyz);
    u_xlat11.x = vs_INTERP5.z;
    u_xlat11.z = vs_INTERP9.z;
    u_xlat4.z = dot(u_xlat3.xyz, u_xlat11.xyz);
    u_xlat11.x = dot(u_xlat4.xyz, u_xlat4.xyz);
    u_xlat11.x = inversesqrt(u_xlat11.x);
    u_xlat11.xyz = u_xlat11.xxx * u_xlat4.xyz;
    u_xlat1.xzw = (-vs_INTERP8.xyz) + _WorldSpaceCameraPos.xyz;
    u_xlat3.x = dot(u_xlat1.xzw, u_xlat1.xzw);
    u_xlat3.x = inversesqrt(u_xlat3.x);
    u_xlat1.xzw = u_xlat1.xzw * u_xlat3.xxx;
    u_xlat3.x = hlslcc_mtx4x4unity_MatrixV[0].z;
    u_xlat3.y = hlslcc_mtx4x4unity_MatrixV[1].z;
    u_xlat3.z = hlslcc_mtx4x4unity_MatrixV[2].z;
    u_xlat16_6.xyz = (u_xlatb1.y) ? u_xlat1.xzw : u_xlat3.xyz;
    u_xlat1.x = Vector1_6269b1025b26473ca8bc61634f34b537;
    u_xlat1.x = clamp(u_xlat1.x, 0.0, 1.0);
    u_xlat2.x = u_xlat2.x;
    u_xlat2.x = clamp(u_xlat2.x, 0.0, 1.0);
    u_xlat16_3.w = (u_xlatb0) ? 1.0 : u_xlat2.x;
    u_xlat16_7.xyz = u_xlat2.yzw * vec3(0.959999979, 0.959999979, 0.959999979);
    u_xlat16_39 = (-u_xlat1.x) + 1.0;
    u_xlat16_40 = u_xlat16_39 * u_xlat16_39;
    u_xlat16_40 = max(u_xlat16_40, 0.0078125);
    u_xlat16_8 = u_xlat16_40 * u_xlat16_40;
    u_xlat16_19 = u_xlat1.x + 0.0400000215;
    u_xlat16_19 = min(u_xlat16_19, 1.0);
    u_xlat16_30 = u_xlat16_40 * 4.0 + 2.0;
    u_xlat16_41 = dot((-u_xlat16_6.xyz), u_xlat11.xyz);
    u_xlat16_41 = u_xlat16_41 + u_xlat16_41;
    u_xlat16_9.xyz = u_xlat11.xyz * (-vec3(u_xlat16_41)) + (-u_xlat16_6.xyz);
    u_xlat16_41 = dot(u_xlat11.xyz, u_xlat16_6.xyz);
    u_xlat16_41 = clamp(u_xlat16_41, 0.0, 1.0);
    u_xlat16_41 = (-u_xlat16_41) + 1.0;
    u_xlat16_41 = u_xlat16_41 * u_xlat16_41;
    u_xlat16_41 = u_xlat16_41 * u_xlat16_41;
    u_xlat16_42 = (-u_xlat16_39) * 0.699999988 + 1.70000005;
    u_xlat16_39 = u_xlat16_39 * u_xlat16_42;
    u_xlat16_39 = u_xlat16_39 * 6.0;
    u_xlat16_1 = textureLod(unity_SpecCube0, u_xlat16_9.xyz, u_xlat16_39);
    u_xlat16_39 = u_xlat16_1.w + -1.0;
    u_xlat16_39 = unity_SpecCube0_HDR.w * u_xlat16_39 + 1.0;
    u_xlat16_39 = max(u_xlat16_39, 0.0);
    u_xlat16_39 = log2(u_xlat16_39);
    u_xlat16_39 = u_xlat16_39 * unity_SpecCube0_HDR.y;
    u_xlat16_39 = exp2(u_xlat16_39);
    u_xlat16_39 = u_xlat16_39 * unity_SpecCube0_HDR.x;
    u_xlat16_9.xyz = u_xlat16_1.xyz * vec3(u_xlat16_39);
    u_xlat16_10.xy = vec2(u_xlat16_40) * vec2(u_xlat16_40) + vec2(-1.0, 1.0);
    u_xlat16_39 = float(1.0) / u_xlat16_10.y;
    u_xlat16_40 = u_xlat16_19 + -0.0399999991;
    u_xlat16_40 = u_xlat16_41 * u_xlat16_40 + 0.0399999991;
    u_xlat0.x = u_xlat16_39 * u_xlat16_40;
    u_xlat16_9.xyz = u_xlat0.xxx * u_xlat16_9.xyz;
    u_xlat16_9.xyz = vs_INTERP2.xyz * u_xlat16_7.xyz + u_xlat16_9.xyz;
    u_xlat16_39 = dot(u_xlat11.xyz, _MainLightPosition.xyz);
    u_xlat16_39 = clamp(u_xlat16_39, 0.0, 1.0);
    u_xlat0.x = u_xlat16_39 * unity_LightData.z;
    u_xlat1.xyz = u_xlat0.xxx * _MainLightColor.xyz;
    u_xlat2.xyz = u_xlat16_6.xyz + _MainLightPosition.xyz;
    u_xlat0.x = dot(u_xlat2.xyz, u_xlat2.xyz);
    u_xlat0.x = max(u_xlat0.x, 1.17549435e-38);
    u_xlat0.x = inversesqrt(u_xlat0.x);
    u_xlat2.xyz = u_xlat0.xxx * u_xlat2.xyz;
    u_xlat0.x = dot(u_xlat11.xyz, u_xlat2.xyz);
    u_xlat0.x = clamp(u_xlat0.x, 0.0, 1.0);
    u_xlat11.x = dot(_MainLightPosition.xyz, u_xlat2.xyz);
    u_xlat11.x = clamp(u_xlat11.x, 0.0, 1.0);
    u_xlat0.x = u_xlat0.x * u_xlat0.x;
    u_xlat0.x = u_xlat0.x * u_xlat16_10.x + 1.00001001;
    u_xlat16_6.x = u_xlat11.x * u_xlat11.x;
    u_xlat0.x = u_xlat0.x * u_xlat0.x;
    u_xlat11.x = max(u_xlat16_6.x, 0.100000001);
    u_xlat0.x = u_xlat11.x * u_xlat0.x;
    u_xlat0.x = u_xlat16_30 * u_xlat0.x;
    u_xlat0.x = u_xlat16_8 / u_xlat0.x;
    u_xlat16_6.x = u_xlat0.x + -6.10351562e-05;
    u_xlat16_6.x = max(u_xlat16_6.x, 0.0);
    u_xlat16_6.x = min(u_xlat16_6.x, 1000.0);
    u_xlat16_6.xyz = u_xlat16_6.xxx * vec3(0.0399999991, 0.0399999991, 0.0399999991) + u_xlat16_7.xyz;
    u_xlat16_3.xyz = u_xlat16_6.xyz * u_xlat1.xyz + u_xlat16_9.xyz;
    SV_Target0 = min(u_xlat16_3, vec4(65504.0, 65504.0, 65504.0, 65504.0));
    return;
}

#endif

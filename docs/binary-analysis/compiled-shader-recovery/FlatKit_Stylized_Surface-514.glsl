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
uniform 	vec3 _WorldSpaceCameraPos;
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
	UNITY_UNIFORM vec4                _BaseMap_ST;
	UNITY_UNIFORM vec4                _DetailMap_ST;
	UNITY_UNIFORM mediump vec4                _BaseColor;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_Cutoff;
	UNITY_UNIFORM mediump float                _Surface;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_EmissionColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_UnityShadowColor;
	UNITY_UNIFORM mediump vec4                _ColorDim;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_FlatSpecularColor;
	UNITY_UNIFORM float Xhlslcc_UnusedX_FlatSpecularSize;
	UNITY_UNIFORM float Xhlslcc_UnusedX_FlatSpecularEdgeSmoothness;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_FlatRimColor;
	UNITY_UNIFORM float Xhlslcc_UnusedX_FlatRimSize;
	UNITY_UNIFORM float Xhlslcc_UnusedX_FlatRimEdgeSmoothness;
	UNITY_UNIFORM float Xhlslcc_UnusedX_FlatRimLightAlign;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_ColorDimSteps;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_ColorDimCurve;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_ColorDimExtra;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_SelfShadingSizeExtra;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_ShadowEdgeSizeExtra;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_FlatnessExtra;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_ColorGradient;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_GradientCenterX;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_GradientCenterY;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_GradientSize;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_GradientAngle;
	UNITY_UNIFORM mediump float                _TextureImpact;
	UNITY_UNIFORM mediump float                _SelfShadingSize;
	UNITY_UNIFORM mediump float                _ShadowEdgeSize;
	UNITY_UNIFORM mediump float                _LightContribution;
	UNITY_UNIFORM mediump float                _LightFalloffSize;
	UNITY_UNIFORM mediump float                _Flatness;
	UNITY_UNIFORM mediump float                _UnityShadowPower;
	UNITY_UNIFORM mediump float                _UnityShadowSharpness;
	UNITY_UNIFORM mediump float                _OverrideLightmapDir;
	UNITY_UNIFORM mediump vec3                _LightmapDirection;
	UNITY_UNIFORM mediump float                _DetailMapImpact;
	UNITY_UNIFORM mediump vec4                _DetailMapColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_OutlineColor;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OutlineWidth;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OutlineScale;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OutlineDepthOffset;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_CameraDistanceImpact;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
in highp vec4 in_POSITION0;
in highp vec3 in_NORMAL0;
in highp vec4 in_TANGENT0;
in highp vec2 in_TEXCOORD0;
out highp vec2 vs_TEXCOORD0;
mediump float vs_TEXCOORD5;
out highp vec3 vs_TEXCOORD1;
out highp vec4 vs_TEXCOORD2;
out highp vec4 vs_TEXCOORD3;
out highp vec4 vs_TEXCOORD4;
out mediump vec3 vs_TEXCOORD7;
vec4 u_xlat0;
vec4 u_xlat1;
mediump vec4 u_xlat16_1;
vec4 u_xlat2;
vec3 u_xlat3;
mediump vec3 u_xlat16_4;
mediump vec3 u_xlat16_5;
float u_xlat18;
bool u_xlatb18;
void main()
{
    vs_TEXCOORD0.xy = in_TEXCOORD0.xy * _BaseMap_ST.xy + _BaseMap_ST.zw;
    u_xlat0.xyz = in_POSITION0.yyy * hlslcc_mtx4x4unity_ObjectToWorld[1].xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[0].xyz * in_POSITION0.xxx + u_xlat0.xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[2].xyz * in_POSITION0.zzz + u_xlat0.xyz;
    u_xlat0.xyz = u_xlat0.xyz + hlslcc_mtx4x4unity_ObjectToWorld[3].xyz;
    vs_TEXCOORD1.xyz = u_xlat0.xyz;
    u_xlat1.xyz = (-u_xlat0.xyz) + _WorldSpaceCameraPos.xyz;
    vs_TEXCOORD2.w = u_xlat1.x;
    u_xlat2.x = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[0].xyz);
    u_xlat2.y = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[1].xyz);
    u_xlat2.z = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[2].xyz);
    u_xlat18 = dot(u_xlat2.xyz, u_xlat2.xyz);
    u_xlat18 = max(u_xlat18, 1.17549435e-38);
    u_xlat18 = inversesqrt(u_xlat18);
    u_xlat2 = vec4(u_xlat18) * u_xlat2.xyzz;
    vs_TEXCOORD2.xyz = u_xlat2.xyz;
    u_xlat3.xyz = in_TANGENT0.yyy * hlslcc_mtx4x4unity_ObjectToWorld[1].xyz;
    u_xlat3.xyz = hlslcc_mtx4x4unity_ObjectToWorld[0].xyz * in_TANGENT0.xxx + u_xlat3.xyz;
    u_xlat3.xyz = hlslcc_mtx4x4unity_ObjectToWorld[2].xyz * in_TANGENT0.zzz + u_xlat3.xyz;
    u_xlat18 = dot(u_xlat3.xyz, u_xlat3.xyz);
    u_xlat18 = max(u_xlat18, 1.17549435e-38);
    u_xlat18 = inversesqrt(u_xlat18);
    u_xlat3.xyz = vec3(u_xlat18) * u_xlat3.xyz;
    vs_TEXCOORD3.xyz = u_xlat3.xyz;
    vs_TEXCOORD3.w = u_xlat1.y;
    vs_TEXCOORD4.w = u_xlat1.z;
    u_xlat1.xyz = u_xlat2.zxy * u_xlat3.yzx;
    u_xlat1.xyz = u_xlat2.yzx * u_xlat3.zxy + (-u_xlat1.xyz);
    u_xlatb18 = unity_WorldTransformParams.w>=0.0;
    u_xlat18 = (u_xlatb18) ? 1.0 : -1.0;
    u_xlat16_4.x = u_xlat18 * in_TANGENT0.w;
    u_xlat16_4.xyz = u_xlat1.xyz * u_xlat16_4.xxx;
    vs_TEXCOORD4.xyz = u_xlat16_4.xyz;
    vs_TEXCOORD5 = 0.0;
    u_xlat16_4.x = u_xlat2.y * u_xlat2.y;
    u_xlat16_4.x = u_xlat2.x * u_xlat2.x + (-u_xlat16_4.x);
    u_xlat16_1 = u_xlat2.yzwx * u_xlat2.xywz;
    u_xlat16_5.x = dot(unity_SHBr, u_xlat16_1);
    u_xlat16_5.y = dot(unity_SHBg, u_xlat16_1);
    u_xlat16_5.z = dot(unity_SHBb, u_xlat16_1);
    u_xlat16_4.xyz = unity_SHC.xyz * u_xlat16_4.xxx + u_xlat16_5.xyz;
    u_xlat2.w = 1.0;
    u_xlat16_5.x = dot(unity_SHAr, u_xlat2);
    u_xlat16_5.y = dot(unity_SHAg, u_xlat2);
    u_xlat16_5.z = dot(unity_SHAb, u_xlat2);
    vs_TEXCOORD7.xyz = u_xlat16_4.xyz + u_xlat16_5.xyz;
    u_xlat1 = u_xlat0.yyyy * hlslcc_mtx4x4unity_MatrixVP[1];
    u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[0] * u_xlat0.xxxx + u_xlat1;
    u_xlat0 = hlslcc_mtx4x4unity_MatrixVP[2] * u_xlat0.zzzz + u_xlat1;
    gl_Position = u_xlat0 + hlslcc_mtx4x4unity_MatrixVP[3];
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
uniform 	mediump vec4 _GlossyEnvironmentColor;
uniform 	vec2 _GlobalMipBias;
uniform 	vec4 _MainLightPosition;
uniform 	mediump vec4 _MainLightColor;
uniform 	vec3 _WorldSpaceCameraPos;
uniform 	vec4 hlslcc_mtx4x4_MainLightWorldToShadow[20];
uniform 	vec4 _CascadeShadowSplitSpheres0;
uniform 	vec4 _CascadeShadowSplitSpheres1;
uniform 	vec4 _CascadeShadowSplitSpheres2;
uniform 	vec4 _CascadeShadowSplitSpheres3;
uniform 	vec4 _CascadeShadowSplitSphereRadii;
uniform 	vec4 _MainLightShadowOffset0;
uniform 	vec4 _MainLightShadowOffset1;
uniform 	vec4 _MainLightShadowParams;
uniform 	vec4 _MainLightShadowmapSize;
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
	UNITY_UNIFORM vec4                _BaseMap_ST;
	UNITY_UNIFORM vec4                _DetailMap_ST;
	UNITY_UNIFORM mediump vec4                _BaseColor;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_Cutoff;
	UNITY_UNIFORM mediump float                _Surface;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_EmissionColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_UnityShadowColor;
	UNITY_UNIFORM mediump vec4                _ColorDim;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_FlatSpecularColor;
	UNITY_UNIFORM float Xhlslcc_UnusedX_FlatSpecularSize;
	UNITY_UNIFORM float Xhlslcc_UnusedX_FlatSpecularEdgeSmoothness;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_FlatRimColor;
	UNITY_UNIFORM float Xhlslcc_UnusedX_FlatRimSize;
	UNITY_UNIFORM float Xhlslcc_UnusedX_FlatRimEdgeSmoothness;
	UNITY_UNIFORM float Xhlslcc_UnusedX_FlatRimLightAlign;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_ColorDimSteps;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_ColorDimCurve;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_ColorDimExtra;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_SelfShadingSizeExtra;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_ShadowEdgeSizeExtra;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_FlatnessExtra;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_ColorGradient;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_GradientCenterX;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_GradientCenterY;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_GradientSize;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_GradientAngle;
	UNITY_UNIFORM mediump float                _TextureImpact;
	UNITY_UNIFORM mediump float                _SelfShadingSize;
	UNITY_UNIFORM mediump float                _ShadowEdgeSize;
	UNITY_UNIFORM mediump float                _LightContribution;
	UNITY_UNIFORM mediump float                _LightFalloffSize;
	UNITY_UNIFORM mediump float                _Flatness;
	UNITY_UNIFORM mediump float                _UnityShadowPower;
	UNITY_UNIFORM mediump float                _UnityShadowSharpness;
	UNITY_UNIFORM mediump float                _OverrideLightmapDir;
	UNITY_UNIFORM mediump vec3                _LightmapDirection;
	UNITY_UNIFORM mediump float                _DetailMapImpact;
	UNITY_UNIFORM mediump vec4                _DetailMapColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_OutlineColor;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OutlineWidth;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OutlineScale;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OutlineDepthOffset;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_CameraDistanceImpact;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
UNITY_LOCATION(0) uniform mediump sampler2D _DetailMap;
UNITY_LOCATION(1) uniform mediump sampler2D _BaseMap;
UNITY_LOCATION(2) uniform mediump sampler2D _BumpMap;
UNITY_LOCATION(3) uniform mediump sampler2D _MainLightShadowmapTexture;
UNITY_LOCATION(4) uniform mediump sampler2DShadow hlslcc_zcmp_MainLightShadowmapTexture;
in highp  vec2 vs_TEXCOORD0;
in highp  vec3 vs_TEXCOORD1;
in highp  vec4 vs_TEXCOORD2;
in highp  vec4 vs_TEXCOORD3;
in highp  vec4 vs_TEXCOORD4;
in mediump  vec3 vs_TEXCOORD7;
layout(location = 0) out mediump vec4 SV_Target0;
mediump vec4 u_xlat16_0;
mediump float u_xlat16_1;
vec3 u_xlat2;
mediump vec2 u_xlat16_2;
bool u_xlatb2;
vec4 u_xlat3;
mediump vec4 u_xlat16_3;
bvec4 u_xlatb3;
vec4 u_xlat4;
mediump vec4 u_xlat16_4;
vec3 u_xlat5;
mediump vec3 u_xlat16_5;
bool u_xlatb5;
vec3 u_xlat6;
mediump float u_xlat16_6;
vec4 u_xlat7;
mediump vec4 u_xlat16_7;
float u_xlat8;
mediump vec3 u_xlat16_8;
vec4 u_xlat9;
mediump vec4 u_xlat16_9;
vec4 u_xlat10;
mediump vec4 u_xlat16_10;
vec4 u_xlat11;
mediump vec2 u_xlat16_11;
vec4 u_xlat12;
vec4 u_xlat13;
vec4 u_xlat14;
vec4 u_xlat15;
mediump vec2 u_xlat16_15;
vec4 u_xlat16;
mediump vec2 u_xlat16_16;
vec2 u_xlat17;
mediump vec3 u_xlat16_18;
mediump vec3 u_xlat16_20;
mediump vec3 u_xlat16_27;
mediump vec3 u_xlat16_37;
vec2 u_xlat44;
mediump vec2 u_xlat16_47;
mediump vec2 u_xlat16_48;
mediump vec2 u_xlat16_49;
vec2 u_xlat51;
mediump vec2 u_xlat16_53;
vec2 u_xlat55;
mediump float u_xlat16_56;
float u_xlat57;
uint u_xlatu57;
float u_xlat59;
mediump float u_xlat16_59;
int u_xlati59;
bool u_xlatb59;
float u_xlat62;
mediump float u_xlat16_62;
mediump float u_xlat16_65;
void main()
{
    u_xlat16_0 = texture(_BaseMap, vs_TEXCOORD0.xy, _GlobalMipBias.x);
    u_xlat16_1 = u_xlat16_0.w * _BaseColor.w;
    u_xlat16_2.xy = texture(_BumpMap, vs_TEXCOORD0.xy, _GlobalMipBias.x).yw;
    u_xlat16_3.xy = u_xlat16_2.yx * vec2(2.0, 2.0) + vec2(-1.0, -1.0);
    u_xlat16_20.x = dot(u_xlat16_3.xy, u_xlat16_3.xy);
    u_xlat16_20.x = min(u_xlat16_20.x, 1.0);
    u_xlat16_20.x = (-u_xlat16_20.x) + 1.0;
    u_xlat16_20.x = sqrt(u_xlat16_20.x);
    u_xlat16_3.z = max(u_xlat16_20.x, 1.00000002e-16);
    u_xlat2.x = vs_TEXCOORD3.x;
    u_xlat2.y = vs_TEXCOORD4.x;
    u_xlat2.z = vs_TEXCOORD2.x;
    u_xlat2.x = dot(u_xlat16_3.xyz, u_xlat2.xyz);
    u_xlat4.x = vs_TEXCOORD3.y;
    u_xlat4.y = vs_TEXCOORD4.y;
    u_xlat4.z = vs_TEXCOORD2.y;
    u_xlat2.y = dot(u_xlat16_3.xyz, u_xlat4.xyz);
    u_xlat4.x = vs_TEXCOORD3.z;
    u_xlat4.y = vs_TEXCOORD4.z;
    u_xlat4.z = vs_TEXCOORD2.z;
    u_xlat2.z = dot(u_xlat16_3.xyz, u_xlat4.xyz);
    u_xlat57 = dot(u_xlat2.xyz, u_xlat2.xyz);
    u_xlat57 = inversesqrt(u_xlat57);
    u_xlat2.xyz = vec3(u_xlat57) * u_xlat2.xyz;
    u_xlat4.x = vs_TEXCOORD2.w;
    u_xlat4.y = vs_TEXCOORD3.w;
    u_xlat4.z = vs_TEXCOORD4.w;
    u_xlat16_20.x = dot(u_xlat4.xyz, u_xlat4.xyz);
    u_xlat16_20.x = max(u_xlat16_20.x, 6.10351562e-05);
    u_xlat16_20.x = inversesqrt(u_xlat16_20.x);
    u_xlat16_20.xyz = u_xlat16_20.xxx * u_xlat4.xyz;
    u_xlat4.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres0.xyz);
    u_xlat5.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres1.xyz);
    u_xlat6.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres2.xyz);
    u_xlat7.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres3.xyz);
    u_xlat3.x = dot(u_xlat4.xyz, u_xlat4.xyz);
    u_xlat3.y = dot(u_xlat5.xyz, u_xlat5.xyz);
    u_xlat3.z = dot(u_xlat6.xyz, u_xlat6.xyz);
    u_xlat3.w = dot(u_xlat7.xyz, u_xlat7.xyz);
    u_xlatb3 = lessThan(u_xlat3, _CascadeShadowSplitSphereRadii);
    u_xlat16_4.x = (u_xlatb3.x) ? float(1.0) : float(0.0);
    u_xlat16_4.y = (u_xlatb3.y) ? float(1.0) : float(0.0);
    u_xlat16_4.z = (u_xlatb3.z) ? float(1.0) : float(0.0);
    u_xlat16_4.w = (u_xlatb3.w) ? float(1.0) : float(0.0);
    u_xlat16_8.x = (u_xlatb3.x) ? float(-1.0) : float(-0.0);
    u_xlat16_8.y = (u_xlatb3.y) ? float(-1.0) : float(-0.0);
    u_xlat16_8.z = (u_xlatb3.z) ? float(-1.0) : float(-0.0);
    u_xlat16_8.xyz = u_xlat16_4.yzw + u_xlat16_8.xyz;
    u_xlat16_4.yzw = max(u_xlat16_8.xyz, vec3(0.0, 0.0, 0.0));
    u_xlat16_8.x = dot(u_xlat16_4, vec4(4.0, 3.0, 2.0, 1.0));
    u_xlat16_8.x = (-u_xlat16_8.x) + 4.0;
    u_xlatu57 = uint(u_xlat16_8.x);
    u_xlati59 = int(int(u_xlatu57) << (2 & int(0x1F)));
    u_xlat5.xyz = vs_TEXCOORD1.yyy * hlslcc_mtx4x4_MainLightWorldToShadow[(u_xlati59 + 1)].xyz;
    u_xlat5.xyz = hlslcc_mtx4x4_MainLightWorldToShadow[u_xlati59].xyz * vs_TEXCOORD1.xxx + u_xlat5.xyz;
    u_xlat5.xyz = hlslcc_mtx4x4_MainLightWorldToShadow[(u_xlati59 + 2)].xyz * vs_TEXCOORD1.zzz + u_xlat5.xyz;
    u_xlat5.xyz = u_xlat5.xyz + hlslcc_mtx4x4_MainLightWorldToShadow[(u_xlati59 + 3)].xyz;
    u_xlatb59 = 0.0<_MainLightShadowParams.y;
    if(u_xlatb59){
        u_xlatb59 = _MainLightShadowParams.y==1.0;
        if(u_xlatb59){
            u_xlat3 = u_xlat5.xyxy + _MainLightShadowOffset0;
            vec3 txVec0 = vec3(u_xlat3.xy,u_xlat5.z);
            u_xlat16_4.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec0, 0.0);
            vec3 txVec1 = vec3(u_xlat3.zw,u_xlat5.z);
            u_xlat16_4.y = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec1, 0.0);
            u_xlat3 = u_xlat5.xyxy + _MainLightShadowOffset1;
            vec3 txVec2 = vec3(u_xlat3.xy,u_xlat5.z);
            u_xlat16_4.z = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec2, 0.0);
            vec3 txVec3 = vec3(u_xlat3.zw,u_xlat5.z);
            u_xlat16_4.w = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec3, 0.0);
            u_xlat16_8.x = dot(u_xlat16_4, vec4(0.25, 0.25, 0.25, 0.25));
        } else {
            u_xlatb59 = _MainLightShadowParams.y==2.0;
            if(u_xlatb59){
                u_xlat6.xy = u_xlat5.xy * _MainLightShadowmapSize.zw + vec2(0.5, 0.5);
                u_xlat6.xy = floor(u_xlat6.xy);
                u_xlat44.xy = u_xlat5.xy * _MainLightShadowmapSize.zw + (-u_xlat6.xy);
                u_xlat16_3 = u_xlat44.xxyy + vec4(0.5, 1.0, 0.5, 1.0);
                u_xlat16_4 = u_xlat16_3.xxzz * u_xlat16_3.xxzz;
                u_xlat16_27.xy = u_xlat16_4.yw * vec2(0.0799999982, 0.0799999982);
                u_xlat16_9.xy = u_xlat16_4.xz * vec2(0.5, 0.5) + (-u_xlat44.xy);
                u_xlat16_47.xy = (-u_xlat44.xy) + vec2(1.0, 1.0);
                u_xlat16_10.xy = min(u_xlat44.xy, vec2(0.0, 0.0));
                u_xlat16_10.xy = (-u_xlat16_10.xy) * u_xlat16_10.xy + u_xlat16_47.xy;
                u_xlat16_48.xy = max(u_xlat44.xy, vec2(0.0, 0.0));
                u_xlat16_11.xy = (-u_xlat16_48.xy) * u_xlat16_48.xy + u_xlat16_3.yw;
                u_xlat16_49.xy = u_xlat16_10.xy + vec2(1.0, 1.0);
                u_xlat16_11.xy = u_xlat16_11.xy + vec2(1.0, 1.0);
                u_xlat16_4.xy = u_xlat16_9.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_7.xy = u_xlat16_47.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_9.xy = u_xlat16_49.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_10.xy = u_xlat16_11.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_11.xy = u_xlat16_3.yw * vec2(0.159999996, 0.159999996);
                u_xlat16_4.z = u_xlat16_9.x;
                u_xlat16_4.w = u_xlat16_11.x;
                u_xlat16_7.z = u_xlat16_10.x;
                u_xlat16_7.w = u_xlat16_27.x;
                u_xlat3 = u_xlat16_4.zwxz + u_xlat16_7.zwxz;
                u_xlat16_9.z = u_xlat16_4.y;
                u_xlat16_9.w = u_xlat16_11.y;
                u_xlat16_10.z = u_xlat16_7.y;
                u_xlat16_10.w = u_xlat16_27.y;
                u_xlat12.xyz = u_xlat16_9.zyw + u_xlat16_10.zyw;
                u_xlat13.xyz = u_xlat16_7.xzw / u_xlat3.zwy;
                u_xlat13.xyz = u_xlat13.xyz + vec3(-2.5, -0.5, 1.5);
                u_xlat14.xyz = u_xlat16_10.zyw / u_xlat12.xyz;
                u_xlat14.xyz = u_xlat14.xyz + vec3(-2.5, -0.5, 1.5);
                u_xlat4.xyz = u_xlat13.yxz * _MainLightShadowmapSize.xxx;
                u_xlat7.xyz = u_xlat14.xyz * _MainLightShadowmapSize.yyy;
                u_xlat4.w = u_xlat7.x;
                u_xlat9 = u_xlat6.xyxy * _MainLightShadowmapSize.xyxy + u_xlat4.ywxw;
                u_xlat44.xy = u_xlat6.xy * _MainLightShadowmapSize.xy + u_xlat4.zw;
                u_xlat7.w = u_xlat4.y;
                u_xlat4.yw = u_xlat7.yz;
                u_xlat10 = u_xlat6.xyxy * _MainLightShadowmapSize.xyxy + u_xlat4.xyzy;
                u_xlat7 = u_xlat6.xyxy * _MainLightShadowmapSize.xyxy + u_xlat7.wywz;
                u_xlat4 = u_xlat6.xyxy * _MainLightShadowmapSize.xyxy + u_xlat4.xwzw;
                u_xlat11 = u_xlat3.zwyz * u_xlat12.xxxy;
                u_xlat13 = u_xlat3 * u_xlat12.yyzz;
                u_xlat59 = u_xlat3.y * u_xlat12.z;
                vec3 txVec4 = vec3(u_xlat9.xy,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec4, 0.0);
                vec3 txVec5 = vec3(u_xlat9.zw,u_xlat5.z);
                u_xlat16_6 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec5, 0.0);
                u_xlat6.x = u_xlat16_6 * u_xlat11.y;
                u_xlat62 = u_xlat11.x * u_xlat16_62 + u_xlat6.x;
                vec3 txVec6 = vec3(u_xlat44.xy,u_xlat5.z);
                u_xlat16_6 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec6, 0.0);
                u_xlat62 = u_xlat11.z * u_xlat16_6 + u_xlat62;
                vec3 txVec7 = vec3(u_xlat7.xy,u_xlat5.z);
                u_xlat16_6 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec7, 0.0);
                u_xlat62 = u_xlat11.w * u_xlat16_6 + u_xlat62;
                vec3 txVec8 = vec3(u_xlat10.xy,u_xlat5.z);
                u_xlat16_6 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec8, 0.0);
                u_xlat62 = u_xlat13.x * u_xlat16_6 + u_xlat62;
                vec3 txVec9 = vec3(u_xlat10.zw,u_xlat5.z);
                u_xlat16_6 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec9, 0.0);
                u_xlat62 = u_xlat13.y * u_xlat16_6 + u_xlat62;
                vec3 txVec10 = vec3(u_xlat7.zw,u_xlat5.z);
                u_xlat16_6 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec10, 0.0);
                u_xlat62 = u_xlat13.z * u_xlat16_6 + u_xlat62;
                vec3 txVec11 = vec3(u_xlat4.xy,u_xlat5.z);
                u_xlat16_6 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec11, 0.0);
                u_xlat62 = u_xlat13.w * u_xlat16_6 + u_xlat62;
                vec3 txVec12 = vec3(u_xlat4.zw,u_xlat5.z);
                u_xlat16_6 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec12, 0.0);
                u_xlat8 = u_xlat59 * u_xlat16_6 + u_xlat62;
                u_xlat16_8.x = u_xlat8;
            } else {
                u_xlat6.xy = u_xlat5.xy * _MainLightShadowmapSize.zw + vec2(0.5, 0.5);
                u_xlat6.xy = floor(u_xlat6.xy);
                u_xlat44.xy = u_xlat5.xy * _MainLightShadowmapSize.zw + (-u_xlat6.xy);
                u_xlat16_3 = u_xlat44.xxxy + vec4(0.5, 1.0, 2.0, 0.5);
                u_xlat16_4 = u_xlat16_3.xxww * u_xlat16_3.xxww;
                u_xlat16_7.yw = u_xlat16_4.yw * vec2(0.0408160016, 0.0408160016);
                u_xlat16_27.xy = u_xlat16_4.xz * vec2(0.5, 0.5) + (-u_xlat44.xy);
                u_xlat16_4 = (-u_xlat44.xxyy) + vec4(1.0, 2.0, 1.0, 2.0);
                u_xlat16_15.xy = min(u_xlat44.xy, vec2(0.0, 0.0));
                u_xlat16_15.xy = (-u_xlat16_15.xy) * u_xlat16_15.xy + u_xlat16_4.xz;
                u_xlat16_53.xy = max(u_xlat44.xy, vec2(0.0, 0.0));
                u_xlat16_65 = (-u_xlat16_53.x) * u_xlat16_53.x + u_xlat16_3.y;
                u_xlat16_15.xy = u_xlat16_15.xy + vec2(2.0, 2.0);
                u_xlat16_65 = u_xlat16_65 + 2.0;
                u_xlat16_9.z = u_xlat16_65 * 0.0816320032;
                u_xlat16_3.xz = u_xlat16_3.yz * vec2(0.0816320032, 0.0816320032);
                u_xlat16_16.xy = u_xlat44.yy + vec2(2.0, 1.0);
                u_xlat16_65 = (-u_xlat16_53.y) * u_xlat16_53.y + u_xlat16_16.y;
                u_xlat16_10.xy = u_xlat16_27.yx * vec2(0.0816320032, 0.0816320032);
                u_xlat16_4 = u_xlat16_4 * vec4(0.0816320032, 0.0816320032, 0.0816320032, 0.0816320032);
                u_xlat16_27.xy = u_xlat16_15.xy * vec2(0.0816320032, 0.0816320032);
                u_xlat16_65 = u_xlat16_65 + 2.0;
                u_xlat16_10.z = u_xlat16_65 * 0.0816320032;
                u_xlat16_7.xz = u_xlat16_16.yx * vec2(0.0816320032, 0.0816320032);
                u_xlat16_9.x = u_xlat16_10.y;
                u_xlat16_9.y = u_xlat16_4.y;
                u_xlat16_9.w = u_xlat16_3.x;
                u_xlat16_3.x = u_xlat16_4.x;
                u_xlat16_3.y = u_xlat16_27.x;
                u_xlat16_3.w = u_xlat16_7.y;
                u_xlat9 = u_xlat16_3 + u_xlat16_9;
                u_xlat16_10.y = u_xlat16_4.w;
                u_xlat16_10.w = u_xlat16_7.x;
                u_xlat16_7.x = u_xlat16_4.z;
                u_xlat16_7.y = u_xlat16_27.y;
                u_xlat4 = u_xlat16_7 + u_xlat16_10;
                u_xlat3 = u_xlat16_3 / u_xlat9;
                u_xlat3 = u_xlat3 + vec4(-3.5, -1.5, 0.5, 2.5);
                u_xlat7 = u_xlat16_7 / u_xlat4;
                u_xlat7 = u_xlat7 + vec4(-3.5, -1.5, 0.5, 2.5);
                u_xlat3 = u_xlat3.wxyz * _MainLightShadowmapSize.xxxx;
                u_xlat7 = u_xlat7.xwyz * _MainLightShadowmapSize.yyyy;
                u_xlat10.xzw = u_xlat3.yzw;
                u_xlat10.y = u_xlat7.x;
                u_xlat11 = u_xlat6.xyxy * _MainLightShadowmapSize.xyxy + u_xlat10.xyzy;
                u_xlat44.xy = u_xlat6.xy * _MainLightShadowmapSize.xy + u_xlat10.wy;
                u_xlat3.y = u_xlat10.y;
                u_xlat10.y = u_xlat7.z;
                u_xlat12 = u_xlat6.xyxy * _MainLightShadowmapSize.xyxy + u_xlat10.xyzy;
                u_xlat13.xy = u_xlat6.xy * _MainLightShadowmapSize.xy + u_xlat10.wy;
                u_xlat3.z = u_xlat10.y;
                u_xlat14 = u_xlat6.xyxy * _MainLightShadowmapSize.xyxy + u_xlat3.xyxz;
                u_xlat10.y = u_xlat7.w;
                u_xlat15 = u_xlat6.xyxy * _MainLightShadowmapSize.xyxy + u_xlat10.xyzy;
                u_xlat51.xy = u_xlat6.xy * _MainLightShadowmapSize.xy + u_xlat10.wy;
                u_xlat3.w = u_xlat10.y;
                u_xlat17.xy = u_xlat6.xy * _MainLightShadowmapSize.xy + u_xlat3.xw;
                u_xlat7.xzw = u_xlat10.xzw;
                u_xlat10 = u_xlat6.xyxy * _MainLightShadowmapSize.xyxy + u_xlat7.xyzy;
                u_xlat55.xy = u_xlat6.xy * _MainLightShadowmapSize.xy + u_xlat7.wy;
                u_xlat7.x = u_xlat3.x;
                u_xlat6.xy = u_xlat6.xy * _MainLightShadowmapSize.xy + u_xlat7.xy;
                u_xlat3 = u_xlat4.xxxx * u_xlat9;
                u_xlat7 = u_xlat4.yyyy * u_xlat9;
                u_xlat16 = u_xlat4.zzzz * u_xlat9;
                u_xlat4 = u_xlat4.wwww * u_xlat9;
                vec3 txVec13 = vec3(u_xlat11.xy,u_xlat5.z);
                u_xlat16_59 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec13, 0.0);
                vec3 txVec14 = vec3(u_xlat11.zw,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec14, 0.0);
                u_xlat62 = u_xlat3.y * u_xlat16_62;
                u_xlat59 = u_xlat3.x * u_xlat16_59 + u_xlat62;
                vec3 txVec15 = vec3(u_xlat44.xy,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec15, 0.0);
                u_xlat59 = u_xlat3.z * u_xlat16_62 + u_xlat59;
                vec3 txVec16 = vec3(u_xlat14.xy,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec16, 0.0);
                u_xlat59 = u_xlat3.w * u_xlat16_62 + u_xlat59;
                vec3 txVec17 = vec3(u_xlat12.xy,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec17, 0.0);
                u_xlat59 = u_xlat7.x * u_xlat16_62 + u_xlat59;
                vec3 txVec18 = vec3(u_xlat12.zw,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec18, 0.0);
                u_xlat59 = u_xlat7.y * u_xlat16_62 + u_xlat59;
                vec3 txVec19 = vec3(u_xlat13.xy,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec19, 0.0);
                u_xlat59 = u_xlat7.z * u_xlat16_62 + u_xlat59;
                vec3 txVec20 = vec3(u_xlat14.zw,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec20, 0.0);
                u_xlat59 = u_xlat7.w * u_xlat16_62 + u_xlat59;
                vec3 txVec21 = vec3(u_xlat15.xy,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec21, 0.0);
                u_xlat59 = u_xlat16.x * u_xlat16_62 + u_xlat59;
                vec3 txVec22 = vec3(u_xlat15.zw,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec22, 0.0);
                u_xlat59 = u_xlat16.y * u_xlat16_62 + u_xlat59;
                vec3 txVec23 = vec3(u_xlat51.xy,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec23, 0.0);
                u_xlat59 = u_xlat16.z * u_xlat16_62 + u_xlat59;
                vec3 txVec24 = vec3(u_xlat17.xy,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec24, 0.0);
                u_xlat59 = u_xlat16.w * u_xlat16_62 + u_xlat59;
                vec3 txVec25 = vec3(u_xlat10.xy,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec25, 0.0);
                u_xlat59 = u_xlat4.x * u_xlat16_62 + u_xlat59;
                vec3 txVec26 = vec3(u_xlat10.zw,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec26, 0.0);
                u_xlat59 = u_xlat4.y * u_xlat16_62 + u_xlat59;
                vec3 txVec27 = vec3(u_xlat55.xy,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec27, 0.0);
                u_xlat59 = u_xlat4.z * u_xlat16_62 + u_xlat59;
                vec3 txVec28 = vec3(u_xlat6.xy,u_xlat5.z);
                u_xlat16_62 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec28, 0.0);
                u_xlat8 = u_xlat4.w * u_xlat16_62 + u_xlat59;
                u_xlat16_8.x = u_xlat8;
            }
        }
    } else {
        vec3 txVec29 = vec3(u_xlat5.xy,u_xlat5.z);
        u_xlat16_8.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec29, 0.0);
        u_xlat16_8.x = u_xlat16_8.x;
    }
    u_xlat16_27.x = (-_MainLightShadowParams.x) + 1.0;
    u_xlat16_8.x = u_xlat16_8.x * _MainLightShadowParams.x + u_xlat16_27.x;
    u_xlatb59 = 0.0>=u_xlat5.z;
    u_xlatb5 = u_xlat5.z>=1.0;
    u_xlatb59 = u_xlatb59 || u_xlatb5;
    u_xlat16_8.x = (u_xlatb59) ? 1.0 : u_xlat16_8.x;
    u_xlat5.xyz = vs_TEXCOORD1.xyz + (-_WorldSpaceCameraPos.xyz);
    u_xlat59 = dot(u_xlat5.xyz, u_xlat5.xyz);
    u_xlat59 = u_xlat59 * _MainLightShadowParams.z + _MainLightShadowParams.w;
    u_xlat59 = clamp(u_xlat59, 0.0, 1.0);
    u_xlat16_27.x = (-u_xlat16_8.x) + 1.0;
    u_xlat16_8.x = u_xlat59 * u_xlat16_27.x + u_xlat16_8.x;
    u_xlat16_8.x = u_xlat16_8.x * _UnityShadowSharpness;
    u_xlat16_8.x = clamp(u_xlat16_8.x, 0.0, 1.0);
    u_xlat16_27.x = _LightFalloffSize + 0.00100000005;
    u_xlat59 = float(1.0) / u_xlat16_27.x;
    u_xlat59 = u_xlat59 * unity_LightData.z;
    u_xlat59 = clamp(u_xlat59, 0.0, 1.0);
    u_xlat5.x = u_xlat59 * -2.0 + 3.0;
    u_xlat59 = u_xlat59 * u_xlat59;
    u_xlat59 = u_xlat59 * u_xlat5.x;
    u_xlat16_27.xyz = _MainLightColor.xyz + vec3(-1.0, -1.0, -1.0);
    u_xlat16_27.xyz = vec3(vec3(_LightContribution, _LightContribution, _LightContribution)) * u_xlat16_27.xyz + vec3(1.0, 1.0, 1.0);
    u_xlat5.xy = vs_TEXCOORD0.xy * _DetailMap_ST.xy + _DetailMap_ST.zw;
    u_xlat16_5.xyz = texture(_DetailMap, u_xlat5.xy, _GlobalMipBias.x).xyz;
    u_xlat16_18.xyz = _BaseColor.xyz + vec3(-0.0399999991, -0.0399999991, -0.0399999991);
    u_xlat16_18.xyz = u_xlat16_18.xyz * vec3(-0.0416666679, -0.0416666679, -0.0416666679) + vec3(0.0399999991, 0.0399999991, 0.0399999991);
    u_xlat16_20.x = dot(u_xlat2.xyz, u_xlat16_20.xyz);
    u_xlat16_20.x = clamp(u_xlat16_20.x, 0.0, 1.0);
    u_xlat16_20.x = (-u_xlat16_20.x) + 1.0;
    u_xlat16_20.x = u_xlat16_20.x * u_xlat16_20.x;
    u_xlat16_20.x = u_xlat16_20.x * u_xlat16_20.x;
    u_xlat16_20.xyz = u_xlat16_20.xxx * (-u_xlat16_18.xyz) + u_xlat16_18.xyz;
    u_xlat6.xyz = u_xlat16_20.xyz * vec3(0.5, 0.5, 0.5);
    u_xlat16_20.xyz = u_xlat6.xyz * _GlossyEnvironmentColor.xyz;
    u_xlat16_20.xyz = vs_TEXCOORD7.xyz * _BaseColor.xyz + u_xlat16_20.xyz;
    u_xlat16_18.xyz = (-_MainLightPosition.xyz) + vec3(_LightmapDirection.x, _LightmapDirection.y, _LightmapDirection.z);
    u_xlat16_18.xyz = vec3(_OverrideLightmapDir) * u_xlat16_18.xyz + _MainLightPosition.xyz;
    u_xlat16_18.x = dot(u_xlat2.xyz, u_xlat16_18.xyz);
    u_xlat16_18.x = u_xlat16_18.x * 0.5 + 0.5;
    u_xlat16_18.x = u_xlat16_18.x + (-_SelfShadingSize);
    u_xlat16_18.x = clamp(u_xlat16_18.x, 0.0, 1.0);
    u_xlat16_37.x = float(1.0) / _ShadowEdgeSize;
    u_xlat16_37.x = u_xlat16_37.x * u_xlat16_18.x;
    u_xlat16_37.x = clamp(u_xlat16_37.x, 0.0, 1.0);
    u_xlat16_56 = u_xlat16_37.x * -2.0 + 3.0;
    u_xlat16_37.x = u_xlat16_37.x * u_xlat16_37.x;
    u_xlat16_37.x = u_xlat16_56 * u_xlat16_37.x + (-u_xlat16_18.x);
    u_xlat16_18.x = _Flatness * u_xlat16_37.x + u_xlat16_18.x;
    u_xlat16_37.xyz = _BaseColor.xyz + (-_ColorDim.xyz);
    u_xlat16_18.xyz = u_xlat16_18.xxx * u_xlat16_37.xyz + _ColorDim.xyz;
    u_xlat16_8.x = u_xlat16_8.x + -1.0;
    u_xlat16_8.x = _UnityShadowPower * u_xlat16_8.x + 1.0;
    u_xlat16_18.xyz = u_xlat16_8.xxx * u_xlat16_18.xyz;
    u_xlat2.xyz = vec3(u_xlat59) * u_xlat16_27.xyz;
    u_xlat16_20.xyz = u_xlat16_18.xyz * u_xlat2.xyz + u_xlat16_20.xyz;
    u_xlat16_8.xyz = u_xlat16_0.xyz + vec3(-1.0, -1.0, -1.0);
    u_xlat16_8.xyz = vec3(_TextureImpact) * u_xlat16_8.xyz + vec3(1.0, 1.0, 1.0);
    u_xlat16_20.xyz = u_xlat16_20.xyz * u_xlat16_8.xyz;
    u_xlat16_8.xyz = u_xlat16_5.xyz * _DetailMapColor.xyz + vec3(-1.0, -1.0, -1.0);
    u_xlat16_8.xyz = vec3(_DetailMapImpact) * u_xlat16_8.xyz + vec3(1.0, 1.0, 1.0);
    SV_Target0.xyz = u_xlat16_20.xyz * u_xlat16_8.xyz;
    u_xlatb2 = _Surface==1.0;
    SV_Target0.w = (u_xlatb2) ? u_xlat16_1 : 1.0;
    return;
}

#endif

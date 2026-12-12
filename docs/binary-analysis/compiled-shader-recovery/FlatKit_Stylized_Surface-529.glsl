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
uniform 	vec4 _MainLightShadowParams;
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
vec4 u_xlat0;
mediump vec4 u_xlat16_0;
bvec4 u_xlatb0;
vec3 u_xlat1;
mediump vec3 u_xlat16_1;
int u_xlati1;
uint u_xlatu1;
bool u_xlatb1;
mediump vec3 u_xlat16_2;
vec3 u_xlat3;
mediump vec2 u_xlat16_3;
bool u_xlatb3;
mediump vec3 u_xlat16_4;
mediump vec3 u_xlat16_5;
vec3 u_xlat7;
bool u_xlatb7;
mediump vec3 u_xlat16_8;
mediump float u_xlat16_14;
float u_xlat19;
bool u_xlatb19;
mediump float u_xlat16_20;
void main()
{
    u_xlat0.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres0.xyz);
    u_xlat0.x = dot(u_xlat0.xyz, u_xlat0.xyz);
    u_xlat1.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres1.xyz);
    u_xlat0.y = dot(u_xlat1.xyz, u_xlat1.xyz);
    u_xlat1.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres2.xyz);
    u_xlat0.z = dot(u_xlat1.xyz, u_xlat1.xyz);
    u_xlat1.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres3.xyz);
    u_xlat0.w = dot(u_xlat1.xyz, u_xlat1.xyz);
    u_xlatb0 = lessThan(u_xlat0, _CascadeShadowSplitSphereRadii);
    u_xlat16_2.x = (u_xlatb0.x) ? float(-1.0) : float(-0.0);
    u_xlat16_2.y = (u_xlatb0.y) ? float(-1.0) : float(-0.0);
    u_xlat16_2.z = (u_xlatb0.z) ? float(-1.0) : float(-0.0);
    u_xlat16_0.x = (u_xlatb0.x) ? float(1.0) : float(0.0);
    u_xlat16_0.y = (u_xlatb0.y) ? float(1.0) : float(0.0);
    u_xlat16_0.z = (u_xlatb0.z) ? float(1.0) : float(0.0);
    u_xlat16_0.w = (u_xlatb0.w) ? float(1.0) : float(0.0);
    u_xlat16_2.xyz = u_xlat16_2.xyz + u_xlat16_0.yzw;
    u_xlat16_0.yzw = max(u_xlat16_2.xyz, vec3(0.0, 0.0, 0.0));
    u_xlat16_2.x = dot(u_xlat16_0, vec4(4.0, 3.0, 2.0, 1.0));
    u_xlat16_2.x = (-u_xlat16_2.x) + 4.0;
    u_xlatu1 = uint(u_xlat16_2.x);
    u_xlati1 = int(int(u_xlatu1) << (2 & int(0x1F)));
    u_xlat7.xyz = vs_TEXCOORD1.yyy * hlslcc_mtx4x4_MainLightWorldToShadow[(u_xlati1 + 1)].xyz;
    u_xlat7.xyz = hlslcc_mtx4x4_MainLightWorldToShadow[u_xlati1].xyz * vs_TEXCOORD1.xxx + u_xlat7.xyz;
    u_xlat7.xyz = hlslcc_mtx4x4_MainLightWorldToShadow[(u_xlati1 + 2)].xyz * vs_TEXCOORD1.zzz + u_xlat7.xyz;
    u_xlat1.xyz = u_xlat7.xyz + hlslcc_mtx4x4_MainLightWorldToShadow[(u_xlati1 + 3)].xyz;
    u_xlatb19 = 0.0>=u_xlat1.z;
    u_xlatb3 = u_xlat1.z>=1.0;
    vec3 txVec0 = vec3(u_xlat1.xy,u_xlat1.z);
    u_xlat16_1.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec0, 0.0);
    u_xlatb7 = u_xlatb19 || u_xlatb3;
    u_xlat16_2.x = (-_MainLightShadowParams.x) + 1.0;
    u_xlat16_2.x = u_xlat16_1.x * _MainLightShadowParams.x + u_xlat16_2.x;
    u_xlat16_2.x = (u_xlatb7) ? 1.0 : u_xlat16_2.x;
    u_xlat16_8.x = (-u_xlat16_2.x) + 1.0;
    u_xlat1.xyz = vs_TEXCOORD1.xyz + (-_WorldSpaceCameraPos.xyz);
    u_xlat1.x = dot(u_xlat1.xyz, u_xlat1.xyz);
    u_xlat1.x = u_xlat1.x * _MainLightShadowParams.z + _MainLightShadowParams.w;
    u_xlat1.x = clamp(u_xlat1.x, 0.0, 1.0);
    u_xlat16_2.x = u_xlat1.x * u_xlat16_8.x + u_xlat16_2.x;
    u_xlat16_2.x = u_xlat16_2.x * _UnityShadowSharpness;
    u_xlat16_2.x = clamp(u_xlat16_2.x, 0.0, 1.0);
    u_xlat16_2.x = u_xlat16_2.x + -1.0;
    u_xlat16_2.x = _UnityShadowPower * u_xlat16_2.x + 1.0;
    u_xlat1.x = vs_TEXCOORD3.x;
    u_xlat1.y = vs_TEXCOORD4.x;
    u_xlat1.z = vs_TEXCOORD2.x;
    u_xlat16_3.xy = texture(_BumpMap, vs_TEXCOORD0.xy, _GlobalMipBias.x).yw;
    u_xlat16_4.xy = u_xlat16_3.yx * vec2(2.0, 2.0) + vec2(-1.0, -1.0);
    u_xlat16_8.x = dot(u_xlat16_4.xy, u_xlat16_4.xy);
    u_xlat16_8.x = min(u_xlat16_8.x, 1.0);
    u_xlat16_8.x = (-u_xlat16_8.x) + 1.0;
    u_xlat16_8.x = sqrt(u_xlat16_8.x);
    u_xlat16_4.z = max(u_xlat16_8.x, 1.00000002e-16);
    u_xlat1.x = dot(u_xlat16_4.xyz, u_xlat1.xyz);
    u_xlat3.x = vs_TEXCOORD3.y;
    u_xlat3.y = vs_TEXCOORD4.y;
    u_xlat3.z = vs_TEXCOORD2.y;
    u_xlat1.y = dot(u_xlat16_4.xyz, u_xlat3.xyz);
    u_xlat3.x = vs_TEXCOORD3.z;
    u_xlat3.y = vs_TEXCOORD4.z;
    u_xlat3.z = vs_TEXCOORD2.z;
    u_xlat1.z = dot(u_xlat16_4.xyz, u_xlat3.xyz);
    u_xlat19 = dot(u_xlat1.xyz, u_xlat1.xyz);
    u_xlat19 = inversesqrt(u_xlat19);
    u_xlat1.xyz = vec3(u_xlat19) * u_xlat1.xyz;
    u_xlat16_8.xyz = (-_MainLightPosition.xyz) + vec3(_LightmapDirection.x, _LightmapDirection.y, _LightmapDirection.z);
    u_xlat16_8.xyz = vec3(_OverrideLightmapDir) * u_xlat16_8.xyz + _MainLightPosition.xyz;
    u_xlat16_8.x = dot(u_xlat1.xyz, u_xlat16_8.xyz);
    u_xlat16_8.x = u_xlat16_8.x * 0.5 + 0.5;
    u_xlat16_8.x = u_xlat16_8.x + (-_SelfShadingSize);
    u_xlat16_8.x = clamp(u_xlat16_8.x, 0.0, 1.0);
    u_xlat16_14 = float(1.0) / _ShadowEdgeSize;
    u_xlat16_14 = u_xlat16_14 * u_xlat16_8.x;
    u_xlat16_14 = clamp(u_xlat16_14, 0.0, 1.0);
    u_xlat16_20 = u_xlat16_14 * -2.0 + 3.0;
    u_xlat16_14 = u_xlat16_14 * u_xlat16_14;
    u_xlat16_14 = u_xlat16_20 * u_xlat16_14 + (-u_xlat16_8.x);
    u_xlat16_8.x = _Flatness * u_xlat16_14 + u_xlat16_8.x;
    u_xlat16_4.xyz = _BaseColor.xyz + (-_ColorDim.xyz);
    u_xlat16_8.xyz = u_xlat16_8.xxx * u_xlat16_4.xyz + _ColorDim.xyz;
    u_xlat16_2.xyz = u_xlat16_2.xxx * u_xlat16_8.xyz;
    u_xlat3.x = vs_TEXCOORD2.w;
    u_xlat3.y = vs_TEXCOORD3.w;
    u_xlat3.z = vs_TEXCOORD4.w;
    u_xlat16_20 = dot(u_xlat3.xyz, u_xlat3.xyz);
    u_xlat16_20 = max(u_xlat16_20, 6.10351562e-05);
    u_xlat16_20 = inversesqrt(u_xlat16_20);
    u_xlat16_4.xyz = vec3(u_xlat16_20) * u_xlat3.xyz;
    u_xlat16_20 = dot(u_xlat1.xyz, u_xlat16_4.xyz);
    u_xlat16_20 = clamp(u_xlat16_20, 0.0, 1.0);
    u_xlat16_20 = (-u_xlat16_20) + 1.0;
    u_xlat16_20 = u_xlat16_20 * u_xlat16_20;
    u_xlat16_20 = u_xlat16_20 * u_xlat16_20;
    u_xlat16_4.xyz = _BaseColor.xyz + vec3(-0.0399999991, -0.0399999991, -0.0399999991);
    u_xlat16_4.xyz = u_xlat16_4.xyz * vec3(-0.0416666679, -0.0416666679, -0.0416666679) + vec3(0.0399999991, 0.0399999991, 0.0399999991);
    u_xlat16_4.xyz = vec3(u_xlat16_20) * (-u_xlat16_4.xyz) + u_xlat16_4.xyz;
    u_xlat1.xyz = u_xlat16_4.xyz * vec3(0.5, 0.5, 0.5);
    u_xlat16_4.xyz = u_xlat1.xyz * _GlossyEnvironmentColor.xyz;
    u_xlat16_4.xyz = vs_TEXCOORD7.xyz * _BaseColor.xyz + u_xlat16_4.xyz;
    u_xlat16_20 = _LightFalloffSize + 0.00100000005;
    u_xlat1.x = float(1.0) / u_xlat16_20;
    u_xlat1.x = u_xlat1.x * unity_LightData.z;
    u_xlat1.x = clamp(u_xlat1.x, 0.0, 1.0);
    u_xlat7.x = u_xlat1.x * -2.0 + 3.0;
    u_xlat1.x = u_xlat1.x * u_xlat1.x;
    u_xlat1.x = u_xlat1.x * u_xlat7.x;
    u_xlat16_5.xyz = _MainLightColor.xyz + vec3(-1.0, -1.0, -1.0);
    u_xlat16_5.xyz = vec3(vec3(_LightContribution, _LightContribution, _LightContribution)) * u_xlat16_5.xyz + vec3(1.0, 1.0, 1.0);
    u_xlat1.xyz = u_xlat1.xxx * u_xlat16_5.xyz;
    u_xlat16_2.xyz = u_xlat16_2.xyz * u_xlat1.xyz + u_xlat16_4.xyz;
    u_xlat16_0 = texture(_BaseMap, vs_TEXCOORD0.xy, _GlobalMipBias.x);
    u_xlat16_4.xyz = u_xlat16_0.xyz + vec3(-1.0, -1.0, -1.0);
    u_xlat16_20 = u_xlat16_0.w * _BaseColor.w;
    u_xlat16_4.xyz = vec3(_TextureImpact) * u_xlat16_4.xyz + vec3(1.0, 1.0, 1.0);
    u_xlat16_2.xyz = u_xlat16_2.xyz * u_xlat16_4.xyz;
    u_xlat1.xy = vs_TEXCOORD0.xy * _DetailMap_ST.xy + _DetailMap_ST.zw;
    u_xlat16_1.xyz = texture(_DetailMap, u_xlat1.xy, _GlobalMipBias.x).xyz;
    u_xlat16_4.xyz = u_xlat16_1.xyz * _DetailMapColor.xyz + vec3(-1.0, -1.0, -1.0);
    u_xlat16_4.xyz = vec3(_DetailMapImpact) * u_xlat16_4.xyz + vec3(1.0, 1.0, 1.0);
    SV_Target0.xyz = u_xlat16_2.xyz * u_xlat16_4.xyz;
    u_xlatb1 = _Surface==1.0;
    SV_Target0.w = (u_xlatb1) ? u_xlat16_20 : 1.0;
    return;
}

#endif

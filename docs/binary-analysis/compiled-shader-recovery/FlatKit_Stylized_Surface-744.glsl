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
UNITY_BINDING(0) uniform UnityPerMaterial {
#endif
	UNITY_UNIFORM vec4                _BaseMap_ST;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedX_DetailMap_ST;
	UNITY_UNIFORM mediump vec4                _BaseColor;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_Cutoff;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_Surface;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_EmissionColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_UnityShadowColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_ColorDim;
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
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_TextureImpact;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_SelfShadingSize;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_ShadowEdgeSize;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_LightContribution;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_LightFalloffSize;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_Flatness;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_UnityShadowPower;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_UnityShadowSharpness;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OverrideLightmapDir;
	UNITY_UNIFORM mediump vec3 Xhlslcc_UnusedX_LightmapDirection;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_DetailMapImpact;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_DetailMapColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_OutlineColor;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OutlineWidth;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OutlineScale;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OutlineDepthOffset;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_CameraDistanceImpact;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
UNITY_BINDING(1) uniform UnityMetaPass {
#endif
	UNITY_UNIFORM bvec4                unity_MetaVertexControl;
	UNITY_UNIFORM bvec4                unity_MetaFragmentControl;
	UNITY_UNIFORM int Xhlslcc_UnusedXunity_VisualizationMode;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
in highp vec4 in_POSITION0;
in highp vec2 in_TEXCOORD0;
in highp vec2 in_TEXCOORD1;
in highp vec2 in_TEXCOORD2;
out highp vec2 vs_TEXCOORD0;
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
    vs_TEXCOORD0.xy = in_TEXCOORD0.xy * _BaseMap_ST.xy + _BaseMap_ST.zw;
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
uniform 	float unity_OneOverOutputBoost;
uniform 	float unity_MaxOutputValue;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
UNITY_BINDING(0) uniform UnityPerMaterial {
#endif
	UNITY_UNIFORM vec4                _BaseMap_ST;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedX_DetailMap_ST;
	UNITY_UNIFORM mediump vec4                _BaseColor;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_Cutoff;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_Surface;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_EmissionColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_UnityShadowColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_ColorDim;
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
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_TextureImpact;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_SelfShadingSize;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_ShadowEdgeSize;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_LightContribution;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_LightFalloffSize;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_Flatness;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_UnityShadowPower;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_UnityShadowSharpness;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OverrideLightmapDir;
	UNITY_UNIFORM mediump vec3 Xhlslcc_UnusedX_LightmapDirection;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_DetailMapImpact;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_DetailMapColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_OutlineColor;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OutlineWidth;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OutlineScale;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OutlineDepthOffset;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_CameraDistanceImpact;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
UNITY_BINDING(1) uniform UnityMetaPass {
#endif
	UNITY_UNIFORM bvec4                unity_MetaVertexControl;
	UNITY_UNIFORM bvec4                unity_MetaFragmentControl;
	UNITY_UNIFORM int Xhlslcc_UnusedXunity_VisualizationMode;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
UNITY_LOCATION(0) uniform mediump sampler2D _BaseMap;
in highp  vec2 vs_TEXCOORD0;
layout(location = 0) out mediump vec4 SV_Target0;
vec3 u_xlat0;
mediump vec4 u_xlat16_0;
float u_xlat3;
void main()
{
    u_xlat16_0.xyz = texture(_BaseMap, vs_TEXCOORD0.xy, _GlobalMipBias.x).xyz;
    u_xlat0.xyz = u_xlat16_0.xyz * _BaseColor.xyz;
    u_xlat0.xyz = log2(abs(u_xlat0.xyz));
    u_xlat3 = unity_OneOverOutputBoost;
    u_xlat3 = clamp(u_xlat3, 0.0, 1.0);
    u_xlat0.xyz = u_xlat0.xyz * vec3(u_xlat3);
    u_xlat0.xyz = exp2(u_xlat0.xyz);
    u_xlat0.xyz = min(u_xlat0.xyz, vec3(vec3(unity_MaxOutputValue, unity_MaxOutputValue, unity_MaxOutputValue)));
    u_xlat16_0.xyz = (unity_MetaFragmentControl.x) ? u_xlat0.xyz : vec3(0.0, 0.0, 0.0);
    u_xlat16_0.w = (unity_MetaFragmentControl.x) ? 1.0 : 0.0;
    SV_Target0 = (unity_MetaFragmentControl.y) ? vec4(0.0, 0.0, 0.0, 1.0) : u_xlat16_0;
    return;
}

#endif

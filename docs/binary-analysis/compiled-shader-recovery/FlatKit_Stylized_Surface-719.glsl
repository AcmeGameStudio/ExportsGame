#ifdef VERTEX
#version 300 es

highp float vs_TEXCOORD1;
void main()
{
    gl_Position = vec4(0.0, 0.0, 0.0, 0.0);
    vs_TEXCOORD1 = 0.0;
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
	UNITY_UNIFORM vec4 Xhlslcc_UnusedX_BaseMap_ST;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedX_DetailMap_ST;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_BaseColor;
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
	UNITY_UNIFORM mediump vec4                _OutlineColor;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OutlineWidth;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OutlineScale;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OutlineDepthOffset;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_CameraDistanceImpact;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
layout(location = 0) out mediump vec4 SV_TARGET0;
void main()
{
    SV_TARGET0 = _OutlineColor;
    return;
}

#endif

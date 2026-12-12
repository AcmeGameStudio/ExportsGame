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
uniform 	vec2 _GlobalMipBias;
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
UNITY_LOCATION(0) uniform mediump sampler2D _TextureMap;
in highp  vec4 vs_INTERP0;
layout(location = 0) out mediump vec4 SV_TARGET0;
vec3 u_xlat0;
mediump vec4 u_xlat16_0;
bvec2 u_xlatb0;
vec3 u_xlat1;
mediump vec4 u_xlat16_1;
bool u_xlatb1;
float u_xlat2;
vec3 u_xlat3;
mediump vec3 u_xlat16_4;
vec3 u_xlat5;
mediump vec3 u_xlat16_5;
float u_xlat6;
vec2 u_xlat10;
bool u_xlatb11;
float u_xlat15;
bool u_xlatb15;
void main()
{
    u_xlat0.xy = vs_INTERP0.xy + vec2(-0.5, -0.5);
    u_xlat10.xy = vec2(_BlueMask, _Rotation) * vec2(0.00277777785, 0.0174532924);
    u_xlat1.x = sin(u_xlat10.y);
    u_xlat2 = cos(u_xlat10.y);
    u_xlat10.x = u_xlat10.x;
    u_xlat10.x = clamp(u_xlat10.x, 0.0, 1.0);
    u_xlat3.z = u_xlat1.x;
    u_xlat3.y = u_xlat2;
    u_xlat3.x = (-u_xlat1.x);
    u_xlat15 = dot(u_xlat0.xy, u_xlat3.xy);
    u_xlat0.x = dot(u_xlat0.xy, u_xlat3.yz);
    u_xlat5.x = max(abs(u_xlat15), abs(u_xlat0.x));
    u_xlat5.x = float(1.0) / u_xlat5.x;
    u_xlat1.x = min(abs(u_xlat15), abs(u_xlat0.x));
    u_xlat5.x = u_xlat5.x * u_xlat1.x;
    u_xlat1.x = u_xlat5.x * u_xlat5.x;
    u_xlat6 = u_xlat1.x * 0.0208350997 + -0.0851330012;
    u_xlat6 = u_xlat1.x * u_xlat6 + 0.180141002;
    u_xlat6 = u_xlat1.x * u_xlat6 + -0.330299497;
    u_xlat1.x = u_xlat1.x * u_xlat6 + 0.999866009;
    u_xlat6 = u_xlat5.x * u_xlat1.x;
    u_xlat6 = u_xlat6 * -2.0 + 1.57079637;
    u_xlatb11 = abs(u_xlat15)<abs(u_xlat0.x);
    u_xlat6 = u_xlatb11 ? u_xlat6 : float(0.0);
    u_xlat5.x = u_xlat5.x * u_xlat1.x + u_xlat6;
    u_xlatb1 = u_xlat15<(-u_xlat15);
    u_xlat1.x = u_xlatb1 ? -3.14159274 : float(0.0);
    u_xlat5.x = u_xlat5.x + u_xlat1.x;
    u_xlat1.x = min(u_xlat15, u_xlat0.x);
    u_xlat0.x = max(u_xlat15, u_xlat0.x);
    u_xlatb0.x = u_xlat0.x>=(-u_xlat0.x);
    u_xlatb15 = u_xlat1.x<(-u_xlat1.x);
    u_xlatb0.x = u_xlatb0.x && u_xlatb15;
    u_xlat0.x = (u_xlatb0.x) ? (-u_xlat5.x) : u_xlat5.x;
    u_xlat0.x = u_xlat0.x + 3.1400001;
    u_xlat5.x = _Mask * 0.00277777785;
    u_xlat5.x = clamp(u_xlat5.x, 0.0, 1.0);
    u_xlat0.y = u_xlat5.x * 6.28000021 + (-u_xlat0.x);
    u_xlat0.x = u_xlat10.x * 6.28000021 + (-u_xlat0.x);
    u_xlatb0.xy = greaterThanEqual(vec4(0.0, 0.0, 0.0, 0.0), u_xlat0.xyxx).xy;
    u_xlat0.x = (u_xlatb0.x) ? 0.0 : 1.0;
    if(u_xlatb0.y){discard;}
    u_xlat16_5.xyz = texture(_TextureMap, vs_INTERP0.xy, _GlobalMipBias.x).xyz;
    u_xlat1.xyz = u_xlat16_5.xyz * _Secondary_Colour.xyz;
    u_xlat5.xyz = _Primary_Colour.xyz * u_xlat16_5.xyz + (-u_xlat1.xyz);
    u_xlat0.xyz = u_xlat0.xxx * u_xlat5.xyz + u_xlat1.xyz;
    u_xlat1.xyz = log2(abs(u_xlat0.xyz));
    u_xlat0.xyz = u_xlat0.xyz * vec3(_Emission_Intensity);
    u_xlat15 = unity_OneOverOutputBoost;
    u_xlat15 = clamp(u_xlat15, 0.0, 1.0);
    u_xlat1.xyz = u_xlat1.xyz * vec3(u_xlat15);
    u_xlat1.xyz = exp2(u_xlat1.xyz);
    u_xlat1.xyz = min(u_xlat1.xyz, vec3(vec3(unity_MaxOutputValue, unity_MaxOutputValue, unity_MaxOutputValue)));
    u_xlat16_1.xyz = (unity_MetaFragmentControl.x) ? u_xlat1.xyz : vec3(0.0, 0.0, 0.0);
    u_xlat16_4.xyz = u_xlat0.xyz * u_xlat0.xyz;
    u_xlatb15 = vec4(0.0, 0.0, 0.0, 0.0)!=vec4(unity_UseLinearSpace);
    u_xlat16_0.xyz = (bool(u_xlatb15)) ? u_xlat0.xyz : u_xlat16_4.xyz;
    u_xlat16_1.w = (unity_MetaFragmentControl.x) ? 1.0 : 0.0;
    u_xlat16_0.w = 1.0;
    SV_TARGET0 = (unity_MetaFragmentControl.y) ? u_xlat16_0 : u_xlat16_1;
    return;
}

#endif

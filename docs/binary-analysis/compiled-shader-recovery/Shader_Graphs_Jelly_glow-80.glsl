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
in highp vec3 in_NORMAL0;
in highp vec4 in_TEXCOORD0;
in highp vec4 in_TEXCOORD1;
in highp vec4 in_TEXCOORD2;
out highp vec4 vs_INTERP0;
out highp vec4 vs_INTERP1;
highp vec4 vs_INTERP2;
out highp vec3 vs_INTERP3;
out highp vec3 vs_INTERP4;
vec4 u_xlat0;
bool u_xlatb0;
vec4 u_xlat1;
float u_xlat6;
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
    u_xlat0.xyz = in_POSITION0.yyy * hlslcc_mtx4x4unity_ObjectToWorld[1].xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[0].xyz * in_POSITION0.xxx + u_xlat0.xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[2].xyz * in_POSITION0.zzz + u_xlat0.xyz;
    vs_INTERP3.xyz = u_xlat0.xyz + hlslcc_mtx4x4unity_ObjectToWorld[3].xyz;
    u_xlat0.x = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[0].xyz);
    u_xlat0.y = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[1].xyz);
    u_xlat0.z = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[2].xyz);
    u_xlat6 = dot(u_xlat0.xyz, u_xlat0.xyz);
    u_xlat6 = max(u_xlat6, 1.17549435e-38);
    u_xlat6 = inversesqrt(u_xlat6);
    vs_INTERP4.xyz = vec3(u_xlat6) * u_xlat0.xyz;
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
uniform 	vec3 _WorldSpaceCameraPos;
uniform 	vec4 unity_OrthoParams;
uniform 	vec4 hlslcc_mtx4x4unity_MatrixV[4];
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
	UNITY_UNIFORM vec4 Xhlslcc_UnusedX_Primary_MatCap_TexelSize;
	UNITY_UNIFORM float                _EmissionIntensity;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedX_Texture_Map_TexelSize;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedX_Mask_TexelSize;
	UNITY_UNIFORM float                _Mask_Intensity;
	UNITY_UNIFORM float                _Mask_Move;
	UNITY_UNIFORM float                _Rotation;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_ST;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_TexelSize;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_MipInfo;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_StreamInfo;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
UNITY_LOCATION(0) uniform mediump sampler2D _Primary_MatCap;
UNITY_LOCATION(1) uniform mediump sampler2D _Texture_Map;
UNITY_LOCATION(2) uniform mediump sampler2D _Mask;
in highp  vec4 vs_INTERP0;
in highp  vec4 vs_INTERP1;
in highp  vec3 vs_INTERP3;
in highp  vec3 vs_INTERP4;
layout(location = 0) out mediump vec4 SV_TARGET0;
vec4 u_xlat0;
mediump vec4 u_xlat16_0;
vec4 u_xlat1;
mediump vec4 u_xlat16_1;
vec3 u_xlat2;
mediump vec3 u_xlat16_2;
vec4 u_xlat3;
bvec3 u_xlatb3;
vec3 u_xlat4;
vec2 u_xlat5;
float u_xlat6;
mediump vec3 u_xlat16_7;
vec2 u_xlat16;
float u_xlat24;
mediump float u_xlat16_24;
bool u_xlatb24;
void main()
{
    u_xlat0.xyz = (-vs_INTERP3.xyz) + _WorldSpaceCameraPos.xyz;
    u_xlat24 = dot(u_xlat0.xyz, u_xlat0.xyz);
    u_xlat24 = inversesqrt(u_xlat24);
    u_xlat0.xyz = vec3(u_xlat24) * u_xlat0.xyz;
    u_xlatb24 = unity_OrthoParams.w==0.0;
    u_xlat16_1.w = (u_xlatb24) ? u_xlat0.x : hlslcc_mtx4x4unity_MatrixV[0].z;
    u_xlat16_1.x = (u_xlatb24) ? u_xlat0.y : hlslcc_mtx4x4unity_MatrixV[1].z;
    u_xlat16_1.yz = (bool(u_xlatb24)) ? u_xlat0.zz : hlslcc_mtx4x4unity_MatrixV[2].zz;
    u_xlat0.x = dot(u_xlat16_1.xzw, u_xlat16_1.xzw);
    u_xlat0.x = inversesqrt(u_xlat0.x);
    u_xlat0 = u_xlat0.xxxx * u_xlat16_1;
    u_xlat2.x = dot(vs_INTERP4.xyz, vs_INTERP4.xyz);
    u_xlat2.x = sqrt(u_xlat2.x);
    u_xlat2.x = float(1.0) / u_xlat2.x;
    u_xlat1 = u_xlat2.xxxx * vs_INTERP4.zxyz;
    u_xlat2.x = dot(u_xlat1.yzw, u_xlat1.yzw);
    u_xlat2.x = inversesqrt(u_xlat2.x);
    u_xlat1 = u_xlat1 * u_xlat2.xxxx;
    u_xlat16.xy = u_xlat0.zw * u_xlat1.zw;
    u_xlat0.xy = u_xlat0.xy * u_xlat1.xy + (-u_xlat16.xy);
    u_xlat0.xy = u_xlat0.xy * vec2(0.5, -0.5);
    u_xlat2.y = dot(u_xlat0.xy, vec2(-0.051813066, 0.998656809));
    u_xlat2.x = dot(u_xlat0.xy, vec2(0.998656809, 0.051813066));
    u_xlat0.xy = u_xlat2.xy + vec2(0.5, 0.5);
    u_xlat16_0.xyz = texture(_Primary_MatCap, u_xlat0.xy, _GlobalMipBias.x).xyz;
    u_xlat1 = vec4(_Mask_Intensity, _Mask_Intensity, _Mask_Intensity, _Mask_Move) + vec4(-0.150000006, -0.239071041, -0.443004042, 0.699999988);
    u_xlat2.xyz = u_xlat1.xyz * vec3(2.0, 2.0, 2.0) + u_xlat16_0.xyz;
    u_xlat2.xyz = min(u_xlat2.xyz, vec3(1.0, 1.0, 1.0));
    u_xlat3 = vec4(_Mask_Intensity, _Mask_Intensity, _Mask_Intensity, _Rotation) + vec4(0.349999994, 0.260928959, 0.0569959618, 85.0);
    u_xlat4.xyz = u_xlat3.xyz * vec3(2.0, 2.0, 2.0) + u_xlat16_0.xyz;
    u_xlat4.xyz = u_xlat4.xyz + vec3(-1.0, -1.0, -1.0);
    u_xlat4.xyz = max(u_xlat4.xyz, vec3(0.0, 0.0, 0.0));
    u_xlatb3.xyz = lessThan(u_xlat3.xyzx, vec4(0.5, 0.5, 0.5, 0.0)).xyz;
    u_xlat24 = u_xlat3.w * 0.0174532924;
    u_xlat5.x = sin(u_xlat24);
    u_xlat6 = cos(u_xlat24);
    {
        vec3 hlslcc_movcTemp = u_xlat2;
        hlslcc_movcTemp.x = (u_xlatb3.x) ? u_xlat4.x : u_xlat2.x;
        hlslcc_movcTemp.y = (u_xlatb3.y) ? u_xlat4.y : u_xlat2.y;
        hlslcc_movcTemp.z = (u_xlatb3.z) ? u_xlat4.z : u_xlat2.z;
        u_xlat2 = hlslcc_movcTemp;
    }
    u_xlat2.xyz = (-u_xlat16_0.xyz) + u_xlat2.xyz;
    u_xlat3.x = (-u_xlat5.x);
    u_xlat3.y = u_xlat6;
    u_xlat3.z = u_xlat5.x;
    u_xlat4.xy = vs_INTERP1.xy + vec2(-0.5, -0.5);
    u_xlat5.y = dot(u_xlat4.xy, u_xlat3.xy);
    u_xlat5.x = dot(u_xlat4.xy, u_xlat3.yz);
    u_xlat3.xy = u_xlat5.xy + vec2(0.5, 0.5);
    u_xlat3.xy = u_xlat3.xy * vec2(0.600000024, 1.0) + u_xlat1.ww;
    u_xlat16_24 = texture(_Mask, u_xlat3.xy, _GlobalMipBias.x).w;
    u_xlat0.xyz = vec3(u_xlat16_24) * u_xlat2.xyz + u_xlat16_0.xyz;
    u_xlat0.xyz = u_xlat0.xyz * vec3(5.48999977, 5.48999977, 5.48999977);
    u_xlat16_2.xyz = texture(_Texture_Map, vs_INTERP0.xy, _GlobalMipBias.x).xyz;
    u_xlat0.xyz = u_xlat0.xyz * u_xlat16_2.xyz;
    u_xlat2.xyz = log2(abs(u_xlat0.xyz));
    u_xlat0.xyz = u_xlat0.xyz * vec3(_EmissionIntensity);
    u_xlat24 = unity_OneOverOutputBoost;
    u_xlat24 = clamp(u_xlat24, 0.0, 1.0);
    u_xlat2.xyz = u_xlat2.xyz * vec3(u_xlat24);
    u_xlat2.xyz = exp2(u_xlat2.xyz);
    u_xlat2.xyz = min(u_xlat2.xyz, vec3(vec3(unity_MaxOutputValue, unity_MaxOutputValue, unity_MaxOutputValue)));
    u_xlat16_1.xyz = (unity_MetaFragmentControl.x) ? u_xlat2.xyz : vec3(0.0, 0.0, 0.0);
    u_xlat16_7.xyz = u_xlat0.xyz * u_xlat0.xyz;
    u_xlatb24 = vec4(0.0, 0.0, 0.0, 0.0)!=vec4(unity_UseLinearSpace);
    u_xlat16_0.xyz = (bool(u_xlatb24)) ? u_xlat0.xyz : u_xlat16_7.xyz;
    u_xlat16_1.w = (unity_MetaFragmentControl.x) ? 1.0 : 0.0;
    u_xlat16_0.w = 1.0;
    SV_TARGET0 = (unity_MetaFragmentControl.y) ? u_xlat16_0 : u_xlat16_1;
    return;
}

#endif

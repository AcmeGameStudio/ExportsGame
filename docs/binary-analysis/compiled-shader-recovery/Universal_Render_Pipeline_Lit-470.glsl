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
	UNITY_UNIFORM vec4                _BaseMap_ST;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedX_BaseMap_TexelSize;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedX_DetailAlbedoMap_ST;
	UNITY_UNIFORM mediump vec4                _BaseColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_SpecColor;
	UNITY_UNIFORM mediump vec4                _EmissionColor;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_Cutoff;
	UNITY_UNIFORM mediump float                _Smoothness;
	UNITY_UNIFORM mediump float                _Metallic;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_BumpScale;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_Parallax;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OcclusionStrength;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_ClearCoatMask;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_ClearCoatSmoothness;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_DetailAlbedoMapScale;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_DetailNormalMapScale;
	UNITY_UNIFORM mediump float                _Surface;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_ST;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_TexelSize;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_MipInfo;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_StreamInfo;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
in highp vec4 in_POSITION0;
in highp vec3 in_NORMAL0;
in highp vec2 in_TEXCOORD0;
out highp vec2 vs_TEXCOORD0;
mediump float vs_TEXCOORD5;
out highp vec3 vs_TEXCOORD1;
out highp vec3 vs_TEXCOORD2;
out mediump vec3 vs_TEXCOORD8;
vec4 u_xlat0;
vec4 u_xlat1;
mediump vec3 u_xlat16_2;
mediump vec4 u_xlat16_3;
mediump vec3 u_xlat16_4;
float u_xlat15;
void main()
{
    vs_TEXCOORD0.xy = in_TEXCOORD0.xy * _BaseMap_ST.xy + _BaseMap_ST.zw;
    u_xlat0.xyz = in_POSITION0.yyy * hlslcc_mtx4x4unity_ObjectToWorld[1].xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[0].xyz * in_POSITION0.xxx + u_xlat0.xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[2].xyz * in_POSITION0.zzz + u_xlat0.xyz;
    u_xlat0.xyz = u_xlat0.xyz + hlslcc_mtx4x4unity_ObjectToWorld[3].xyz;
    vs_TEXCOORD1.xyz = u_xlat0.xyz;
    u_xlat1.x = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[0].xyz);
    u_xlat1.y = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[1].xyz);
    u_xlat1.z = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[2].xyz);
    u_xlat15 = dot(u_xlat1.xyz, u_xlat1.xyz);
    u_xlat15 = max(u_xlat15, 1.17549435e-38);
    u_xlat15 = inversesqrt(u_xlat15);
    u_xlat1.xyz = vec3(u_xlat15) * u_xlat1.xyz;
    vs_TEXCOORD2.xyz = u_xlat1.xyz;
    vs_TEXCOORD5 = 0.0;
    u_xlat16_2.x = u_xlat1.y * u_xlat1.y;
    u_xlat16_2.x = u_xlat1.x * u_xlat1.x + (-u_xlat16_2.x);
    u_xlat16_3 = u_xlat1.yzzx * u_xlat1.xyzz;
    u_xlat16_4.x = dot(unity_SHBr, u_xlat16_3);
    u_xlat16_4.y = dot(unity_SHBg, u_xlat16_3);
    u_xlat16_4.z = dot(unity_SHBb, u_xlat16_3);
    u_xlat16_2.xyz = unity_SHC.xyz * u_xlat16_2.xxx + u_xlat16_4.xyz;
    u_xlat1.w = 1.0;
    u_xlat16_3.x = dot(unity_SHAr, u_xlat1);
    u_xlat16_3.y = dot(unity_SHAg, u_xlat1);
    u_xlat16_3.z = dot(unity_SHAb, u_xlat1);
    vs_TEXCOORD8.xyz = u_xlat16_2.xyz + u_xlat16_3.xyz;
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
uniform 	vec2 _GlobalMipBias;
uniform 	vec4 _MainLightPosition;
uniform 	mediump vec4 _MainLightColor;
uniform 	vec3 _WorldSpaceCameraPos;
uniform 	vec4 unity_OrthoParams;
uniform 	vec4 hlslcc_mtx4x4unity_MatrixV[4];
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
	UNITY_UNIFORM vec4                _BaseMap_ST;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedX_BaseMap_TexelSize;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedX_DetailAlbedoMap_ST;
	UNITY_UNIFORM mediump vec4                _BaseColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_SpecColor;
	UNITY_UNIFORM mediump vec4                _EmissionColor;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_Cutoff;
	UNITY_UNIFORM mediump float                _Smoothness;
	UNITY_UNIFORM mediump float                _Metallic;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_BumpScale;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_Parallax;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_OcclusionStrength;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_ClearCoatMask;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_ClearCoatSmoothness;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_DetailAlbedoMapScale;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_DetailNormalMapScale;
	UNITY_UNIFORM mediump float                _Surface;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_ST;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_TexelSize;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_MipInfo;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_StreamInfo;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
UNITY_LOCATION(0) uniform mediump samplerCube unity_SpecCube0;
UNITY_LOCATION(1) uniform mediump sampler2D _BaseMap;
UNITY_LOCATION(2) uniform mediump sampler2D _EmissionMap;
UNITY_LOCATION(3) uniform mediump sampler2D _MainLightShadowmapTexture;
UNITY_LOCATION(4) uniform mediump sampler2DShadow hlslcc_zcmp_MainLightShadowmapTexture;
in highp  vec2 vs_TEXCOORD0;
in highp  vec3 vs_TEXCOORD1;
in highp  vec3 vs_TEXCOORD2;
in mediump  vec3 vs_TEXCOORD8;
layout(location = 0) out mediump vec4 SV_Target0;
vec4 u_xlat0;
mediump vec4 u_xlat16_0;
bool u_xlatb0;
mediump vec3 u_xlat16_1;
mediump vec3 u_xlat16_2;
vec3 u_xlat3;
mediump vec3 u_xlat16_4;
vec4 u_xlat5;
bvec4 u_xlatb5;
vec4 u_xlat6;
mediump vec4 u_xlat16_6;
vec4 u_xlat7;
mediump vec4 u_xlat16_7;
vec4 u_xlat8;
mediump vec4 u_xlat16_8;
mediump vec3 u_xlat16_9;
mediump float u_xlat16_10;
vec4 u_xlat11;
mediump vec4 u_xlat16_11;
vec4 u_xlat12;
mediump vec4 u_xlat16_12;
vec4 u_xlat13;
mediump vec4 u_xlat16_13;
vec4 u_xlat14;
vec4 u_xlat15;
vec4 u_xlat16;
vec4 u_xlat17;
mediump vec2 u_xlat16_17;
vec4 u_xlat18;
mediump vec3 u_xlat16_18;
vec2 u_xlat19;
mediump vec3 u_xlat16_20;
mediump vec2 u_xlat16_21;
float u_xlat22;
mediump float u_xlat16_22;
bool u_xlatb22;
mediump float u_xlat16_32;
mediump vec3 u_xlat16_43;
vec2 u_xlat44;
mediump float u_xlat16_44;
float u_xlat54;
mediump float u_xlat16_54;
mediump vec2 u_xlat16_55;
mediump vec2 u_xlat16_56;
vec2 u_xlat59;
mediump vec2 u_xlat16_61;
vec2 u_xlat63;
float u_xlat66;
mediump float u_xlat16_66;
mediump float u_xlat16_67;
float u_xlat68;
mediump float u_xlat16_68;
int u_xlati68;
uint u_xlatu68;
bool u_xlatb68;
float u_xlat69;
mediump float u_xlat16_69;
mediump float u_xlat16_70;
mediump float u_xlat16_75;
mediump float u_xlat16_76;
mediump float u_xlat16_86;
void main()
{
    u_xlat16_0 = texture(_BaseMap, vs_TEXCOORD0.xy, _GlobalMipBias.x);
    u_xlat16_1.xyz = u_xlat16_0.xyz * _BaseColor.xyz;
    u_xlat16_2.xyz = texture(_EmissionMap, vs_TEXCOORD0.xy, _GlobalMipBias.x).xyz;
    u_xlatb68 = unity_OrthoParams.w==0.0;
    u_xlat3.xyz = (-vs_TEXCOORD1.xyz) + _WorldSpaceCameraPos.xyz;
    u_xlat69 = dot(u_xlat3.xyz, u_xlat3.xyz);
    u_xlat69 = inversesqrt(u_xlat69);
    u_xlat3.xyz = vec3(u_xlat69) * u_xlat3.xyz;
    u_xlat16_4.x = (u_xlatb68) ? u_xlat3.x : hlslcc_mtx4x4unity_MatrixV[0].z;
    u_xlat16_4.y = (u_xlatb68) ? u_xlat3.y : hlslcc_mtx4x4unity_MatrixV[1].z;
    u_xlat16_4.z = (u_xlatb68) ? u_xlat3.z : hlslcc_mtx4x4unity_MatrixV[2].z;
    u_xlat68 = dot(vs_TEXCOORD2.xyz, vs_TEXCOORD2.xyz);
    u_xlat68 = inversesqrt(u_xlat68);
    u_xlat3.xyz = vec3(u_xlat68) * vs_TEXCOORD2.xyz;
    u_xlat5.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres0.xyz);
    u_xlat6.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres1.xyz);
    u_xlat7.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres2.xyz);
    u_xlat8.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres3.xyz);
    u_xlat5.x = dot(u_xlat5.xyz, u_xlat5.xyz);
    u_xlat5.y = dot(u_xlat6.xyz, u_xlat6.xyz);
    u_xlat5.z = dot(u_xlat7.xyz, u_xlat7.xyz);
    u_xlat5.w = dot(u_xlat8.xyz, u_xlat8.xyz);
    u_xlatb5 = lessThan(u_xlat5, _CascadeShadowSplitSphereRadii);
    u_xlat16_6.x = (u_xlatb5.x) ? float(1.0) : float(0.0);
    u_xlat16_6.y = (u_xlatb5.y) ? float(1.0) : float(0.0);
    u_xlat16_6.z = (u_xlatb5.z) ? float(1.0) : float(0.0);
    u_xlat16_6.w = (u_xlatb5.w) ? float(1.0) : float(0.0);
    u_xlat16_9.x = (u_xlatb5.x) ? float(-1.0) : float(-0.0);
    u_xlat16_9.y = (u_xlatb5.y) ? float(-1.0) : float(-0.0);
    u_xlat16_9.z = (u_xlatb5.z) ? float(-1.0) : float(-0.0);
    u_xlat16_9.xyz = u_xlat16_6.yzw + u_xlat16_9.xyz;
    u_xlat16_6.yzw = max(u_xlat16_9.xyz, vec3(0.0, 0.0, 0.0));
    u_xlat16_67 = dot(u_xlat16_6, vec4(4.0, 3.0, 2.0, 1.0));
    u_xlat16_67 = (-u_xlat16_67) + 4.0;
    u_xlatu68 = uint(u_xlat16_67);
    u_xlati68 = int(int(u_xlatu68) << (2 & int(0x1F)));
    u_xlat5.xyz = vs_TEXCOORD1.yyy * hlslcc_mtx4x4_MainLightWorldToShadow[(u_xlati68 + 1)].xyz;
    u_xlat5.xyz = hlslcc_mtx4x4_MainLightWorldToShadow[u_xlati68].xyz * vs_TEXCOORD1.xxx + u_xlat5.xyz;
    u_xlat5.xyz = hlslcc_mtx4x4_MainLightWorldToShadow[(u_xlati68 + 2)].xyz * vs_TEXCOORD1.zzz + u_xlat5.xyz;
    u_xlat5.xyz = u_xlat5.xyz + hlslcc_mtx4x4_MainLightWorldToShadow[(u_xlati68 + 3)].xyz;
    u_xlat16_67 = (-_Metallic) * 0.959999979 + 0.959999979;
    u_xlat16_70 = u_xlat16_0.w * _Smoothness + (-u_xlat16_67);
    u_xlat16_1.xyz = vec3(u_xlat16_67) * u_xlat16_1.xyz;
    u_xlat16_9.xyz = u_xlat16_0.xyz * _BaseColor.xyz + vec3(-0.0399999991, -0.0399999991, -0.0399999991);
    u_xlat16_9.xyz = vec3(vec3(_Metallic, _Metallic, _Metallic)) * u_xlat16_9.xyz + vec3(0.0399999991, 0.0399999991, 0.0399999991);
    u_xlat16_67 = (-u_xlat16_0.w) * _Smoothness + 1.0;
    u_xlat16_75 = u_xlat16_67 * u_xlat16_67;
    u_xlat16_75 = max(u_xlat16_75, 0.0078125);
    u_xlat16_10 = u_xlat16_75 * u_xlat16_75;
    u_xlat16_70 = u_xlat16_70 + 1.0;
    u_xlat16_70 = clamp(u_xlat16_70, 0.0, 1.0);
    u_xlat16_32 = u_xlat16_75 * 4.0 + 2.0;
    u_xlatb0 = 0.0<_MainLightShadowParams.y;
    if(u_xlatb0){
        u_xlatb0 = _MainLightShadowParams.y==1.0;
        if(u_xlatb0){
            u_xlat0 = u_xlat5.xyxy + _MainLightShadowOffset0;
            vec3 txVec0 = vec3(u_xlat0.xy,u_xlat5.z);
            u_xlat16_6.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec0, 0.0);
            vec3 txVec1 = vec3(u_xlat0.zw,u_xlat5.z);
            u_xlat16_6.y = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec1, 0.0);
            u_xlat0 = u_xlat5.xyxy + _MainLightShadowOffset1;
            vec3 txVec2 = vec3(u_xlat0.xy,u_xlat5.z);
            u_xlat16_6.z = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec2, 0.0);
            vec3 txVec3 = vec3(u_xlat0.zw,u_xlat5.z);
            u_xlat16_6.w = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec3, 0.0);
            u_xlat16_54 = dot(u_xlat16_6, vec4(0.25, 0.25, 0.25, 0.25));
        } else {
            u_xlatb0 = _MainLightShadowParams.y==2.0;
            if(u_xlatb0){
                u_xlat0.xy = u_xlat5.xy * _MainLightShadowmapSize.zw + vec2(0.5, 0.5);
                u_xlat0.xy = floor(u_xlat0.xy);
                u_xlat44.xy = u_xlat5.xy * _MainLightShadowmapSize.zw + (-u_xlat0.xy);
                u_xlat16_6 = u_xlat44.xxyy + vec4(0.5, 1.0, 0.5, 1.0);
                u_xlat16_7 = u_xlat16_6.xxzz * u_xlat16_6.xxzz;
                u_xlat16_11.xy = u_xlat16_7.yw * vec2(0.0799999982, 0.0799999982);
                u_xlat16_55.xy = u_xlat16_7.xz * vec2(0.5, 0.5) + (-u_xlat44.xy);
                u_xlat16_12.xy = (-u_xlat44.xy) + vec2(1.0, 1.0);
                u_xlat16_56.xy = min(u_xlat44.xy, vec2(0.0, 0.0));
                u_xlat16_56.xy = (-u_xlat16_56.xy) * u_xlat16_56.xy + u_xlat16_12.xy;
                u_xlat16_13.xy = max(u_xlat44.xy, vec2(0.0, 0.0));
                u_xlat16_13.xy = (-u_xlat16_13.xy) * u_xlat16_13.xy + u_xlat16_6.yw;
                u_xlat16_56.xy = u_xlat16_56.xy + vec2(1.0, 1.0);
                u_xlat16_13.xy = u_xlat16_13.xy + vec2(1.0, 1.0);
                u_xlat16_7.xy = u_xlat16_55.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_8.xy = u_xlat16_12.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_12.xy = u_xlat16_56.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_13.xy = u_xlat16_13.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_55.xy = u_xlat16_6.yw * vec2(0.159999996, 0.159999996);
                u_xlat16_7.z = u_xlat16_12.x;
                u_xlat16_7.w = u_xlat16_55.x;
                u_xlat16_8.z = u_xlat16_13.x;
                u_xlat16_8.w = u_xlat16_11.x;
                u_xlat6 = u_xlat16_7.zwxz + u_xlat16_8.zwxz;
                u_xlat16_12.z = u_xlat16_7.y;
                u_xlat16_12.w = u_xlat16_55.y;
                u_xlat16_13.z = u_xlat16_8.y;
                u_xlat16_13.w = u_xlat16_11.y;
                u_xlat14.xyz = u_xlat16_12.zyw + u_xlat16_13.zyw;
                u_xlat15.xyz = u_xlat16_8.xzw / u_xlat6.zwy;
                u_xlat15.xyz = u_xlat15.xyz + vec3(-2.5, -0.5, 1.5);
                u_xlat16.xyz = u_xlat16_13.zyw / u_xlat14.xyz;
                u_xlat16.xyz = u_xlat16.xyz + vec3(-2.5, -0.5, 1.5);
                u_xlat7.xyz = u_xlat15.yxz * _MainLightShadowmapSize.xxx;
                u_xlat8.xyz = u_xlat16.xyz * _MainLightShadowmapSize.yyy;
                u_xlat7.w = u_xlat8.x;
                u_xlat11 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat7.ywxw;
                u_xlat44.xy = u_xlat0.xy * _MainLightShadowmapSize.xy + u_xlat7.zw;
                u_xlat8.w = u_xlat7.y;
                u_xlat7.yw = u_xlat8.yz;
                u_xlat12 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat7.xyzy;
                u_xlat8 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat8.wywz;
                u_xlat7 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat7.xwzw;
                u_xlat13 = u_xlat6.zwyz * u_xlat14.xxxy;
                u_xlat15 = u_xlat6 * u_xlat14.yyzz;
                u_xlat0.x = u_xlat6.y * u_xlat14.z;
                vec3 txVec4 = vec3(u_xlat11.xy,u_xlat5.z);
                u_xlat16_22 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec4, 0.0);
                vec3 txVec5 = vec3(u_xlat11.zw,u_xlat5.z);
                u_xlat16_68 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec5, 0.0);
                u_xlat68 = u_xlat16_68 * u_xlat13.y;
                u_xlat22 = u_xlat13.x * u_xlat16_22 + u_xlat68;
                vec3 txVec6 = vec3(u_xlat44.xy,u_xlat5.z);
                u_xlat16_44 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec6, 0.0);
                u_xlat22 = u_xlat13.z * u_xlat16_44 + u_xlat22;
                vec3 txVec7 = vec3(u_xlat8.xy,u_xlat5.z);
                u_xlat16_44 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec7, 0.0);
                u_xlat22 = u_xlat13.w * u_xlat16_44 + u_xlat22;
                vec3 txVec8 = vec3(u_xlat12.xy,u_xlat5.z);
                u_xlat16_44 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec8, 0.0);
                u_xlat22 = u_xlat15.x * u_xlat16_44 + u_xlat22;
                vec3 txVec9 = vec3(u_xlat12.zw,u_xlat5.z);
                u_xlat16_44 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec9, 0.0);
                u_xlat22 = u_xlat15.y * u_xlat16_44 + u_xlat22;
                vec3 txVec10 = vec3(u_xlat8.zw,u_xlat5.z);
                u_xlat16_44 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec10, 0.0);
                u_xlat22 = u_xlat15.z * u_xlat16_44 + u_xlat22;
                vec3 txVec11 = vec3(u_xlat7.xy,u_xlat5.z);
                u_xlat16_44 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec11, 0.0);
                u_xlat22 = u_xlat15.w * u_xlat16_44 + u_xlat22;
                vec3 txVec12 = vec3(u_xlat7.zw,u_xlat5.z);
                u_xlat16_44 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec12, 0.0);
                u_xlat54 = u_xlat0.x * u_xlat16_44 + u_xlat22;
                u_xlat16_54 = u_xlat54;
            } else {
                u_xlat0.xy = u_xlat5.xy * _MainLightShadowmapSize.zw + vec2(0.5, 0.5);
                u_xlat0.xy = floor(u_xlat0.xy);
                u_xlat44.xy = u_xlat5.xy * _MainLightShadowmapSize.zw + (-u_xlat0.xy);
                u_xlat16_6 = u_xlat44.xxxy + vec4(0.5, 1.0, 2.0, 0.5);
                u_xlat16_7 = u_xlat16_6.xxww * u_xlat16_6.xxww;
                u_xlat16_8.yw = u_xlat16_7.yw * vec2(0.0408160016, 0.0408160016);
                u_xlat16_17.xy = u_xlat16_7.xz * vec2(0.5, 0.5) + (-u_xlat44.xy);
                u_xlat16_7 = (-u_xlat44.xxyy) + vec4(1.0, 2.0, 1.0, 2.0);
                u_xlat16_61.xy = min(u_xlat44.xy, vec2(0.0, 0.0));
                u_xlat16_61.xy = (-u_xlat16_61.xy) * u_xlat16_61.xy + u_xlat16_7.xz;
                u_xlat16_18.xy = max(u_xlat44.xy, vec2(0.0, 0.0));
                u_xlat16_76 = (-u_xlat16_18.x) * u_xlat16_18.x + u_xlat16_6.y;
                u_xlat16_61.xy = u_xlat16_61.xy + vec2(2.0, 2.0);
                u_xlat16_76 = u_xlat16_76 + 2.0;
                u_xlat16_11.z = u_xlat16_76 * 0.0816320032;
                u_xlat16_6.xz = u_xlat16_6.yz * vec2(0.0816320032, 0.0816320032);
                u_xlat16_18.xz = u_xlat44.yy + vec2(2.0, 1.0);
                u_xlat16_76 = (-u_xlat16_18.y) * u_xlat16_18.y + u_xlat16_18.z;
                u_xlat16_12.xy = u_xlat16_17.yx * vec2(0.0816320032, 0.0816320032);
                u_xlat16_7 = u_xlat16_7 * vec4(0.0816320032, 0.0816320032, 0.0816320032, 0.0816320032);
                u_xlat16_17.xy = u_xlat16_61.xy * vec2(0.0816320032, 0.0816320032);
                u_xlat16_76 = u_xlat16_76 + 2.0;
                u_xlat16_12.z = u_xlat16_76 * 0.0816320032;
                u_xlat16_8.xz = u_xlat16_18.zx * vec2(0.0816320032, 0.0816320032);
                u_xlat16_11.x = u_xlat16_12.y;
                u_xlat16_11.y = u_xlat16_7.y;
                u_xlat16_11.w = u_xlat16_6.x;
                u_xlat16_6.x = u_xlat16_7.x;
                u_xlat16_6.y = u_xlat16_17.x;
                u_xlat16_6.w = u_xlat16_8.y;
                u_xlat11 = u_xlat16_6 + u_xlat16_11;
                u_xlat16_12.y = u_xlat16_7.w;
                u_xlat16_12.w = u_xlat16_8.x;
                u_xlat16_8.x = u_xlat16_7.z;
                u_xlat16_8.y = u_xlat16_17.y;
                u_xlat7 = u_xlat16_8 + u_xlat16_12;
                u_xlat6 = u_xlat16_6 / u_xlat11;
                u_xlat6 = u_xlat6 + vec4(-3.5, -1.5, 0.5, 2.5);
                u_xlat8 = u_xlat16_8 / u_xlat7;
                u_xlat8 = u_xlat8 + vec4(-3.5, -1.5, 0.5, 2.5);
                u_xlat6 = u_xlat6.wxyz * _MainLightShadowmapSize.xxxx;
                u_xlat8 = u_xlat8.xwyz * _MainLightShadowmapSize.yyyy;
                u_xlat12.xzw = u_xlat6.yzw;
                u_xlat12.y = u_xlat8.x;
                u_xlat13 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat12.xyzy;
                u_xlat44.xy = u_xlat0.xy * _MainLightShadowmapSize.xy + u_xlat12.wy;
                u_xlat6.y = u_xlat12.y;
                u_xlat12.y = u_xlat8.z;
                u_xlat14 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat12.xyzy;
                u_xlat15.xy = u_xlat0.xy * _MainLightShadowmapSize.xy + u_xlat12.wy;
                u_xlat6.z = u_xlat12.y;
                u_xlat16 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat6.xyxz;
                u_xlat12.y = u_xlat8.w;
                u_xlat17 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat12.xyzy;
                u_xlat59.xy = u_xlat0.xy * _MainLightShadowmapSize.xy + u_xlat12.wy;
                u_xlat6.w = u_xlat12.y;
                u_xlat19.xy = u_xlat0.xy * _MainLightShadowmapSize.xy + u_xlat6.xw;
                u_xlat8.xzw = u_xlat12.xzw;
                u_xlat12 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat8.xyzy;
                u_xlat63.xy = u_xlat0.xy * _MainLightShadowmapSize.xy + u_xlat8.wy;
                u_xlat8.x = u_xlat6.x;
                u_xlat0.xy = u_xlat0.xy * _MainLightShadowmapSize.xy + u_xlat8.xy;
                u_xlat6 = u_xlat7.xxxx * u_xlat11;
                u_xlat8 = u_xlat7.yyyy * u_xlat11;
                u_xlat18 = u_xlat7.zzzz * u_xlat11;
                u_xlat7 = u_xlat7.wwww * u_xlat11;
                vec3 txVec13 = vec3(u_xlat13.xy,u_xlat5.z);
                u_xlat16_68 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec13, 0.0);
                vec3 txVec14 = vec3(u_xlat13.zw,u_xlat5.z);
                u_xlat16_69 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec14, 0.0);
                u_xlat69 = u_xlat16_69 * u_xlat6.y;
                u_xlat68 = u_xlat6.x * u_xlat16_68 + u_xlat69;
                vec3 txVec15 = vec3(u_xlat44.xy,u_xlat5.z);
                u_xlat16_44 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec15, 0.0);
                u_xlat44.x = u_xlat6.z * u_xlat16_44 + u_xlat68;
                vec3 txVec16 = vec3(u_xlat16.xy,u_xlat5.z);
                u_xlat16_66 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec16, 0.0);
                u_xlat44.x = u_xlat6.w * u_xlat16_66 + u_xlat44.x;
                vec3 txVec17 = vec3(u_xlat14.xy,u_xlat5.z);
                u_xlat16_66 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec17, 0.0);
                u_xlat44.x = u_xlat8.x * u_xlat16_66 + u_xlat44.x;
                vec3 txVec18 = vec3(u_xlat14.zw,u_xlat5.z);
                u_xlat16_66 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec18, 0.0);
                u_xlat44.x = u_xlat8.y * u_xlat16_66 + u_xlat44.x;
                vec3 txVec19 = vec3(u_xlat15.xy,u_xlat5.z);
                u_xlat16_66 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec19, 0.0);
                u_xlat44.x = u_xlat8.z * u_xlat16_66 + u_xlat44.x;
                vec3 txVec20 = vec3(u_xlat16.zw,u_xlat5.z);
                u_xlat16_66 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec20, 0.0);
                u_xlat44.x = u_xlat8.w * u_xlat16_66 + u_xlat44.x;
                vec3 txVec21 = vec3(u_xlat17.xy,u_xlat5.z);
                u_xlat16_66 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec21, 0.0);
                u_xlat44.x = u_xlat18.x * u_xlat16_66 + u_xlat44.x;
                vec3 txVec22 = vec3(u_xlat17.zw,u_xlat5.z);
                u_xlat16_66 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec22, 0.0);
                u_xlat44.x = u_xlat18.y * u_xlat16_66 + u_xlat44.x;
                vec3 txVec23 = vec3(u_xlat59.xy,u_xlat5.z);
                u_xlat16_66 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec23, 0.0);
                u_xlat44.x = u_xlat18.z * u_xlat16_66 + u_xlat44.x;
                vec3 txVec24 = vec3(u_xlat19.xy,u_xlat5.z);
                u_xlat16_66 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec24, 0.0);
                u_xlat44.x = u_xlat18.w * u_xlat16_66 + u_xlat44.x;
                vec3 txVec25 = vec3(u_xlat12.xy,u_xlat5.z);
                u_xlat16_66 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec25, 0.0);
                u_xlat44.x = u_xlat7.x * u_xlat16_66 + u_xlat44.x;
                vec3 txVec26 = vec3(u_xlat12.zw,u_xlat5.z);
                u_xlat16_66 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec26, 0.0);
                u_xlat44.x = u_xlat7.y * u_xlat16_66 + u_xlat44.x;
                vec3 txVec27 = vec3(u_xlat63.xy,u_xlat5.z);
                u_xlat16_66 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec27, 0.0);
                u_xlat44.x = u_xlat7.z * u_xlat16_66 + u_xlat44.x;
                vec3 txVec28 = vec3(u_xlat0.xy,u_xlat5.z);
                u_xlat16_0.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec28, 0.0);
                u_xlat54 = u_xlat7.w * u_xlat16_0.x + u_xlat44.x;
                u_xlat16_54 = u_xlat54;
            }
        }
    } else {
        vec3 txVec29 = vec3(u_xlat5.xy,u_xlat5.z);
        u_xlat16_54 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec29, 0.0);
        u_xlat16_54 = u_xlat16_54;
    }
    u_xlat16_76 = (-_MainLightShadowParams.x) + 1.0;
    u_xlat16_54 = u_xlat16_54 * _MainLightShadowParams.x + u_xlat16_76;
    u_xlatb0 = 0.0>=u_xlat5.z;
    u_xlatb22 = u_xlat5.z>=1.0;
    u_xlatb0 = u_xlatb22 || u_xlatb0;
    u_xlat16_54 = (u_xlatb0) ? 1.0 : u_xlat16_54;
    u_xlat0.xyz = vs_TEXCOORD1.xyz + (-_WorldSpaceCameraPos.xyz);
    u_xlat0.x = dot(u_xlat0.xyz, u_xlat0.xyz);
    u_xlat0.x = u_xlat0.x * _MainLightShadowParams.z + _MainLightShadowParams.w;
    u_xlat0.x = clamp(u_xlat0.x, 0.0, 1.0);
    u_xlat16_76 = (-u_xlat16_54) + 1.0;
    u_xlat16_54 = u_xlat0.x * u_xlat16_76 + u_xlat16_54;
    u_xlat16_76 = dot((-u_xlat16_4.xyz), u_xlat3.xyz);
    u_xlat16_76 = u_xlat16_76 + u_xlat16_76;
    u_xlat16_20.xyz = u_xlat3.xyz * (-vec3(u_xlat16_76)) + (-u_xlat16_4.xyz);
    u_xlat16_76 = dot(u_xlat3.xyz, u_xlat16_4.xyz);
    u_xlat16_76 = clamp(u_xlat16_76, 0.0, 1.0);
    u_xlat16_76 = (-u_xlat16_76) + 1.0;
    u_xlat16_76 = u_xlat16_76 * u_xlat16_76;
    u_xlat16_76 = u_xlat16_76 * u_xlat16_76;
    u_xlat16_86 = (-u_xlat16_67) * 0.699999988 + 1.70000005;
    u_xlat16_67 = u_xlat16_67 * u_xlat16_86;
    u_xlat16_67 = u_xlat16_67 * 6.0;
    u_xlat16_0 = textureLod(unity_SpecCube0, u_xlat16_20.xyz, u_xlat16_67);
    u_xlat16_67 = u_xlat16_0.w + -1.0;
    u_xlat16_67 = unity_SpecCube0_HDR.w * u_xlat16_67 + 1.0;
    u_xlat16_67 = max(u_xlat16_67, 0.0);
    u_xlat16_67 = log2(u_xlat16_67);
    u_xlat16_67 = u_xlat16_67 * unity_SpecCube0_HDR.y;
    u_xlat16_67 = exp2(u_xlat16_67);
    u_xlat16_67 = u_xlat16_67 * unity_SpecCube0_HDR.x;
    u_xlat16_20.xyz = u_xlat16_0.xyz * vec3(u_xlat16_67);
    u_xlat16_21.xy = vec2(u_xlat16_75) * vec2(u_xlat16_75) + vec2(-1.0, 1.0);
    u_xlat16_67 = float(1.0) / u_xlat16_21.y;
    u_xlat16_43.xyz = (-u_xlat16_9.xyz) + vec3(u_xlat16_70);
    u_xlat16_43.xyz = vec3(u_xlat16_76) * u_xlat16_43.xyz + u_xlat16_9.xyz;
    u_xlat0.xyz = vec3(u_xlat16_67) * u_xlat16_43.xyz;
    u_xlat16_20.xyz = u_xlat0.xyz * u_xlat16_20.xyz;
    u_xlat16_20.xyz = vs_TEXCOORD8.xyz * u_xlat16_1.xyz + u_xlat16_20.xyz;
    u_xlat0.x = u_xlat16_54 * unity_LightData.z;
    u_xlat16_67 = dot(u_xlat3.xyz, _MainLightPosition.xyz);
    u_xlat16_67 = clamp(u_xlat16_67, 0.0, 1.0);
    u_xlat0.x = u_xlat0.x * u_xlat16_67;
    u_xlat0.xyz = u_xlat0.xxx * _MainLightColor.xyz;
    u_xlat5.xyz = u_xlat16_4.xyz + _MainLightPosition.xyz;
    u_xlat66 = dot(u_xlat5.xyz, u_xlat5.xyz);
    u_xlat66 = max(u_xlat66, 1.17549435e-38);
    u_xlat66 = inversesqrt(u_xlat66);
    u_xlat5.xyz = vec3(u_xlat66) * u_xlat5.xyz;
    u_xlat66 = dot(u_xlat3.xyz, u_xlat5.xyz);
    u_xlat66 = clamp(u_xlat66, 0.0, 1.0);
    u_xlat68 = dot(_MainLightPosition.xyz, u_xlat5.xyz);
    u_xlat68 = clamp(u_xlat68, 0.0, 1.0);
    u_xlat66 = u_xlat66 * u_xlat66;
    u_xlat66 = u_xlat66 * u_xlat16_21.x + 1.00001001;
    u_xlat16_67 = u_xlat68 * u_xlat68;
    u_xlat66 = u_xlat66 * u_xlat66;
    u_xlat68 = max(u_xlat16_67, 0.100000001);
    u_xlat66 = u_xlat66 * u_xlat68;
    u_xlat66 = u_xlat16_32 * u_xlat66;
    u_xlat66 = u_xlat16_10 / u_xlat66;
    u_xlat16_67 = u_xlat66 + -6.10351562e-05;
    u_xlat16_67 = max(u_xlat16_67, 0.0);
    u_xlat16_67 = min(u_xlat16_67, 1000.0);
    u_xlat16_1.xyz = u_xlat16_9.xyz * vec3(u_xlat16_67) + u_xlat16_1.xyz;
    u_xlat16_1.xyz = u_xlat16_1.xyz * u_xlat0.xyz + u_xlat16_20.xyz;
    u_xlat16_1.xyz = u_xlat16_2.xyz * _EmissionColor.xyz + u_xlat16_1.xyz;
    SV_Target0.xyz = min(u_xlat16_1.xyz, vec3(65504.0, 65504.0, 65504.0));
    u_xlat16_1.x = min(_BaseColor.w, 65504.0);
    u_xlatb0 = _Surface==1.0;
    SV_Target0.w = (u_xlatb0) ? u_xlat16_1.x : 1.0;
    return;
}

#endif

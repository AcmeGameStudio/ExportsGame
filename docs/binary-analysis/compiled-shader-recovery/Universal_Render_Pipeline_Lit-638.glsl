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
out highp vec4 vs_TEXCOORD6;
out mediump vec3 vs_TEXCOORD8;
vec4 u_xlat0;
vec4 u_xlat1;
vec3 u_xlat2;
mediump vec4 u_xlat16_2;
mediump vec3 u_xlat16_3;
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
    u_xlat2.xyz = u_xlat0.yyy * hlslcc_mtx4x4_MainLightWorldToShadow[1].xyz;
    u_xlat2.xyz = hlslcc_mtx4x4_MainLightWorldToShadow[0].xyz * u_xlat0.xxx + u_xlat2.xyz;
    u_xlat2.xyz = hlslcc_mtx4x4_MainLightWorldToShadow[2].xyz * u_xlat0.zzz + u_xlat2.xyz;
    vs_TEXCOORD6.xyz = u_xlat2.xyz + hlslcc_mtx4x4_MainLightWorldToShadow[3].xyz;
    vs_TEXCOORD6.w = 0.0;
    u_xlat16_3.x = u_xlat1.y * u_xlat1.y;
    u_xlat16_3.x = u_xlat1.x * u_xlat1.x + (-u_xlat16_3.x);
    u_xlat16_2 = u_xlat1.yzzx * u_xlat1.xyzz;
    u_xlat16_4.x = dot(unity_SHBr, u_xlat16_2);
    u_xlat16_4.y = dot(unity_SHBg, u_xlat16_2);
    u_xlat16_4.z = dot(unity_SHBb, u_xlat16_2);
    u_xlat16_3.xyz = unity_SHC.xyz * u_xlat16_3.xxx + u_xlat16_4.xyz;
    u_xlat1.w = 1.0;
    u_xlat16_4.x = dot(unity_SHAr, u_xlat1);
    u_xlat16_4.y = dot(unity_SHAg, u_xlat1);
    u_xlat16_4.z = dot(unity_SHAb, u_xlat1);
    vs_TEXCOORD8.xyz = u_xlat16_3.xyz + u_xlat16_4.xyz;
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
in highp  vec4 vs_TEXCOORD6;
in mediump  vec3 vs_TEXCOORD8;
layout(location = 0) out mediump vec4 SV_Target0;
vec4 u_xlat0;
mediump vec4 u_xlat16_0;
bool u_xlatb0;
mediump vec3 u_xlat16_1;
mediump vec3 u_xlat16_2;
vec3 u_xlat3;
mediump vec3 u_xlat16_4;
mediump vec3 u_xlat16_5;
mediump float u_xlat16_6;
vec4 u_xlat7;
mediump vec4 u_xlat16_7;
vec4 u_xlat8;
mediump vec4 u_xlat16_8;
vec4 u_xlat9;
mediump vec4 u_xlat16_9;
vec4 u_xlat10;
mediump vec4 u_xlat16_10;
vec4 u_xlat11;
mediump vec4 u_xlat16_11;
vec4 u_xlat12;
mediump vec4 u_xlat16_12;
vec4 u_xlat13;
vec4 u_xlat14;
vec4 u_xlat15;
vec4 u_xlat16;
mediump vec2 u_xlat16_16;
vec4 u_xlat17;
mediump vec3 u_xlat16_17;
vec2 u_xlat18;
mediump vec3 u_xlat16_19;
mediump vec2 u_xlat16_20;
float u_xlat21;
mediump float u_xlat16_21;
bool u_xlatb21;
mediump float u_xlat16_27;
mediump vec3 u_xlat16_29;
mediump vec3 u_xlat16_41;
vec2 u_xlat42;
mediump float u_xlat16_42;
float u_xlat48;
mediump float u_xlat16_48;
mediump vec2 u_xlat16_51;
vec2 u_xlat56;
mediump vec2 u_xlat16_58;
vec2 u_xlat60;
float u_xlat63;
mediump float u_xlat16_63;
mediump float u_xlat16_64;
float u_xlat65;
mediump float u_xlat16_65;
bool u_xlatb65;
float u_xlat66;
mediump float u_xlat16_66;
mediump float u_xlat16_67;
mediump float u_xlat16_68;
mediump float u_xlat16_69;
mediump float u_xlat16_82;
void main()
{
    u_xlat16_0 = texture(_BaseMap, vs_TEXCOORD0.xy, _GlobalMipBias.x);
    u_xlat16_1.xyz = u_xlat16_0.xyz * _BaseColor.xyz;
    u_xlat16_2.xyz = texture(_EmissionMap, vs_TEXCOORD0.xy, _GlobalMipBias.x).xyz;
    u_xlatb65 = unity_OrthoParams.w==0.0;
    u_xlat3.xyz = (-vs_TEXCOORD1.xyz) + _WorldSpaceCameraPos.xyz;
    u_xlat66 = dot(u_xlat3.xyz, u_xlat3.xyz);
    u_xlat66 = inversesqrt(u_xlat66);
    u_xlat3.xyz = vec3(u_xlat66) * u_xlat3.xyz;
    u_xlat16_4.x = (u_xlatb65) ? u_xlat3.x : hlslcc_mtx4x4unity_MatrixV[0].z;
    u_xlat16_4.y = (u_xlatb65) ? u_xlat3.y : hlslcc_mtx4x4unity_MatrixV[1].z;
    u_xlat16_4.z = (u_xlatb65) ? u_xlat3.z : hlslcc_mtx4x4unity_MatrixV[2].z;
    u_xlat65 = dot(vs_TEXCOORD2.xyz, vs_TEXCOORD2.xyz);
    u_xlat65 = inversesqrt(u_xlat65);
    u_xlat3.xyz = vec3(u_xlat65) * vs_TEXCOORD2.xyz;
    u_xlat16_64 = (-_Metallic) * 0.959999979 + 0.959999979;
    u_xlat16_67 = u_xlat16_0.w * _Smoothness + (-u_xlat16_64);
    u_xlat16_1.xyz = vec3(u_xlat16_64) * u_xlat16_1.xyz;
    u_xlat16_5.xyz = u_xlat16_0.xyz * _BaseColor.xyz + vec3(-0.0399999991, -0.0399999991, -0.0399999991);
    u_xlat16_5.xyz = vec3(vec3(_Metallic, _Metallic, _Metallic)) * u_xlat16_5.xyz + vec3(0.0399999991, 0.0399999991, 0.0399999991);
    u_xlat16_64 = (-u_xlat16_0.w) * _Smoothness + 1.0;
    u_xlat16_68 = u_xlat16_64 * u_xlat16_64;
    u_xlat16_68 = max(u_xlat16_68, 0.0078125);
    u_xlat16_6 = u_xlat16_68 * u_xlat16_68;
    u_xlat16_67 = u_xlat16_67 + 1.0;
    u_xlat16_67 = clamp(u_xlat16_67, 0.0, 1.0);
    u_xlat16_27 = u_xlat16_68 * 4.0 + 2.0;
    u_xlatb0 = 0.0<_MainLightShadowParams.y;
    if(u_xlatb0){
        u_xlatb0 = _MainLightShadowParams.y==1.0;
        if(u_xlatb0){
            u_xlat0 = vs_TEXCOORD6.xyxy + _MainLightShadowOffset0;
            vec3 txVec0 = vec3(u_xlat0.xy,vs_TEXCOORD6.z);
            u_xlat16_7.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec0, 0.0);
            vec3 txVec1 = vec3(u_xlat0.zw,vs_TEXCOORD6.z);
            u_xlat16_7.y = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec1, 0.0);
            u_xlat0 = vs_TEXCOORD6.xyxy + _MainLightShadowOffset1;
            vec3 txVec2 = vec3(u_xlat0.xy,vs_TEXCOORD6.z);
            u_xlat16_7.z = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec2, 0.0);
            vec3 txVec3 = vec3(u_xlat0.zw,vs_TEXCOORD6.z);
            u_xlat16_7.w = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec3, 0.0);
            u_xlat16_48 = dot(u_xlat16_7, vec4(0.25, 0.25, 0.25, 0.25));
        } else {
            u_xlatb0 = _MainLightShadowParams.y==2.0;
            if(u_xlatb0){
                u_xlat0.xy = vs_TEXCOORD6.xy * _MainLightShadowmapSize.zw + vec2(0.5, 0.5);
                u_xlat0.xy = floor(u_xlat0.xy);
                u_xlat42.xy = vs_TEXCOORD6.xy * _MainLightShadowmapSize.zw + (-u_xlat0.xy);
                u_xlat16_7 = u_xlat42.xxyy + vec4(0.5, 1.0, 0.5, 1.0);
                u_xlat16_8 = u_xlat16_7.xxzz * u_xlat16_7.xxzz;
                u_xlat16_29.xz = u_xlat16_8.yw * vec2(0.0799999982, 0.0799999982);
                u_xlat16_8.xz = u_xlat16_8.xz * vec2(0.5, 0.5) + (-u_xlat42.xy);
                u_xlat16_9.xy = (-u_xlat42.xy) + vec2(1.0, 1.0);
                u_xlat16_51.xy = min(u_xlat42.xy, vec2(0.0, 0.0));
                u_xlat16_51.xy = (-u_xlat16_51.xy) * u_xlat16_51.xy + u_xlat16_9.xy;
                u_xlat16_10.xy = max(u_xlat42.xy, vec2(0.0, 0.0));
                u_xlat16_10.xy = (-u_xlat16_10.xy) * u_xlat16_10.xy + u_xlat16_7.yw;
                u_xlat16_51.xy = u_xlat16_51.xy + vec2(1.0, 1.0);
                u_xlat16_10.xy = u_xlat16_10.xy + vec2(1.0, 1.0);
                u_xlat16_11.xy = u_xlat16_8.xz * vec2(0.159999996, 0.159999996);
                u_xlat16_12.xy = u_xlat16_9.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_9.xy = u_xlat16_51.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_10.xy = u_xlat16_10.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_8.xz = u_xlat16_7.yw * vec2(0.159999996, 0.159999996);
                u_xlat16_11.z = u_xlat16_9.x;
                u_xlat16_11.w = u_xlat16_8.x;
                u_xlat16_12.z = u_xlat16_10.x;
                u_xlat16_12.w = u_xlat16_29.x;
                u_xlat7 = u_xlat16_11.zwxz + u_xlat16_12.zwxz;
                u_xlat16_9.z = u_xlat16_11.y;
                u_xlat16_9.w = u_xlat16_8.z;
                u_xlat16_10.z = u_xlat16_12.y;
                u_xlat16_10.w = u_xlat16_29.z;
                u_xlat13.xyz = u_xlat16_9.zyw + u_xlat16_10.zyw;
                u_xlat14.xyz = u_xlat16_12.xzw / u_xlat7.zwy;
                u_xlat14.xyz = u_xlat14.xyz + vec3(-2.5, -0.5, 1.5);
                u_xlat15.xyz = u_xlat16_10.zyw / u_xlat13.xyz;
                u_xlat15.xyz = u_xlat15.xyz + vec3(-2.5, -0.5, 1.5);
                u_xlat8.xyz = u_xlat14.yxz * _MainLightShadowmapSize.xxx;
                u_xlat9.xyz = u_xlat15.xyz * _MainLightShadowmapSize.yyy;
                u_xlat8.w = u_xlat9.x;
                u_xlat10 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat8.ywxw;
                u_xlat42.xy = u_xlat0.xy * _MainLightShadowmapSize.xy + u_xlat8.zw;
                u_xlat9.w = u_xlat8.y;
                u_xlat8.yw = u_xlat9.yz;
                u_xlat11 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat8.xyzy;
                u_xlat9 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat9.wywz;
                u_xlat8 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat8.xwzw;
                u_xlat12 = u_xlat7.zwyz * u_xlat13.xxxy;
                u_xlat14 = u_xlat7 * u_xlat13.yyzz;
                u_xlat0.x = u_xlat7.y * u_xlat13.z;
                vec3 txVec4 = vec3(u_xlat10.xy,vs_TEXCOORD6.z);
                u_xlat16_21 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec4, 0.0);
                vec3 txVec5 = vec3(u_xlat10.zw,vs_TEXCOORD6.z);
                u_xlat16_65 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec5, 0.0);
                u_xlat65 = u_xlat16_65 * u_xlat12.y;
                u_xlat21 = u_xlat12.x * u_xlat16_21 + u_xlat65;
                vec3 txVec6 = vec3(u_xlat42.xy,vs_TEXCOORD6.z);
                u_xlat16_42 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec6, 0.0);
                u_xlat21 = u_xlat12.z * u_xlat16_42 + u_xlat21;
                vec3 txVec7 = vec3(u_xlat9.xy,vs_TEXCOORD6.z);
                u_xlat16_42 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec7, 0.0);
                u_xlat21 = u_xlat12.w * u_xlat16_42 + u_xlat21;
                vec3 txVec8 = vec3(u_xlat11.xy,vs_TEXCOORD6.z);
                u_xlat16_42 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec8, 0.0);
                u_xlat21 = u_xlat14.x * u_xlat16_42 + u_xlat21;
                vec3 txVec9 = vec3(u_xlat11.zw,vs_TEXCOORD6.z);
                u_xlat16_42 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec9, 0.0);
                u_xlat21 = u_xlat14.y * u_xlat16_42 + u_xlat21;
                vec3 txVec10 = vec3(u_xlat9.zw,vs_TEXCOORD6.z);
                u_xlat16_42 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec10, 0.0);
                u_xlat21 = u_xlat14.z * u_xlat16_42 + u_xlat21;
                vec3 txVec11 = vec3(u_xlat8.xy,vs_TEXCOORD6.z);
                u_xlat16_42 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec11, 0.0);
                u_xlat21 = u_xlat14.w * u_xlat16_42 + u_xlat21;
                vec3 txVec12 = vec3(u_xlat8.zw,vs_TEXCOORD6.z);
                u_xlat16_42 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec12, 0.0);
                u_xlat48 = u_xlat0.x * u_xlat16_42 + u_xlat21;
                u_xlat16_48 = u_xlat48;
            } else {
                u_xlat0.xy = vs_TEXCOORD6.xy * _MainLightShadowmapSize.zw + vec2(0.5, 0.5);
                u_xlat0.xy = floor(u_xlat0.xy);
                u_xlat42.xy = vs_TEXCOORD6.xy * _MainLightShadowmapSize.zw + (-u_xlat0.xy);
                u_xlat16_7 = u_xlat42.xxxy + vec4(0.5, 1.0, 2.0, 0.5);
                u_xlat16_8 = u_xlat16_7.xxww * u_xlat16_7.xxww;
                u_xlat16_9.yw = u_xlat16_8.yw * vec2(0.0408160016, 0.0408160016);
                u_xlat16_16.xy = u_xlat16_8.xz * vec2(0.5, 0.5) + (-u_xlat42.xy);
                u_xlat16_8 = (-u_xlat42.xxyy) + vec4(1.0, 2.0, 1.0, 2.0);
                u_xlat16_58.xy = min(u_xlat42.xy, vec2(0.0, 0.0));
                u_xlat16_58.xy = (-u_xlat16_58.xy) * u_xlat16_58.xy + u_xlat16_8.xz;
                u_xlat16_17.xy = max(u_xlat42.xy, vec2(0.0, 0.0));
                u_xlat16_69 = (-u_xlat16_17.x) * u_xlat16_17.x + u_xlat16_7.y;
                u_xlat16_58.xy = u_xlat16_58.xy + vec2(2.0, 2.0);
                u_xlat16_69 = u_xlat16_69 + 2.0;
                u_xlat16_10.z = u_xlat16_69 * 0.0816320032;
                u_xlat16_7.xz = u_xlat16_7.yz * vec2(0.0816320032, 0.0816320032);
                u_xlat16_17.xz = u_xlat42.yy + vec2(2.0, 1.0);
                u_xlat16_69 = (-u_xlat16_17.y) * u_xlat16_17.y + u_xlat16_17.z;
                u_xlat16_11.xy = u_xlat16_16.yx * vec2(0.0816320032, 0.0816320032);
                u_xlat16_8 = u_xlat16_8 * vec4(0.0816320032, 0.0816320032, 0.0816320032, 0.0816320032);
                u_xlat16_16.xy = u_xlat16_58.xy * vec2(0.0816320032, 0.0816320032);
                u_xlat16_69 = u_xlat16_69 + 2.0;
                u_xlat16_11.z = u_xlat16_69 * 0.0816320032;
                u_xlat16_9.xz = u_xlat16_17.zx * vec2(0.0816320032, 0.0816320032);
                u_xlat16_10.x = u_xlat16_11.y;
                u_xlat16_10.y = u_xlat16_8.y;
                u_xlat16_10.w = u_xlat16_7.x;
                u_xlat16_7.x = u_xlat16_8.x;
                u_xlat16_7.y = u_xlat16_16.x;
                u_xlat16_7.w = u_xlat16_9.y;
                u_xlat10 = u_xlat16_7 + u_xlat16_10;
                u_xlat16_11.y = u_xlat16_8.w;
                u_xlat16_11.w = u_xlat16_9.x;
                u_xlat16_9.x = u_xlat16_8.z;
                u_xlat16_9.y = u_xlat16_16.y;
                u_xlat8 = u_xlat16_9 + u_xlat16_11;
                u_xlat7 = u_xlat16_7 / u_xlat10;
                u_xlat7 = u_xlat7 + vec4(-3.5, -1.5, 0.5, 2.5);
                u_xlat9 = u_xlat16_9 / u_xlat8;
                u_xlat9 = u_xlat9 + vec4(-3.5, -1.5, 0.5, 2.5);
                u_xlat7 = u_xlat7.wxyz * _MainLightShadowmapSize.xxxx;
                u_xlat9 = u_xlat9.xwyz * _MainLightShadowmapSize.yyyy;
                u_xlat11.xzw = u_xlat7.yzw;
                u_xlat11.y = u_xlat9.x;
                u_xlat12 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat11.xyzy;
                u_xlat42.xy = u_xlat0.xy * _MainLightShadowmapSize.xy + u_xlat11.wy;
                u_xlat7.y = u_xlat11.y;
                u_xlat11.y = u_xlat9.z;
                u_xlat13 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat11.xyzy;
                u_xlat14.xy = u_xlat0.xy * _MainLightShadowmapSize.xy + u_xlat11.wy;
                u_xlat7.z = u_xlat11.y;
                u_xlat15 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat7.xyxz;
                u_xlat11.y = u_xlat9.w;
                u_xlat16 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat11.xyzy;
                u_xlat56.xy = u_xlat0.xy * _MainLightShadowmapSize.xy + u_xlat11.wy;
                u_xlat7.w = u_xlat11.y;
                u_xlat18.xy = u_xlat0.xy * _MainLightShadowmapSize.xy + u_xlat7.xw;
                u_xlat9.xzw = u_xlat11.xzw;
                u_xlat11 = u_xlat0.xyxy * _MainLightShadowmapSize.xyxy + u_xlat9.xyzy;
                u_xlat60.xy = u_xlat0.xy * _MainLightShadowmapSize.xy + u_xlat9.wy;
                u_xlat9.x = u_xlat7.x;
                u_xlat0.xy = u_xlat0.xy * _MainLightShadowmapSize.xy + u_xlat9.xy;
                u_xlat7 = u_xlat8.xxxx * u_xlat10;
                u_xlat9 = u_xlat8.yyyy * u_xlat10;
                u_xlat17 = u_xlat8.zzzz * u_xlat10;
                u_xlat8 = u_xlat8.wwww * u_xlat10;
                vec3 txVec13 = vec3(u_xlat12.xy,vs_TEXCOORD6.z);
                u_xlat16_65 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec13, 0.0);
                vec3 txVec14 = vec3(u_xlat12.zw,vs_TEXCOORD6.z);
                u_xlat16_66 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec14, 0.0);
                u_xlat66 = u_xlat16_66 * u_xlat7.y;
                u_xlat65 = u_xlat7.x * u_xlat16_65 + u_xlat66;
                vec3 txVec15 = vec3(u_xlat42.xy,vs_TEXCOORD6.z);
                u_xlat16_42 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec15, 0.0);
                u_xlat42.x = u_xlat7.z * u_xlat16_42 + u_xlat65;
                vec3 txVec16 = vec3(u_xlat15.xy,vs_TEXCOORD6.z);
                u_xlat16_63 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec16, 0.0);
                u_xlat42.x = u_xlat7.w * u_xlat16_63 + u_xlat42.x;
                vec3 txVec17 = vec3(u_xlat13.xy,vs_TEXCOORD6.z);
                u_xlat16_63 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec17, 0.0);
                u_xlat42.x = u_xlat9.x * u_xlat16_63 + u_xlat42.x;
                vec3 txVec18 = vec3(u_xlat13.zw,vs_TEXCOORD6.z);
                u_xlat16_63 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec18, 0.0);
                u_xlat42.x = u_xlat9.y * u_xlat16_63 + u_xlat42.x;
                vec3 txVec19 = vec3(u_xlat14.xy,vs_TEXCOORD6.z);
                u_xlat16_63 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec19, 0.0);
                u_xlat42.x = u_xlat9.z * u_xlat16_63 + u_xlat42.x;
                vec3 txVec20 = vec3(u_xlat15.zw,vs_TEXCOORD6.z);
                u_xlat16_63 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec20, 0.0);
                u_xlat42.x = u_xlat9.w * u_xlat16_63 + u_xlat42.x;
                vec3 txVec21 = vec3(u_xlat16.xy,vs_TEXCOORD6.z);
                u_xlat16_63 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec21, 0.0);
                u_xlat42.x = u_xlat17.x * u_xlat16_63 + u_xlat42.x;
                vec3 txVec22 = vec3(u_xlat16.zw,vs_TEXCOORD6.z);
                u_xlat16_63 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec22, 0.0);
                u_xlat42.x = u_xlat17.y * u_xlat16_63 + u_xlat42.x;
                vec3 txVec23 = vec3(u_xlat56.xy,vs_TEXCOORD6.z);
                u_xlat16_63 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec23, 0.0);
                u_xlat42.x = u_xlat17.z * u_xlat16_63 + u_xlat42.x;
                vec3 txVec24 = vec3(u_xlat18.xy,vs_TEXCOORD6.z);
                u_xlat16_63 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec24, 0.0);
                u_xlat42.x = u_xlat17.w * u_xlat16_63 + u_xlat42.x;
                vec3 txVec25 = vec3(u_xlat11.xy,vs_TEXCOORD6.z);
                u_xlat16_63 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec25, 0.0);
                u_xlat42.x = u_xlat8.x * u_xlat16_63 + u_xlat42.x;
                vec3 txVec26 = vec3(u_xlat11.zw,vs_TEXCOORD6.z);
                u_xlat16_63 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec26, 0.0);
                u_xlat42.x = u_xlat8.y * u_xlat16_63 + u_xlat42.x;
                vec3 txVec27 = vec3(u_xlat60.xy,vs_TEXCOORD6.z);
                u_xlat16_63 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec27, 0.0);
                u_xlat42.x = u_xlat8.z * u_xlat16_63 + u_xlat42.x;
                vec3 txVec28 = vec3(u_xlat0.xy,vs_TEXCOORD6.z);
                u_xlat16_0.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec28, 0.0);
                u_xlat48 = u_xlat8.w * u_xlat16_0.x + u_xlat42.x;
                u_xlat16_48 = u_xlat48;
            }
        }
    } else {
        vec3 txVec29 = vec3(vs_TEXCOORD6.xy,vs_TEXCOORD6.z);
        u_xlat16_48 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec29, 0.0);
        u_xlat16_48 = u_xlat16_48;
    }
    u_xlat16_69 = (-_MainLightShadowParams.x) + 1.0;
    u_xlat16_48 = u_xlat16_48 * _MainLightShadowParams.x + u_xlat16_69;
    u_xlatb0 = 0.0>=vs_TEXCOORD6.z;
    u_xlatb21 = vs_TEXCOORD6.z>=1.0;
    u_xlatb0 = u_xlatb21 || u_xlatb0;
    u_xlat16_48 = (u_xlatb0) ? 1.0 : u_xlat16_48;
    u_xlat0.xyz = vs_TEXCOORD1.xyz + (-_WorldSpaceCameraPos.xyz);
    u_xlat0.x = dot(u_xlat0.xyz, u_xlat0.xyz);
    u_xlat0.x = u_xlat0.x * _MainLightShadowParams.z + _MainLightShadowParams.w;
    u_xlat0.x = clamp(u_xlat0.x, 0.0, 1.0);
    u_xlat16_69 = (-u_xlat16_48) + 1.0;
    u_xlat16_48 = u_xlat0.x * u_xlat16_69 + u_xlat16_48;
    u_xlat16_69 = dot((-u_xlat16_4.xyz), u_xlat3.xyz);
    u_xlat16_69 = u_xlat16_69 + u_xlat16_69;
    u_xlat16_19.xyz = u_xlat3.xyz * (-vec3(u_xlat16_69)) + (-u_xlat16_4.xyz);
    u_xlat16_69 = dot(u_xlat3.xyz, u_xlat16_4.xyz);
    u_xlat16_69 = clamp(u_xlat16_69, 0.0, 1.0);
    u_xlat16_69 = (-u_xlat16_69) + 1.0;
    u_xlat16_69 = u_xlat16_69 * u_xlat16_69;
    u_xlat16_69 = u_xlat16_69 * u_xlat16_69;
    u_xlat16_82 = (-u_xlat16_64) * 0.699999988 + 1.70000005;
    u_xlat16_64 = u_xlat16_64 * u_xlat16_82;
    u_xlat16_64 = u_xlat16_64 * 6.0;
    u_xlat16_0 = textureLod(unity_SpecCube0, u_xlat16_19.xyz, u_xlat16_64);
    u_xlat16_64 = u_xlat16_0.w + -1.0;
    u_xlat16_64 = unity_SpecCube0_HDR.w * u_xlat16_64 + 1.0;
    u_xlat16_64 = max(u_xlat16_64, 0.0);
    u_xlat16_64 = log2(u_xlat16_64);
    u_xlat16_64 = u_xlat16_64 * unity_SpecCube0_HDR.y;
    u_xlat16_64 = exp2(u_xlat16_64);
    u_xlat16_64 = u_xlat16_64 * unity_SpecCube0_HDR.x;
    u_xlat16_19.xyz = u_xlat16_0.xyz * vec3(u_xlat16_64);
    u_xlat16_20.xy = vec2(u_xlat16_68) * vec2(u_xlat16_68) + vec2(-1.0, 1.0);
    u_xlat16_64 = float(1.0) / u_xlat16_20.y;
    u_xlat16_41.xyz = (-u_xlat16_5.xyz) + vec3(u_xlat16_67);
    u_xlat16_41.xyz = vec3(u_xlat16_69) * u_xlat16_41.xyz + u_xlat16_5.xyz;
    u_xlat0.xyz = vec3(u_xlat16_64) * u_xlat16_41.xyz;
    u_xlat16_19.xyz = u_xlat0.xyz * u_xlat16_19.xyz;
    u_xlat16_19.xyz = vs_TEXCOORD8.xyz * u_xlat16_1.xyz + u_xlat16_19.xyz;
    u_xlat0.x = u_xlat16_48 * unity_LightData.z;
    u_xlat16_64 = dot(u_xlat3.xyz, _MainLightPosition.xyz);
    u_xlat16_64 = clamp(u_xlat16_64, 0.0, 1.0);
    u_xlat0.x = u_xlat0.x * u_xlat16_64;
    u_xlat0.xyz = u_xlat0.xxx * _MainLightColor.xyz;
    u_xlat13.xyz = u_xlat16_4.xyz + _MainLightPosition.xyz;
    u_xlat63 = dot(u_xlat13.xyz, u_xlat13.xyz);
    u_xlat63 = max(u_xlat63, 1.17549435e-38);
    u_xlat63 = inversesqrt(u_xlat63);
    u_xlat13.xyz = vec3(u_xlat63) * u_xlat13.xyz;
    u_xlat63 = dot(u_xlat3.xyz, u_xlat13.xyz);
    u_xlat63 = clamp(u_xlat63, 0.0, 1.0);
    u_xlat65 = dot(_MainLightPosition.xyz, u_xlat13.xyz);
    u_xlat65 = clamp(u_xlat65, 0.0, 1.0);
    u_xlat63 = u_xlat63 * u_xlat63;
    u_xlat63 = u_xlat63 * u_xlat16_20.x + 1.00001001;
    u_xlat16_64 = u_xlat65 * u_xlat65;
    u_xlat63 = u_xlat63 * u_xlat63;
    u_xlat65 = max(u_xlat16_64, 0.100000001);
    u_xlat63 = u_xlat63 * u_xlat65;
    u_xlat63 = u_xlat16_27 * u_xlat63;
    u_xlat63 = u_xlat16_6 / u_xlat63;
    u_xlat16_64 = u_xlat63 + -6.10351562e-05;
    u_xlat16_64 = max(u_xlat16_64, 0.0);
    u_xlat16_64 = min(u_xlat16_64, 1000.0);
    u_xlat16_1.xyz = u_xlat16_5.xyz * vec3(u_xlat16_64) + u_xlat16_1.xyz;
    u_xlat16_1.xyz = u_xlat16_1.xyz * u_xlat0.xyz + u_xlat16_19.xyz;
    u_xlat16_1.xyz = u_xlat16_2.xyz * _EmissionColor.xyz + u_xlat16_1.xyz;
    SV_Target0.xyz = min(u_xlat16_1.xyz, vec3(65504.0, 65504.0, 65504.0));
    u_xlat16_1.x = min(_BaseColor.w, 65504.0);
    u_xlatb0 = _Surface==1.0;
    SV_Target0.w = (u_xlatb0) ? u_xlat16_1.x : 1.0;
    return;
}

#endif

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
	UNITY_UNIFORM vec4 Xhlslcc_UnusedX_BaseMap_TexelSize;
	UNITY_UNIFORM mediump vec4                _BaseColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_SpecColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_EmissionColor;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_Cutoff;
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
out mediump vec3 vs_TEXCOORD2;
out mediump vec3 vs_TEXCOORD7;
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
    u_xlat15 = dot(u_xlat1.xyz, u_xlat1.xyz);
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
    vs_TEXCOORD7.xyz = u_xlat16_2.xyz + u_xlat16_3.xyz;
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
	UNITY_UNIFORM vec4 Xhlslcc_UnusedX_BaseMap_TexelSize;
	UNITY_UNIFORM mediump vec4                _BaseColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_SpecColor;
	UNITY_UNIFORM mediump vec4 Xhlslcc_UnusedX_EmissionColor;
	UNITY_UNIFORM mediump float Xhlslcc_UnusedX_Cutoff;
	UNITY_UNIFORM mediump float                _Surface;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_ST;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_TexelSize;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_MipInfo;
	UNITY_UNIFORM vec4 Xhlslcc_UnusedXunity_MipmapStreaming_DebugTex_StreamInfo;
#if HLSLCC_ENABLE_UNIFORM_BUFFERS
};
#endif
UNITY_LOCATION(0) uniform mediump sampler2D _BaseMap;
UNITY_LOCATION(1) uniform mediump sampler2D _MainLightShadowmapTexture;
UNITY_LOCATION(2) uniform mediump sampler2DShadow hlslcc_zcmp_MainLightShadowmapTexture;
in highp  vec2 vs_TEXCOORD0;
in highp  vec3 vs_TEXCOORD1;
in mediump  vec3 vs_TEXCOORD2;
in mediump  vec3 vs_TEXCOORD7;
layout(location = 0) out mediump vec4 SV_Target0;
mediump vec4 u_xlat16_0;
vec3 u_xlat1;
bool u_xlatb1;
vec4 u_xlat2;
bvec4 u_xlatb2;
vec4 u_xlat3;
mediump vec4 u_xlat16_3;
vec3 u_xlat4;
mediump vec4 u_xlat16_4;
vec4 u_xlat5;
mediump vec4 u_xlat16_5;
float u_xlat6;
mediump vec3 u_xlat16_6;
vec4 u_xlat7;
mediump vec4 u_xlat16_7;
vec4 u_xlat8;
mediump vec4 u_xlat16_8;
vec4 u_xlat9;
mediump vec4 u_xlat16_9;
vec4 u_xlat10;
mediump vec2 u_xlat16_10;
vec4 u_xlat11;
vec4 u_xlat12;
vec4 u_xlat13;
vec4 u_xlat14;
mediump vec2 u_xlat16_14;
vec4 u_xlat15;
mediump vec2 u_xlat16_15;
vec2 u_xlat16;
mediump vec2 u_xlat16_23;
vec2 u_xlat38;
mediump vec2 u_xlat16_41;
mediump vec2 u_xlat16_42;
vec2 u_xlat46;
mediump vec2 u_xlat16_48;
vec2 u_xlat50;
float u_xlat52;
mediump float u_xlat16_52;
int u_xlati52;
uint u_xlatu52;
bool u_xlatb52;
float u_xlat53;
mediump float u_xlat16_53;
mediump float u_xlat16_57;
void main()
{
    u_xlat16_0 = texture(_BaseMap, vs_TEXCOORD0.xy, _GlobalMipBias.x);
    u_xlat16_0 = u_xlat16_0.wxyz * _BaseColor.wxyz;
    u_xlat1.x = dot(vs_TEXCOORD2.xyz, vs_TEXCOORD2.xyz);
    u_xlat1.x = inversesqrt(u_xlat1.x);
    u_xlat1.xyz = u_xlat1.xxx * vs_TEXCOORD2.xyz;
    u_xlat2.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres0.xyz);
    u_xlat3.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres1.xyz);
    u_xlat4.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres2.xyz);
    u_xlat5.xyz = vs_TEXCOORD1.xyz + (-_CascadeShadowSplitSpheres3.xyz);
    u_xlat2.x = dot(u_xlat2.xyz, u_xlat2.xyz);
    u_xlat2.y = dot(u_xlat3.xyz, u_xlat3.xyz);
    u_xlat2.z = dot(u_xlat4.xyz, u_xlat4.xyz);
    u_xlat2.w = dot(u_xlat5.xyz, u_xlat5.xyz);
    u_xlatb2 = lessThan(u_xlat2, _CascadeShadowSplitSphereRadii);
    u_xlat16_3.x = (u_xlatb2.x) ? float(1.0) : float(0.0);
    u_xlat16_3.y = (u_xlatb2.y) ? float(1.0) : float(0.0);
    u_xlat16_3.z = (u_xlatb2.z) ? float(1.0) : float(0.0);
    u_xlat16_3.w = (u_xlatb2.w) ? float(1.0) : float(0.0);
    u_xlat16_6.x = (u_xlatb2.x) ? float(-1.0) : float(-0.0);
    u_xlat16_6.y = (u_xlatb2.y) ? float(-1.0) : float(-0.0);
    u_xlat16_6.z = (u_xlatb2.z) ? float(-1.0) : float(-0.0);
    u_xlat16_6.xyz = u_xlat16_3.yzw + u_xlat16_6.xyz;
    u_xlat16_3.yzw = max(u_xlat16_6.xyz, vec3(0.0, 0.0, 0.0));
    u_xlat16_6.x = dot(u_xlat16_3, vec4(4.0, 3.0, 2.0, 1.0));
    u_xlat16_6.x = (-u_xlat16_6.x) + 4.0;
    u_xlatu52 = uint(u_xlat16_6.x);
    u_xlati52 = int(int(u_xlatu52) << (2 & int(0x1F)));
    u_xlat2.xyz = vs_TEXCOORD1.yyy * hlslcc_mtx4x4_MainLightWorldToShadow[(u_xlati52 + 1)].xyz;
    u_xlat2.xyz = hlslcc_mtx4x4_MainLightWorldToShadow[u_xlati52].xyz * vs_TEXCOORD1.xxx + u_xlat2.xyz;
    u_xlat2.xyz = hlslcc_mtx4x4_MainLightWorldToShadow[(u_xlati52 + 2)].xyz * vs_TEXCOORD1.zzz + u_xlat2.xyz;
    u_xlat2.xyz = u_xlat2.xyz + hlslcc_mtx4x4_MainLightWorldToShadow[(u_xlati52 + 3)].xyz;
    u_xlatb52 = 0.0<_MainLightShadowParams.y;
    if(u_xlatb52){
        u_xlatb52 = _MainLightShadowParams.y==1.0;
        if(u_xlatb52){
            u_xlat3 = u_xlat2.xyxy + _MainLightShadowOffset0;
            vec3 txVec0 = vec3(u_xlat3.xy,u_xlat2.z);
            u_xlat16_4.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec0, 0.0);
            vec3 txVec1 = vec3(u_xlat3.zw,u_xlat2.z);
            u_xlat16_4.y = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec1, 0.0);
            u_xlat3 = u_xlat2.xyxy + _MainLightShadowOffset1;
            vec3 txVec2 = vec3(u_xlat3.xy,u_xlat2.z);
            u_xlat16_4.z = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec2, 0.0);
            vec3 txVec3 = vec3(u_xlat3.zw,u_xlat2.z);
            u_xlat16_4.w = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec3, 0.0);
            u_xlat16_6.x = dot(u_xlat16_4, vec4(0.25, 0.25, 0.25, 0.25));
        } else {
            u_xlatb52 = _MainLightShadowParams.y==2.0;
            if(u_xlatb52){
                u_xlat4.xy = u_xlat2.xy * _MainLightShadowmapSize.zw + vec2(0.5, 0.5);
                u_xlat4.xy = floor(u_xlat4.xy);
                u_xlat38.xy = u_xlat2.xy * _MainLightShadowmapSize.zw + (-u_xlat4.xy);
                u_xlat16_3 = u_xlat38.xxyy + vec4(0.5, 1.0, 0.5, 1.0);
                u_xlat16_5 = u_xlat16_3.xxzz * u_xlat16_3.xxzz;
                u_xlat16_23.xy = u_xlat16_5.yw * vec2(0.0799999982, 0.0799999982);
                u_xlat16_7.xy = u_xlat16_5.xz * vec2(0.5, 0.5) + (-u_xlat38.xy);
                u_xlat16_41.xy = (-u_xlat38.xy) + vec2(1.0, 1.0);
                u_xlat16_8.xy = min(u_xlat38.xy, vec2(0.0, 0.0));
                u_xlat16_8.xy = (-u_xlat16_8.xy) * u_xlat16_8.xy + u_xlat16_41.xy;
                u_xlat16_42.xy = max(u_xlat38.xy, vec2(0.0, 0.0));
                u_xlat16_8.zw = (-u_xlat16_42.xy) * u_xlat16_42.xy + u_xlat16_3.yw;
                u_xlat16_8 = u_xlat16_8 + vec4(1.0, 1.0, 1.0, 1.0);
                u_xlat16_5.xy = u_xlat16_7.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_7.xy = u_xlat16_41.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_9.xy = u_xlat16_8.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_8.xy = u_xlat16_8.zw * vec2(0.159999996, 0.159999996);
                u_xlat16_10.xy = u_xlat16_3.yw * vec2(0.159999996, 0.159999996);
                u_xlat16_5.z = u_xlat16_9.x;
                u_xlat16_5.w = u_xlat16_10.x;
                u_xlat16_7.z = u_xlat16_8.x;
                u_xlat16_7.w = u_xlat16_23.x;
                u_xlat3 = u_xlat16_5.zwxz + u_xlat16_7.zwxz;
                u_xlat16_9.z = u_xlat16_5.y;
                u_xlat16_9.w = u_xlat16_10.y;
                u_xlat16_8.z = u_xlat16_7.y;
                u_xlat16_8.w = u_xlat16_23.y;
                u_xlat11.xyz = u_xlat16_8.zyw + u_xlat16_9.zyw;
                u_xlat12.xyz = u_xlat16_7.xzw / u_xlat3.zwy;
                u_xlat12.xyz = u_xlat12.xyz + vec3(-2.5, -0.5, 1.5);
                u_xlat13.xyz = u_xlat16_8.zyw / u_xlat11.xyz;
                u_xlat13.xyz = u_xlat13.xyz + vec3(-2.5, -0.5, 1.5);
                u_xlat5.xyz = u_xlat12.yxz * _MainLightShadowmapSize.xxx;
                u_xlat7.xyz = u_xlat13.xyz * _MainLightShadowmapSize.yyy;
                u_xlat5.w = u_xlat7.x;
                u_xlat8 = u_xlat4.xyxy * _MainLightShadowmapSize.xyxy + u_xlat5.ywxw;
                u_xlat38.xy = u_xlat4.xy * _MainLightShadowmapSize.xy + u_xlat5.zw;
                u_xlat7.w = u_xlat5.y;
                u_xlat5.yw = u_xlat7.yz;
                u_xlat9 = u_xlat4.xyxy * _MainLightShadowmapSize.xyxy + u_xlat5.xyzy;
                u_xlat7 = u_xlat4.xyxy * _MainLightShadowmapSize.xyxy + u_xlat7.wywz;
                u_xlat5 = u_xlat4.xyxy * _MainLightShadowmapSize.xyxy + u_xlat5.xwzw;
                u_xlat10 = u_xlat3.zwyz * u_xlat11.xxxy;
                u_xlat12 = u_xlat3 * u_xlat11.yyzz;
                u_xlat52 = u_xlat3.y * u_xlat11.z;
                vec3 txVec4 = vec3(u_xlat8.xy,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec4, 0.0);
                vec3 txVec5 = vec3(u_xlat8.zw,u_xlat2.z);
                u_xlat16_4.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec5, 0.0);
                u_xlat4.x = u_xlat16_4.x * u_xlat10.y;
                u_xlat53 = u_xlat10.x * u_xlat16_53 + u_xlat4.x;
                vec3 txVec6 = vec3(u_xlat38.xy,u_xlat2.z);
                u_xlat16_4.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec6, 0.0);
                u_xlat53 = u_xlat10.z * u_xlat16_4.x + u_xlat53;
                vec3 txVec7 = vec3(u_xlat7.xy,u_xlat2.z);
                u_xlat16_4.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec7, 0.0);
                u_xlat53 = u_xlat10.w * u_xlat16_4.x + u_xlat53;
                vec3 txVec8 = vec3(u_xlat9.xy,u_xlat2.z);
                u_xlat16_4.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec8, 0.0);
                u_xlat53 = u_xlat12.x * u_xlat16_4.x + u_xlat53;
                vec3 txVec9 = vec3(u_xlat9.zw,u_xlat2.z);
                u_xlat16_4.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec9, 0.0);
                u_xlat53 = u_xlat12.y * u_xlat16_4.x + u_xlat53;
                vec3 txVec10 = vec3(u_xlat7.zw,u_xlat2.z);
                u_xlat16_4.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec10, 0.0);
                u_xlat53 = u_xlat12.z * u_xlat16_4.x + u_xlat53;
                vec3 txVec11 = vec3(u_xlat5.xy,u_xlat2.z);
                u_xlat16_4.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec11, 0.0);
                u_xlat53 = u_xlat12.w * u_xlat16_4.x + u_xlat53;
                vec3 txVec12 = vec3(u_xlat5.zw,u_xlat2.z);
                u_xlat16_4.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec12, 0.0);
                u_xlat6 = u_xlat52 * u_xlat16_4.x + u_xlat53;
                u_xlat16_6.x = u_xlat6;
            } else {
                u_xlat4.xy = u_xlat2.xy * _MainLightShadowmapSize.zw + vec2(0.5, 0.5);
                u_xlat4.xy = floor(u_xlat4.xy);
                u_xlat38.xy = u_xlat2.xy * _MainLightShadowmapSize.zw + (-u_xlat4.xy);
                u_xlat16_3 = u_xlat38.xxxy + vec4(0.5, 1.0, 2.0, 0.5);
                u_xlat16_5 = u_xlat16_3.xxww * u_xlat16_3.xxww;
                u_xlat16_7.yw = u_xlat16_5.yw * vec2(0.0408160016, 0.0408160016);
                u_xlat16_23.xy = u_xlat16_5.xz * vec2(0.5, 0.5) + (-u_xlat38.xy);
                u_xlat16_5 = (-u_xlat38.xxyy) + vec4(1.0, 2.0, 1.0, 2.0);
                u_xlat16_14.xy = min(u_xlat38.xy, vec2(0.0, 0.0));
                u_xlat16_14.xy = (-u_xlat16_14.xy) * u_xlat16_14.xy + u_xlat16_5.xz;
                u_xlat16_48.xy = max(u_xlat38.xy, vec2(0.0, 0.0));
                u_xlat16_57 = (-u_xlat16_48.x) * u_xlat16_48.x + u_xlat16_3.y;
                u_xlat16_14.xy = u_xlat16_14.xy + vec2(2.0, 2.0);
                u_xlat16_57 = u_xlat16_57 + 2.0;
                u_xlat16_8.z = u_xlat16_57 * 0.0816320032;
                u_xlat16_3.xz = u_xlat16_3.yz * vec2(0.0816320032, 0.0816320032);
                u_xlat16_15.xy = u_xlat38.yy + vec2(2.0, 1.0);
                u_xlat16_57 = (-u_xlat16_48.y) * u_xlat16_48.y + u_xlat16_15.y;
                u_xlat16_9.xy = u_xlat16_23.yx * vec2(0.0816320032, 0.0816320032);
                u_xlat16_5 = u_xlat16_5 * vec4(0.0816320032, 0.0816320032, 0.0816320032, 0.0816320032);
                u_xlat16_23.xy = u_xlat16_14.xy * vec2(0.0816320032, 0.0816320032);
                u_xlat16_57 = u_xlat16_57 + 2.0;
                u_xlat16_9.z = u_xlat16_57 * 0.0816320032;
                u_xlat16_7.xz = u_xlat16_15.yx * vec2(0.0816320032, 0.0816320032);
                u_xlat16_8.x = u_xlat16_9.y;
                u_xlat16_8.y = u_xlat16_5.y;
                u_xlat16_8.w = u_xlat16_3.x;
                u_xlat16_3.x = u_xlat16_5.x;
                u_xlat16_3.y = u_xlat16_23.x;
                u_xlat16_3.w = u_xlat16_7.y;
                u_xlat8 = u_xlat16_3 + u_xlat16_8;
                u_xlat16_9.y = u_xlat16_5.w;
                u_xlat16_9.w = u_xlat16_7.x;
                u_xlat16_7.x = u_xlat16_5.z;
                u_xlat16_7.y = u_xlat16_23.y;
                u_xlat5 = u_xlat16_7 + u_xlat16_9;
                u_xlat3 = u_xlat16_3 / u_xlat8;
                u_xlat3 = u_xlat3 + vec4(-3.5, -1.5, 0.5, 2.5);
                u_xlat7 = u_xlat16_7 / u_xlat5;
                u_xlat7 = u_xlat7 + vec4(-3.5, -1.5, 0.5, 2.5);
                u_xlat3 = u_xlat3.wxyz * _MainLightShadowmapSize.xxxx;
                u_xlat7 = u_xlat7.xwyz * _MainLightShadowmapSize.yyyy;
                u_xlat9.xzw = u_xlat3.yzw;
                u_xlat9.y = u_xlat7.x;
                u_xlat10 = u_xlat4.xyxy * _MainLightShadowmapSize.xyxy + u_xlat9.xyzy;
                u_xlat38.xy = u_xlat4.xy * _MainLightShadowmapSize.xy + u_xlat9.wy;
                u_xlat3.y = u_xlat9.y;
                u_xlat9.y = u_xlat7.z;
                u_xlat11 = u_xlat4.xyxy * _MainLightShadowmapSize.xyxy + u_xlat9.xyzy;
                u_xlat12.xy = u_xlat4.xy * _MainLightShadowmapSize.xy + u_xlat9.wy;
                u_xlat3.z = u_xlat9.y;
                u_xlat13 = u_xlat4.xyxy * _MainLightShadowmapSize.xyxy + u_xlat3.xyxz;
                u_xlat9.y = u_xlat7.w;
                u_xlat14 = u_xlat4.xyxy * _MainLightShadowmapSize.xyxy + u_xlat9.xyzy;
                u_xlat46.xy = u_xlat4.xy * _MainLightShadowmapSize.xy + u_xlat9.wy;
                u_xlat3.w = u_xlat9.y;
                u_xlat16.xy = u_xlat4.xy * _MainLightShadowmapSize.xy + u_xlat3.xw;
                u_xlat7.xzw = u_xlat9.xzw;
                u_xlat9 = u_xlat4.xyxy * _MainLightShadowmapSize.xyxy + u_xlat7.xyzy;
                u_xlat50.xy = u_xlat4.xy * _MainLightShadowmapSize.xy + u_xlat7.wy;
                u_xlat7.x = u_xlat3.x;
                u_xlat4.xy = u_xlat4.xy * _MainLightShadowmapSize.xy + u_xlat7.xy;
                u_xlat3 = u_xlat5.xxxx * u_xlat8;
                u_xlat7 = u_xlat5.yyyy * u_xlat8;
                u_xlat15 = u_xlat5.zzzz * u_xlat8;
                u_xlat5 = u_xlat5.wwww * u_xlat8;
                vec3 txVec13 = vec3(u_xlat10.xy,u_xlat2.z);
                u_xlat16_52 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec13, 0.0);
                vec3 txVec14 = vec3(u_xlat10.zw,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec14, 0.0);
                u_xlat53 = u_xlat16_53 * u_xlat3.y;
                u_xlat52 = u_xlat3.x * u_xlat16_52 + u_xlat53;
                vec3 txVec15 = vec3(u_xlat38.xy,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec15, 0.0);
                u_xlat52 = u_xlat3.z * u_xlat16_53 + u_xlat52;
                vec3 txVec16 = vec3(u_xlat13.xy,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec16, 0.0);
                u_xlat52 = u_xlat3.w * u_xlat16_53 + u_xlat52;
                vec3 txVec17 = vec3(u_xlat11.xy,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec17, 0.0);
                u_xlat52 = u_xlat7.x * u_xlat16_53 + u_xlat52;
                vec3 txVec18 = vec3(u_xlat11.zw,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec18, 0.0);
                u_xlat52 = u_xlat7.y * u_xlat16_53 + u_xlat52;
                vec3 txVec19 = vec3(u_xlat12.xy,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec19, 0.0);
                u_xlat52 = u_xlat7.z * u_xlat16_53 + u_xlat52;
                vec3 txVec20 = vec3(u_xlat13.zw,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec20, 0.0);
                u_xlat52 = u_xlat7.w * u_xlat16_53 + u_xlat52;
                vec3 txVec21 = vec3(u_xlat14.xy,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec21, 0.0);
                u_xlat52 = u_xlat15.x * u_xlat16_53 + u_xlat52;
                vec3 txVec22 = vec3(u_xlat14.zw,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec22, 0.0);
                u_xlat52 = u_xlat15.y * u_xlat16_53 + u_xlat52;
                vec3 txVec23 = vec3(u_xlat46.xy,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec23, 0.0);
                u_xlat52 = u_xlat15.z * u_xlat16_53 + u_xlat52;
                vec3 txVec24 = vec3(u_xlat16.xy,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec24, 0.0);
                u_xlat52 = u_xlat15.w * u_xlat16_53 + u_xlat52;
                vec3 txVec25 = vec3(u_xlat9.xy,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec25, 0.0);
                u_xlat52 = u_xlat5.x * u_xlat16_53 + u_xlat52;
                vec3 txVec26 = vec3(u_xlat9.zw,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec26, 0.0);
                u_xlat52 = u_xlat5.y * u_xlat16_53 + u_xlat52;
                vec3 txVec27 = vec3(u_xlat50.xy,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec27, 0.0);
                u_xlat52 = u_xlat5.z * u_xlat16_53 + u_xlat52;
                vec3 txVec28 = vec3(u_xlat4.xy,u_xlat2.z);
                u_xlat16_53 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec28, 0.0);
                u_xlat6 = u_xlat5.w * u_xlat16_53 + u_xlat52;
                u_xlat16_6.x = u_xlat6;
            }
        }
    } else {
        vec3 txVec29 = vec3(u_xlat2.xy,u_xlat2.z);
        u_xlat16_6.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec29, 0.0);
        u_xlat16_6.x = u_xlat16_6.x;
    }
    u_xlat16_23.x = (-_MainLightShadowParams.x) + 1.0;
    u_xlat16_6.x = u_xlat16_6.x * _MainLightShadowParams.x + u_xlat16_23.x;
    u_xlatb52 = 0.0>=u_xlat2.z;
    u_xlatb2.x = u_xlat2.z>=1.0;
    u_xlatb52 = u_xlatb52 || u_xlatb2.x;
    u_xlat16_6.x = (u_xlatb52) ? 1.0 : u_xlat16_6.x;
    u_xlat2.xyz = vs_TEXCOORD1.xyz + (-_WorldSpaceCameraPos.xyz);
    u_xlat52 = dot(u_xlat2.xyz, u_xlat2.xyz);
    u_xlat52 = u_xlat52 * _MainLightShadowParams.z + _MainLightShadowParams.w;
    u_xlat52 = clamp(u_xlat52, 0.0, 1.0);
    u_xlat16_23.x = (-u_xlat16_6.x) + 1.0;
    u_xlat16_6.x = u_xlat52 * u_xlat16_23.x + u_xlat16_6.x;
    u_xlat52 = u_xlat16_6.x * unity_LightData.z;
    u_xlat2.xyz = vec3(u_xlat52) * _MainLightColor.xyz;
    u_xlat16_6.x = dot(u_xlat1.xyz, _MainLightPosition.xyz);
    u_xlat16_6.x = clamp(u_xlat16_6.x, 0.0, 1.0);
    u_xlat16_6.xyz = u_xlat2.xyz * u_xlat16_6.xxx;
    u_xlat16_6.xyz = u_xlat16_0.yzw * u_xlat16_6.xyz;
    SV_Target0.xyz = vs_TEXCOORD7.xyz * u_xlat16_0.yzw + u_xlat16_6.xyz;
    u_xlatb1 = _Surface==1.0;
    SV_Target0.w = (u_xlatb1) ? u_xlat16_0.x : 1.0;
    return;
}

#endif

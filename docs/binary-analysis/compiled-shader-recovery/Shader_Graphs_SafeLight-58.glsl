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
in highp vec3 in_POSITION0;
in highp vec3 in_NORMAL0;
in highp vec4 in_TANGENT0;
in highp vec4 in_TEXCOORD0;
out highp vec3 vs_INTERP2;
out highp vec4 vs_INTERP4;
highp vec4 vs_INTERP5;
out highp vec4 vs_INTERP6;
highp vec4 vs_INTERP7;
out highp vec3 vs_INTERP8;
out highp vec3 vs_INTERP9;
vec3 u_xlat0;
vec4 u_xlat1;
mediump vec3 u_xlat16_2;
mediump vec4 u_xlat16_3;
mediump vec3 u_xlat16_4;
float u_xlat15;
void main()
{
    u_xlat0.xyz = in_POSITION0.yyy * hlslcc_mtx4x4unity_ObjectToWorld[1].xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[0].xyz * in_POSITION0.xxx + u_xlat0.xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[2].xyz * in_POSITION0.zzz + u_xlat0.xyz;
    u_xlat0.xyz = u_xlat0.xyz + hlslcc_mtx4x4unity_ObjectToWorld[3].xyz;
    u_xlat1 = u_xlat0.yyyy * hlslcc_mtx4x4unity_MatrixVP[1];
    u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[0] * u_xlat0.xxxx + u_xlat1;
    u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[2] * u_xlat0.zzzz + u_xlat1;
    gl_Position = u_xlat1 + hlslcc_mtx4x4unity_MatrixVP[3];
    u_xlat1.x = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[0].xyz);
    u_xlat1.y = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[1].xyz);
    u_xlat1.z = dot(in_NORMAL0.xyz, hlslcc_mtx4x4unity_WorldToObject[2].xyz);
    u_xlat15 = dot(u_xlat1.xyz, u_xlat1.xyz);
    u_xlat15 = max(u_xlat15, 1.17549435e-38);
    u_xlat15 = inversesqrt(u_xlat15);
    u_xlat1.xyz = vec3(u_xlat15) * u_xlat1.xyz;
    u_xlat16_2.x = u_xlat1.y * u_xlat1.y;
    u_xlat16_2.x = u_xlat1.x * u_xlat1.x + (-u_xlat16_2.x);
    u_xlat16_3 = u_xlat1.yzzx * u_xlat1.xyzz;
    u_xlat16_4.x = dot(unity_SHBr, u_xlat16_3);
    u_xlat16_4.y = dot(unity_SHBg, u_xlat16_3);
    u_xlat16_4.z = dot(unity_SHBb, u_xlat16_3);
    u_xlat16_2.xyz = unity_SHC.xyz * u_xlat16_2.xxx + u_xlat16_4.xyz;
    vs_INTERP9.xyz = u_xlat1.xyz;
    u_xlat1.w = 1.0;
    u_xlat16_3.x = dot(unity_SHAr, u_xlat1);
    u_xlat16_3.y = dot(unity_SHAg, u_xlat1);
    u_xlat16_3.z = dot(unity_SHAb, u_xlat1);
    u_xlat16_2.xyz = u_xlat16_2.xyz + u_xlat16_3.xyz;
    vs_INTERP2.xyz = u_xlat16_2.xyz;
    u_xlat1.xyz = u_xlat0.yyy * hlslcc_mtx4x4_MainLightWorldToShadow[1].xyz;
    u_xlat1.xyz = hlslcc_mtx4x4_MainLightWorldToShadow[0].xyz * u_xlat0.xxx + u_xlat1.xyz;
    u_xlat1.xyz = hlslcc_mtx4x4_MainLightWorldToShadow[2].xyz * u_xlat0.zzz + u_xlat1.xyz;
    vs_INTERP8.xyz = u_xlat0.xyz;
    vs_INTERP4.xyz = u_xlat1.xyz + hlslcc_mtx4x4_MainLightWorldToShadow[3].xyz;
    vs_INTERP4.w = 0.0;
    u_xlat0.xyz = in_TANGENT0.yyy * hlslcc_mtx4x4unity_ObjectToWorld[1].xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[0].xyz * in_TANGENT0.xxx + u_xlat0.xyz;
    u_xlat0.xyz = hlslcc_mtx4x4unity_ObjectToWorld[2].xyz * in_TANGENT0.zzz + u_xlat0.xyz;
    u_xlat15 = dot(u_xlat0.xyz, u_xlat0.xyz);
    u_xlat15 = max(u_xlat15, 1.17549435e-38);
    u_xlat15 = inversesqrt(u_xlat15);
    vs_INTERP5.xyz = vec3(u_xlat15) * u_xlat0.xyz;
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
UNITY_LOCATION(0) uniform mediump samplerCube unity_SpecCube0;
UNITY_LOCATION(1) uniform mediump sampler2D _MainLightShadowmapTexture;
UNITY_LOCATION(2) uniform mediump sampler2DShadow hlslcc_zcmp_MainLightShadowmapTexture;
UNITY_LOCATION(3) uniform mediump sampler2D _TextureMap;
in highp  vec3 vs_INTERP2;
in highp  vec4 vs_INTERP4;
in highp  vec4 vs_INTERP6;
in highp  vec3 vs_INTERP8;
in highp  vec3 vs_INTERP9;
layout(location = 0) out mediump vec4 SV_Target0;
vec3 u_xlat0;
mediump vec4 u_xlat16_0;
vec4 u_xlat1;
vec2 u_xlat2;
mediump vec4 u_xlat16_2;
vec4 u_xlat3;
mediump vec4 u_xlat16_3;
bool u_xlatb3;
vec4 u_xlat4;
mediump vec4 u_xlat16_4;
vec4 u_xlat5;
mediump vec4 u_xlat16_5;
mediump vec3 u_xlat16_6;
mediump vec3 u_xlat16_7;
vec4 u_xlat8;
mediump vec4 u_xlat16_8;
vec4 u_xlat9;
mediump vec4 u_xlat16_9;
vec4 u_xlat10;
mediump vec4 u_xlat16_10;
vec4 u_xlat11;
mediump vec4 u_xlat16_11;
vec4 u_xlat12;
vec4 u_xlat13;
vec4 u_xlat14;
vec4 u_xlat15;
mediump vec2 u_xlat16_15;
vec4 u_xlat16;
mediump vec3 u_xlat16_16;
vec2 u_xlat17;
float u_xlat18;
mediump float u_xlat16_18;
mediump vec3 u_xlat16_19;
bool u_xlatb21;
float u_xlat22;
float u_xlat23;
mediump float u_xlat16_23;
mediump float u_xlat16_26;
vec2 u_xlat42;
bool u_xlatb42;
vec2 u_xlat43;
mediump float u_xlat16_43;
mediump float u_xlat16_46;
mediump vec2 u_xlat16_48;
mediump vec2 u_xlat16_49;
vec2 u_xlat53;
mediump vec2 u_xlat16_55;
vec2 u_xlat57;
float u_xlat60;
mediump float u_xlat16_60;
bool u_xlatb60;
float u_xlat61;
bool u_xlatb61;
float u_xlat62;
float u_xlat63;
float u_xlat66;
mediump float u_xlat16_66;
mediump float u_xlat16_67;
void main()
{
    u_xlat16_0.xyz = texture(_TextureMap, vs_INTERP6.xy, _GlobalMipBias.x).xyz;
    u_xlat1.xyz = u_xlat16_0.xyz * _Secondary_Colour.xyz;
    u_xlat2.xy = vec2(_BlueMask, _Rotation) * vec2(0.00277777785, 0.0174532924);
    u_xlat2.x = u_xlat2.x;
    u_xlat2.x = clamp(u_xlat2.x, 0.0, 1.0);
    u_xlat42.xy = vs_INTERP6.xy + vec2(-0.5, -0.5);
    u_xlat3.x = sin(u_xlat2.y);
    u_xlat4.x = cos(u_xlat2.y);
    u_xlat5.x = (-u_xlat3.x);
    u_xlat5.y = u_xlat4.x;
    u_xlat60 = dot(u_xlat42.xy, u_xlat5.xy);
    u_xlat5.z = u_xlat3.x;
    u_xlat61 = dot(u_xlat42.xy, u_xlat5.yz);
    u_xlat22 = min(abs(u_xlat60), abs(u_xlat61));
    u_xlat42.x = max(abs(u_xlat60), abs(u_xlat61));
    u_xlat42.x = float(1.0) / u_xlat42.x;
    u_xlat22 = u_xlat42.x * u_xlat22;
    u_xlat42.x = u_xlat22 * u_xlat22;
    u_xlat62 = u_xlat42.x * 0.0208350997 + -0.0851330012;
    u_xlat62 = u_xlat42.x * u_xlat62 + 0.180141002;
    u_xlat62 = u_xlat42.x * u_xlat62 + -0.330299497;
    u_xlat42.x = u_xlat42.x * u_xlat62 + 0.999866009;
    u_xlat62 = u_xlat42.x * u_xlat22;
    u_xlatb3 = abs(u_xlat60)<abs(u_xlat61);
    u_xlat62 = u_xlat62 * -2.0 + 1.57079637;
    u_xlat62 = u_xlatb3 ? u_xlat62 : float(0.0);
    u_xlat22 = u_xlat22 * u_xlat42.x + u_xlat62;
    u_xlatb42 = u_xlat60<(-u_xlat60);
    u_xlat42.x = u_xlatb42 ? -3.14159274 : float(0.0);
    u_xlat22 = u_xlat42.x + u_xlat22;
    u_xlat42.x = min(u_xlat60, u_xlat61);
    u_xlat60 = max(u_xlat60, u_xlat61);
    u_xlatb61 = u_xlat42.x<(-u_xlat42.x);
    u_xlatb60 = u_xlat60>=(-u_xlat60);
    u_xlatb60 = u_xlatb60 && u_xlatb61;
    u_xlat60 = (u_xlatb60) ? (-u_xlat22) : u_xlat22;
    u_xlat60 = u_xlat60 + 3.1400001;
    u_xlat61 = u_xlat2.x * 6.28000021 + (-u_xlat60);
    u_xlatb61 = 0.0>=u_xlat61;
    u_xlat61 = (u_xlatb61) ? 0.0 : 1.0;
    u_xlat0.xyz = _Primary_Colour.xyz * u_xlat16_0.xyz + (-u_xlat1.xyz);
    u_xlat0.xyz = vec3(u_xlat61) * u_xlat0.xyz + u_xlat1.xyz;
    u_xlat1.x = _Mask * 0.00277777785;
    u_xlat1.x = clamp(u_xlat1.x, 0.0, 1.0);
    u_xlat60 = u_xlat1.x * 6.28000021 + (-u_xlat60);
    u_xlatb60 = 0.0>=u_xlat60;
    u_xlat1.x = (u_xlatb60) ? 0.0 : 1.0;
    u_xlatb21 = _AlphaToMaskAvailable!=0.0;
    u_xlat16_6.x = dFdx(u_xlat1.x);
    u_xlat16_26 = dFdy(u_xlat1.x);
    u_xlat16_6.x = abs(u_xlat16_26) + abs(u_xlat16_6.x);
    u_xlat16_26 = (u_xlatb60) ? -0.5 : 0.5;
    u_xlat16_46 = (-u_xlat16_6.x) * 0.5 + u_xlat16_26;
    u_xlat16_6.x = max(u_xlat16_6.x, 9.99999975e-05);
    u_xlat16_6.x = u_xlat16_46 / u_xlat16_6.x;
    u_xlat16_6.x = u_xlat16_6.x + 1.0;
    u_xlat16_6.x = clamp(u_xlat16_6.x, 0.0, 1.0);
    u_xlat16_46 = u_xlat16_6.x + -9.99999975e-05;
    u_xlat16_26 = (u_xlatb21) ? u_xlat16_46 : u_xlat16_26;
    u_xlat16_2.w = (u_xlatb21) ? u_xlat16_6.x : u_xlat1.x;
    u_xlatb60 = u_xlat16_26<0.0;
    if(u_xlatb60){discard;}
    u_xlat60 = dot(vs_INTERP9.xyz, vs_INTERP9.xyz);
    u_xlat60 = inversesqrt(u_xlat60);
    u_xlat1.xzw = vec3(u_xlat60) * vs_INTERP9.xyz;
    u_xlatb60 = unity_OrthoParams.w==0.0;
    u_xlat3.xyz = (-vs_INTERP8.xyz) + _WorldSpaceCameraPos.xyz;
    u_xlat63 = dot(u_xlat3.xyz, u_xlat3.xyz);
    u_xlat63 = inversesqrt(u_xlat63);
    u_xlat3.xyz = vec3(u_xlat63) * u_xlat3.xyz;
    u_xlat16_6.x = (u_xlatb60) ? u_xlat3.x : hlslcc_mtx4x4unity_MatrixV[0].z;
    u_xlat16_6.y = (u_xlatb60) ? u_xlat3.y : hlslcc_mtx4x4unity_MatrixV[1].z;
    u_xlat16_6.z = (u_xlatb60) ? u_xlat3.z : hlslcc_mtx4x4unity_MatrixV[2].z;
    u_xlat16_7.xyz = u_xlat0.xyz * vec3(0.959999979, 0.959999979, 0.959999979);
    u_xlatb60 = 0.0<_MainLightShadowParams.y;
    if(u_xlatb60){
        u_xlatb60 = _MainLightShadowParams.y==1.0;
        if(u_xlatb60){
            u_xlat3 = vs_INTERP4.xyxy + _MainLightShadowOffset0;
            vec3 txVec0 = vec3(u_xlat3.xy,vs_INTERP4.z);
            u_xlat16_4.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec0, 0.0);
            vec3 txVec1 = vec3(u_xlat3.zw,vs_INTERP4.z);
            u_xlat16_4.y = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec1, 0.0);
            u_xlat3 = vs_INTERP4.xyxy + _MainLightShadowOffset1;
            vec3 txVec2 = vec3(u_xlat3.xy,vs_INTERP4.z);
            u_xlat16_4.z = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec2, 0.0);
            vec3 txVec3 = vec3(u_xlat3.zw,vs_INTERP4.z);
            u_xlat16_4.w = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec3, 0.0);
            u_xlat16_66 = dot(u_xlat16_4, vec4(0.25, 0.25, 0.25, 0.25));
        } else {
            u_xlatb60 = _MainLightShadowParams.y==2.0;
            if(u_xlatb60){
                u_xlat3.xy = vs_INTERP4.xy * _MainLightShadowmapSize.zw + vec2(0.5, 0.5);
                u_xlat3.xy = floor(u_xlat3.xy);
                u_xlat43.xy = vs_INTERP4.xy * _MainLightShadowmapSize.zw + (-u_xlat3.xy);
                u_xlat16_4 = u_xlat43.xxyy + vec4(0.5, 1.0, 0.5, 1.0);
                u_xlat16_5 = u_xlat16_4.xxzz * u_xlat16_4.xxzz;
                u_xlat16_8.xy = u_xlat16_5.yw * vec2(0.0799999982, 0.0799999982);
                u_xlat16_48.xy = u_xlat16_5.xz * vec2(0.5, 0.5) + (-u_xlat43.xy);
                u_xlat16_9.xy = (-u_xlat43.xy) + vec2(1.0, 1.0);
                u_xlat16_49.xy = min(u_xlat43.xy, vec2(0.0, 0.0));
                u_xlat16_49.xy = (-u_xlat16_49.xy) * u_xlat16_49.xy + u_xlat16_9.xy;
                u_xlat16_10.xy = max(u_xlat43.xy, vec2(0.0, 0.0));
                u_xlat16_10.xy = (-u_xlat16_10.xy) * u_xlat16_10.xy + u_xlat16_4.yw;
                u_xlat16_49.xy = u_xlat16_49.xy + vec2(1.0, 1.0);
                u_xlat16_10.xy = u_xlat16_10.xy + vec2(1.0, 1.0);
                u_xlat16_5.xy = u_xlat16_48.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_11.xy = u_xlat16_9.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_9.xy = u_xlat16_49.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_10.xy = u_xlat16_10.xy * vec2(0.159999996, 0.159999996);
                u_xlat16_48.xy = u_xlat16_4.yw * vec2(0.159999996, 0.159999996);
                u_xlat16_5.z = u_xlat16_9.x;
                u_xlat16_5.w = u_xlat16_48.x;
                u_xlat16_11.z = u_xlat16_10.x;
                u_xlat16_11.w = u_xlat16_8.x;
                u_xlat4 = u_xlat16_5.zwxz + u_xlat16_11.zwxz;
                u_xlat16_9.z = u_xlat16_5.y;
                u_xlat16_9.w = u_xlat16_48.y;
                u_xlat16_10.z = u_xlat16_11.y;
                u_xlat16_10.w = u_xlat16_8.y;
                u_xlat12.xyz = u_xlat16_9.zyw + u_xlat16_10.zyw;
                u_xlat13.xyz = u_xlat16_11.xzw / u_xlat4.zwy;
                u_xlat13.xyz = u_xlat13.xyz + vec3(-2.5, -0.5, 1.5);
                u_xlat14.xyz = u_xlat16_10.zyw / u_xlat12.xyz;
                u_xlat14.xyz = u_xlat14.xyz + vec3(-2.5, -0.5, 1.5);
                u_xlat5.xyz = u_xlat13.yxz * _MainLightShadowmapSize.xxx;
                u_xlat8.xyz = u_xlat14.xyz * _MainLightShadowmapSize.yyy;
                u_xlat5.w = u_xlat8.x;
                u_xlat9 = u_xlat3.xyxy * _MainLightShadowmapSize.xyxy + u_xlat5.ywxw;
                u_xlat43.xy = u_xlat3.xy * _MainLightShadowmapSize.xy + u_xlat5.zw;
                u_xlat8.w = u_xlat5.y;
                u_xlat5.yw = u_xlat8.yz;
                u_xlat10 = u_xlat3.xyxy * _MainLightShadowmapSize.xyxy + u_xlat5.xyzy;
                u_xlat8 = u_xlat3.xyxy * _MainLightShadowmapSize.xyxy + u_xlat8.wywz;
                u_xlat5 = u_xlat3.xyxy * _MainLightShadowmapSize.xyxy + u_xlat5.xwzw;
                u_xlat11 = u_xlat4.zwyz * u_xlat12.xxxy;
                u_xlat13 = u_xlat4 * u_xlat12.yyzz;
                u_xlat60 = u_xlat4.y * u_xlat12.z;
                vec3 txVec4 = vec3(u_xlat9.xy,vs_INTERP4.z);
                u_xlat16_3.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec4, 0.0);
                vec3 txVec5 = vec3(u_xlat9.zw,vs_INTERP4.z);
                u_xlat16_23 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec5, 0.0);
                u_xlat23 = u_xlat16_23 * u_xlat11.y;
                u_xlat3.x = u_xlat11.x * u_xlat16_3.x + u_xlat23;
                vec3 txVec6 = vec3(u_xlat43.xy,vs_INTERP4.z);
                u_xlat16_23 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec6, 0.0);
                u_xlat3.x = u_xlat11.z * u_xlat16_23 + u_xlat3.x;
                vec3 txVec7 = vec3(u_xlat8.xy,vs_INTERP4.z);
                u_xlat16_23 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec7, 0.0);
                u_xlat3.x = u_xlat11.w * u_xlat16_23 + u_xlat3.x;
                vec3 txVec8 = vec3(u_xlat10.xy,vs_INTERP4.z);
                u_xlat16_23 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec8, 0.0);
                u_xlat3.x = u_xlat13.x * u_xlat16_23 + u_xlat3.x;
                vec3 txVec9 = vec3(u_xlat10.zw,vs_INTERP4.z);
                u_xlat16_23 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec9, 0.0);
                u_xlat3.x = u_xlat13.y * u_xlat16_23 + u_xlat3.x;
                vec3 txVec10 = vec3(u_xlat8.zw,vs_INTERP4.z);
                u_xlat16_23 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec10, 0.0);
                u_xlat3.x = u_xlat13.z * u_xlat16_23 + u_xlat3.x;
                vec3 txVec11 = vec3(u_xlat5.xy,vs_INTERP4.z);
                u_xlat16_23 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec11, 0.0);
                u_xlat3.x = u_xlat13.w * u_xlat16_23 + u_xlat3.x;
                vec3 txVec12 = vec3(u_xlat5.zw,vs_INTERP4.z);
                u_xlat16_23 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec12, 0.0);
                u_xlat66 = u_xlat60 * u_xlat16_23 + u_xlat3.x;
                u_xlat16_66 = u_xlat66;
            } else {
                u_xlat3.xy = vs_INTERP4.xy * _MainLightShadowmapSize.zw + vec2(0.5, 0.5);
                u_xlat3.xy = floor(u_xlat3.xy);
                u_xlat43.xy = vs_INTERP4.xy * _MainLightShadowmapSize.zw + (-u_xlat3.xy);
                u_xlat16_4 = u_xlat43.xxxy + vec4(0.5, 1.0, 2.0, 0.5);
                u_xlat16_5 = u_xlat16_4.xxww * u_xlat16_4.xxww;
                u_xlat16_8.yw = u_xlat16_5.yw * vec2(0.0408160016, 0.0408160016);
                u_xlat16_15.xy = u_xlat16_5.xz * vec2(0.5, 0.5) + (-u_xlat43.xy);
                u_xlat16_5 = (-u_xlat43.xxyy) + vec4(1.0, 2.0, 1.0, 2.0);
                u_xlat16_55.xy = min(u_xlat43.xy, vec2(0.0, 0.0));
                u_xlat16_55.xy = (-u_xlat16_55.xy) * u_xlat16_55.xy + u_xlat16_5.xz;
                u_xlat16_16.xy = max(u_xlat43.xy, vec2(0.0, 0.0));
                u_xlat16_67 = (-u_xlat16_16.x) * u_xlat16_16.x + u_xlat16_4.y;
                u_xlat16_55.xy = u_xlat16_55.xy + vec2(2.0, 2.0);
                u_xlat16_67 = u_xlat16_67 + 2.0;
                u_xlat16_9.z = u_xlat16_67 * 0.0816320032;
                u_xlat16_4.xz = u_xlat16_4.yz * vec2(0.0816320032, 0.0816320032);
                u_xlat16_16.xz = u_xlat43.yy + vec2(2.0, 1.0);
                u_xlat16_67 = (-u_xlat16_16.y) * u_xlat16_16.y + u_xlat16_16.z;
                u_xlat16_10.xy = u_xlat16_15.yx * vec2(0.0816320032, 0.0816320032);
                u_xlat16_5 = u_xlat16_5 * vec4(0.0816320032, 0.0816320032, 0.0816320032, 0.0816320032);
                u_xlat16_15.xy = u_xlat16_55.xy * vec2(0.0816320032, 0.0816320032);
                u_xlat16_67 = u_xlat16_67 + 2.0;
                u_xlat16_10.z = u_xlat16_67 * 0.0816320032;
                u_xlat16_8.xz = u_xlat16_16.zx * vec2(0.0816320032, 0.0816320032);
                u_xlat16_9.x = u_xlat16_10.y;
                u_xlat16_9.y = u_xlat16_5.y;
                u_xlat16_9.w = u_xlat16_4.x;
                u_xlat16_4.x = u_xlat16_5.x;
                u_xlat16_4.y = u_xlat16_15.x;
                u_xlat16_4.w = u_xlat16_8.y;
                u_xlat9 = u_xlat16_4 + u_xlat16_9;
                u_xlat16_10.y = u_xlat16_5.w;
                u_xlat16_10.w = u_xlat16_8.x;
                u_xlat16_8.x = u_xlat16_5.z;
                u_xlat16_8.y = u_xlat16_15.y;
                u_xlat5 = u_xlat16_8 + u_xlat16_10;
                u_xlat4 = u_xlat16_4 / u_xlat9;
                u_xlat4 = u_xlat4 + vec4(-3.5, -1.5, 0.5, 2.5);
                u_xlat8 = u_xlat16_8 / u_xlat5;
                u_xlat8 = u_xlat8 + vec4(-3.5, -1.5, 0.5, 2.5);
                u_xlat4 = u_xlat4.wxyz * _MainLightShadowmapSize.xxxx;
                u_xlat8 = u_xlat8.xwyz * _MainLightShadowmapSize.yyyy;
                u_xlat10.xzw = u_xlat4.yzw;
                u_xlat10.y = u_xlat8.x;
                u_xlat11 = u_xlat3.xyxy * _MainLightShadowmapSize.xyxy + u_xlat10.xyzy;
                u_xlat43.xy = u_xlat3.xy * _MainLightShadowmapSize.xy + u_xlat10.wy;
                u_xlat4.y = u_xlat10.y;
                u_xlat10.y = u_xlat8.z;
                u_xlat12 = u_xlat3.xyxy * _MainLightShadowmapSize.xyxy + u_xlat10.xyzy;
                u_xlat13.xy = u_xlat3.xy * _MainLightShadowmapSize.xy + u_xlat10.wy;
                u_xlat4.z = u_xlat10.y;
                u_xlat14 = u_xlat3.xyxy * _MainLightShadowmapSize.xyxy + u_xlat4.xyxz;
                u_xlat10.y = u_xlat8.w;
                u_xlat15 = u_xlat3.xyxy * _MainLightShadowmapSize.xyxy + u_xlat10.xyzy;
                u_xlat53.xy = u_xlat3.xy * _MainLightShadowmapSize.xy + u_xlat10.wy;
                u_xlat4.w = u_xlat10.y;
                u_xlat17.xy = u_xlat3.xy * _MainLightShadowmapSize.xy + u_xlat4.xw;
                u_xlat8.xzw = u_xlat10.xzw;
                u_xlat10 = u_xlat3.xyxy * _MainLightShadowmapSize.xyxy + u_xlat8.xyzy;
                u_xlat57.xy = u_xlat3.xy * _MainLightShadowmapSize.xy + u_xlat8.wy;
                u_xlat8.x = u_xlat4.x;
                u_xlat3.xy = u_xlat3.xy * _MainLightShadowmapSize.xy + u_xlat8.xy;
                u_xlat4 = u_xlat5.xxxx * u_xlat9;
                u_xlat8 = u_xlat5.yyyy * u_xlat9;
                u_xlat16 = u_xlat5.zzzz * u_xlat9;
                u_xlat5 = u_xlat5.wwww * u_xlat9;
                vec3 txVec13 = vec3(u_xlat11.xy,vs_INTERP4.z);
                u_xlat16_60 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec13, 0.0);
                vec3 txVec14 = vec3(u_xlat11.zw,vs_INTERP4.z);
                u_xlat16_18 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec14, 0.0);
                u_xlat18 = u_xlat4.y * u_xlat16_18;
                u_xlat60 = u_xlat4.x * u_xlat16_60 + u_xlat18;
                vec3 txVec15 = vec3(u_xlat43.xy,vs_INTERP4.z);
                u_xlat16_43 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec15, 0.0);
                u_xlat60 = u_xlat4.z * u_xlat16_43 + u_xlat60;
                vec3 txVec16 = vec3(u_xlat14.xy,vs_INTERP4.z);
                u_xlat16_43 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec16, 0.0);
                u_xlat60 = u_xlat4.w * u_xlat16_43 + u_xlat60;
                vec3 txVec17 = vec3(u_xlat12.xy,vs_INTERP4.z);
                u_xlat16_43 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec17, 0.0);
                u_xlat60 = u_xlat8.x * u_xlat16_43 + u_xlat60;
                vec3 txVec18 = vec3(u_xlat12.zw,vs_INTERP4.z);
                u_xlat16_43 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec18, 0.0);
                u_xlat60 = u_xlat8.y * u_xlat16_43 + u_xlat60;
                vec3 txVec19 = vec3(u_xlat13.xy,vs_INTERP4.z);
                u_xlat16_43 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec19, 0.0);
                u_xlat60 = u_xlat8.z * u_xlat16_43 + u_xlat60;
                vec3 txVec20 = vec3(u_xlat14.zw,vs_INTERP4.z);
                u_xlat16_43 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec20, 0.0);
                u_xlat60 = u_xlat8.w * u_xlat16_43 + u_xlat60;
                vec3 txVec21 = vec3(u_xlat15.xy,vs_INTERP4.z);
                u_xlat16_43 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec21, 0.0);
                u_xlat60 = u_xlat16.x * u_xlat16_43 + u_xlat60;
                vec3 txVec22 = vec3(u_xlat15.zw,vs_INTERP4.z);
                u_xlat16_43 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec22, 0.0);
                u_xlat60 = u_xlat16.y * u_xlat16_43 + u_xlat60;
                vec3 txVec23 = vec3(u_xlat53.xy,vs_INTERP4.z);
                u_xlat16_43 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec23, 0.0);
                u_xlat60 = u_xlat16.z * u_xlat16_43 + u_xlat60;
                vec3 txVec24 = vec3(u_xlat17.xy,vs_INTERP4.z);
                u_xlat16_43 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec24, 0.0);
                u_xlat60 = u_xlat16.w * u_xlat16_43 + u_xlat60;
                vec3 txVec25 = vec3(u_xlat10.xy,vs_INTERP4.z);
                u_xlat16_43 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec25, 0.0);
                u_xlat60 = u_xlat5.x * u_xlat16_43 + u_xlat60;
                vec3 txVec26 = vec3(u_xlat10.zw,vs_INTERP4.z);
                u_xlat16_43 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec26, 0.0);
                u_xlat60 = u_xlat5.y * u_xlat16_43 + u_xlat60;
                vec3 txVec27 = vec3(u_xlat57.xy,vs_INTERP4.z);
                u_xlat16_43 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec27, 0.0);
                u_xlat60 = u_xlat5.z * u_xlat16_43 + u_xlat60;
                vec3 txVec28 = vec3(u_xlat3.xy,vs_INTERP4.z);
                u_xlat16_3.x = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec28, 0.0);
                u_xlat66 = u_xlat5.w * u_xlat16_3.x + u_xlat60;
                u_xlat16_66 = u_xlat66;
            }
        }
    } else {
        vec3 txVec29 = vec3(vs_INTERP4.xy,vs_INTERP4.z);
        u_xlat16_66 = textureLod(hlslcc_zcmp_MainLightShadowmapTexture, txVec29, 0.0);
        u_xlat16_66 = u_xlat16_66;
    }
    u_xlat16_67 = (-_MainLightShadowParams.x) + 1.0;
    u_xlat16_66 = u_xlat16_66 * _MainLightShadowParams.x + u_xlat16_67;
    u_xlatb60 = 0.0>=vs_INTERP4.z;
    u_xlatb3 = vs_INTERP4.z>=1.0;
    u_xlatb60 = u_xlatb60 || u_xlatb3;
    u_xlat16_66 = (u_xlatb60) ? 1.0 : u_xlat16_66;
    u_xlat3.xyz = vs_INTERP8.xyz + (-_WorldSpaceCameraPos.xyz);
    u_xlat60 = dot(u_xlat3.xyz, u_xlat3.xyz);
    u_xlat60 = u_xlat60 * _MainLightShadowParams.z + _MainLightShadowParams.w;
    u_xlat60 = clamp(u_xlat60, 0.0, 1.0);
    u_xlat16_67 = (-u_xlat16_66) + 1.0;
    u_xlat16_66 = u_xlat60 * u_xlat16_67 + u_xlat16_66;
    u_xlat16_67 = dot((-u_xlat16_6.xyz), u_xlat1.xzw);
    u_xlat16_67 = u_xlat16_67 + u_xlat16_67;
    u_xlat16_19.xyz = u_xlat1.xzw * (-vec3(u_xlat16_67)) + (-u_xlat16_6.xyz);
    u_xlat16_67 = dot(u_xlat1.xzw, u_xlat16_6.xyz);
    u_xlat16_67 = clamp(u_xlat16_67, 0.0, 1.0);
    u_xlat16_67 = (-u_xlat16_67) + 1.0;
    u_xlat16_67 = u_xlat16_67 * u_xlat16_67;
    u_xlat16_67 = u_xlat16_67 * u_xlat16_67;
    u_xlat16_3 = textureLod(unity_SpecCube0, u_xlat16_19.xyz, 6.0);
    u_xlat16_19.x = u_xlat16_3.w + -1.0;
    u_xlat16_19.x = unity_SpecCube0_HDR.w * u_xlat16_19.x + 1.0;
    u_xlat16_19.x = max(u_xlat16_19.x, 0.0);
    u_xlat16_19.x = log2(u_xlat16_19.x);
    u_xlat16_19.x = u_xlat16_19.x * unity_SpecCube0_HDR.y;
    u_xlat16_19.x = exp2(u_xlat16_19.x);
    u_xlat16_19.x = u_xlat16_19.x * unity_SpecCube0_HDR.x;
    u_xlat16_19.xyz = u_xlat16_3.xyz * u_xlat16_19.xxx;
    u_xlat16_67 = u_xlat16_67 * 2.23517418e-08 + 0.0399999991;
    u_xlat60 = u_xlat16_67 * 0.5;
    u_xlat16_19.xyz = vec3(u_xlat60) * u_xlat16_19.xyz;
    u_xlat16_19.xyz = vs_INTERP2.xyz * u_xlat16_7.xyz + u_xlat16_19.xyz;
    u_xlat60 = u_xlat16_66 * unity_LightData.z;
    u_xlat16_66 = dot(u_xlat1.xzw, _MainLightPosition.xyz);
    u_xlat16_66 = clamp(u_xlat16_66, 0.0, 1.0);
    u_xlat60 = u_xlat60 * u_xlat16_66;
    u_xlat1.xzw = vec3(u_xlat60) * _MainLightColor.xyz;
    u_xlat3.xyz = u_xlat16_6.xyz + _MainLightPosition.xyz;
    u_xlat60 = dot(u_xlat3.xyz, u_xlat3.xyz);
    u_xlat60 = max(u_xlat60, 1.17549435e-38);
    u_xlat60 = inversesqrt(u_xlat60);
    u_xlat3.xyz = vec3(u_xlat60) * u_xlat3.xyz;
    u_xlat60 = dot(_MainLightPosition.xyz, u_xlat3.xyz);
    u_xlat60 = clamp(u_xlat60, 0.0, 1.0);
    u_xlat16_6.x = u_xlat60 * u_xlat60;
    u_xlat60 = max(u_xlat16_6.x, 0.100000001);
    u_xlat60 = u_xlat60 * 6.00012016;
    u_xlat60 = float(1.0) / u_xlat60;
    u_xlat16_6.x = u_xlat60 + -6.10351562e-05;
    u_xlat16_6.xyz = u_xlat16_6.xxx * vec3(0.0399999991, 0.0399999991, 0.0399999991) + u_xlat16_7.xyz;
    u_xlat16_6.xyz = u_xlat16_6.xyz * u_xlat1.xzw + u_xlat16_19.xyz;
    u_xlat16_2.xyz = u_xlat0.xyz * vec3(_Emission_Intensity) + u_xlat16_6.xyz;
    u_xlat16_0 = min(u_xlat16_2, vec4(65504.0, 65504.0, 65504.0, 65504.0));
    SV_Target0.w = (u_xlatb21) ? u_xlat16_0.w : 1.0;
    SV_Target0.xyz = u_xlat16_0.xyz;
    return;
}

#endif

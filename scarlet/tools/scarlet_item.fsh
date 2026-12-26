#version 330
#extension GL_ARB_separate_shader_objects : require

#ifdef GLINT
#include <minecraft:globals.glsl>
#endif
#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:oit.glsl>

uniform sampler2D Sampler0;

#ifdef GLINT
uniform sampler2D GlintSampler;
#endif

#ifndef OIT_ALPHA_ONLY
layout(location = 0) in float sphericalVertexDistance;
layout(location = 1) in float cylindricalVertexDistance;
#endif
layout(location = 2) in vec4 vertexColor;
#ifndef OIT_ALPHA_ONLY
layout(location = 3) in vec4 lightMapColor;
layout(location = 4) in vec4 overlayColor;
#endif
layout(location = 5) in vec2 texCoord0;
#ifdef GLINT
layout(location = 6) in vec2 texCoordGlint;
#endif

layout(location = 7) in float rlkGone;     // rlk: see item.vsh
layout(location = 8) in vec3 rlkPos;
layout(location = 9) in vec4 rlkWine;

#ifndef OIT_ALPHA_ONLY
layout(location = 0) out vec4 fragColor;
#endif

#ifndef OIT_ALPHA_ONLY
vec4 calculateFinalColor(vec4 color) {
    color.rgb = mix(overlayColor.rgb, color.rgb, overlayColor.a);
    color *= lightMapColor;

    #ifdef GLINT
    vec4 glintColor = GlintAlpha * texture(GlintSampler, texCoordGlint);// Glint color modulator?
    // Matches BlendFuntion.GLINT
    color.rgb += glintColor.rgb * glintColor.rgb;
    #endif

    #ifdef OIT_ACCUMULATE
    color = sampleColorForAccumulation(color);
    vec4 fogColor = vec4(FogColor.rgb * color.a, FogColor.a);
    #else
    vec4 fogColor = FogColor;
    #endif

    return apply_fog(color, sphericalVertexDistance, cylindricalVertexDistance, FogEnvironmentalStart, FogEnvironmentalEnd, FogRenderDistanceStart, FogRenderDistanceEnd, fogColor);
}
#endif

#ifndef OIT_ALPHA_ONLY
// rlk: the avatar in crimson: a print of her in one ink. The light tells the shape, the brightness of her own picture (whatever its colours are) how deep the
// ink is: from a dark wine over crimson to a pale rose that only the brightest places reach. (The screen effect puts the same ink back by its brightness,
// should another effect have changed its hue: ink() in tools/post_fx/pdodge.fsh)
float rlk_luma(vec3 c) { return dot(c, vec3(0.299, 0.587, 0.114)); }

float rlk_hash(ivec2 p) { return fract(sin(dot(vec2(p), vec2(127.1, 311.7))) * 43758.5453); }

vec3 rlk_wine(vec3 own, ivec2 p) {
    float y = rlk_luma(own), g = clamp((rlkWine.x - 0.28) / 0.64, 0.0, 1.0), r = rlkWine.y;
    // what is one flat colour in her own picture (her hair) would be a blank square in one ink: every texel stands out from its neighbours, with a little grain,
    // and each part of her is deeper at its lower end
    float near = 0.0;
    for (int i = 0; i < 4; i++) {
        vec4 c = texelFetch(Sampler0, p + ivec2(i < 2 ? 2 * i - 1 : 0, i < 2 ? 0 : 2 * i - 5), 0);
        near += 0.25 * (c.a > 0.5 ? rlk_luma(c.rgb) : y);
    }
    if (rlkGone < 20.5) {
        y = clamp(y + 0.55 * (y - near) + 0.12 * (rlk_hash(p) - 0.5), 0.0, 1.0);
        g *= mix(0.80, 1.05, rlkWine.z);
    }
    float v = (0.32 + 0.46 * pow(y, 1.4)) * (0.34 + 0.80 * g) + 0.14 * smoothstep(0.86, 1.0, y) * smoothstep(0.65, 1.0, g) + 0.20 * r * r * r * (0.4 + 0.6 * g);
    vec3 c = mix(vec3(0.105, 0.028, 0.046), vec3(0.300, 0.070, 0.112), smoothstep(0.00, 0.25, v));
    c = mix(c, vec3(0.590, 0.185, 0.255), smoothstep(0.25, 0.55, v));
    c = mix(c, vec3(0.805, 0.405, 0.450), smoothstep(0.55, 0.80, v));
    return mix(c, vec3(0.955, 0.765, 0.750), smoothstep(0.80, 1.00, v));
}
#endif

#ifndef OIT_ALPHA_ONLY
#ifndef GLINT
#include <minecraft:globals.glsl>
#endif
#include <rlk:studio.glsl>
#include <rlk:show.glsl>
#include <rlk:raiden.glsl>
#include <rlk:op_surf.glsl>
#endif

void main() {
    vec4 color = texture(Sampler0, texCoord0);
    #ifndef OIT_ALPHA_ONLY
    // rlk: how the place on the sheet and in the world change from pixel to pixel (the armour of 라이덴 needs it). Taken here, before anything is discarded: behind a
    // discard the pixels beside the ones thrown out have no sure dFdx and dFdy
    vec2 rlkAt = texCoord0 * vec2(textureSize(Sampler0, 0)), rlkUx = dFdx(rlkAt), rlkUy = dFdy(rlkAt);
    vec3 rlkPx = dFdx(rlkPos), rlkPy = dFdy(rlkPos);
    #endif
    #ifdef ALPHA_CUTOUT
    if (color.a < ALPHA_CUTOUT) {
        discard;
    }
    #endif

    #ifndef OIT_ALPHA_ONLY
    // rlk: the vortex in the gate, a tear in the air (op_surf.glsl). They lie in the world: its fog falls on them
    if (rlkGone > 60.5 && rlkGone < 63.5) {
        vec4 c = op_card(Sampler0, rlkAt, rlkPos, rlkUx, rlkUy, rlkPx, rlkPy, rlkGone, rlkWine.y, GameTime * OP_DAY, rlkWine.x);
        if (c.a < 0.5) discard;
        fragColor = apply_fog(c, sphericalVertexDistance, cylindricalVertexDistance, FogEnvironmentalStart, FogEnvironmentalEnd, FogRenderDistanceStart, FogRenderDistanceEnd, FogColor);
        return;
    }
    // rlk: the sky and the water of 일심정토 (op_surf.glsl), once more where somebody is mirrored in it (64 + who, rlkWine.yzw = the hip). They have their own mist: of the game's fogs only the one of a blinded player falls on them
    if (rlkGone > 59.5) {
        vec3 c = op_place(Sampler0, ivec2(floor(rlkAt)), normalize(rlkPos), op_eye(), GameTime * OP_DAY, rlkWine.x, rlkWine.yzw, rlkGone > 63.5 ? int(rlkGone - 63.5) : -1);
        fragColor = vec4(mix(FogColor.rgb, c, smoothstep(8.0, 24.0, FogEnvironmentalEnd)), 1.0);
        return;
    }
    // rlk: the armour of 라이덴 (raiden.glsl). The marks lie in the lowest bits of the texel: it is read as it is, without any filter
    if (rlkGone > 49.5) {
        vec4 c = rlk_raiden_at(Sampler0, rlkAt, rlkPos, rlkUx, rlkUy, rlkPx, rlkPy, lightMapColor.rgb, rlkWine.x, GameTime * 1200.0);
        if (c.a < 0.5) discard;
        fragColor = apply_fog(vec4(mix(overlayColor.rgb, c.rgb, overlayColor.a), 1.0), sphericalVertexDistance, cylindricalVertexDistance, FogEnvironmentalStart, FogEnvironmentalEnd, FogRenderDistanceStart, FogRenderDistanceEnd, FogColor);
        return;
    }
    // rlk: the white room (studio.glsl). Its picture tells every texel's own column (green) and row (blue): so the shader knows where it lies in the atlas
    if (rlkGone > 39.5) {
        vec2 at = rlkPos.xy / rlkPos.z;
        vec3 wall = rlk_studio(at), c = mix(color.rgb * rlkWine.x, wall, rlk_mist(at));
        // the skill screen (show.glsl): 43 what stands on the stage, 44 the wall, 45 the sheet of the signs, 46 the shadow
        if (rlkGone > 42.5) {
            vec2 place = texCoord0 * vec2(textureSize(Sampler0, 0));
            ivec2 texel = ivec2(floor(place)), from = texel - ivec2(texelFetch(Sampler0, texel, 0).gb * 255.0 + 0.5);
            c = wall;
            if (rlkGone < 43.5) c = mix(color.rgb * rlkWine.rgb, wall, max(rlkWine.w, rlk_show_edge(at)));
            else if (rlkGone > 45.5) c = rlk_show_shadow(wall, ((place - vec2(from)) / 128.0 - 1.0) * vec2(-1.3, 1.3), rlkWine.x, max(rlkWine.w, rlk_show_edge(at)));
            else if (rlkGone > 44.5) {
                vec4 ink = rlk_show_signs(at, ivec3(rlkWine.rgb * 255.0 + 0.5), Sampler0, from);
                if (ink.a < 0.004) discard;
                c = wall * (1.0 - ink.a) + ink.rgb;
            }
        }
        else if (rlkGone > 40.5) {
            vec2 place = texCoord0 * vec2(textureSize(Sampler0, 0));
            ivec2 texel = ivec2(floor(place)), from = texel - ivec2(texelFetch(Sampler0, texel, 0).gb * 255.0 + 0.5);
            if (rlkGone > 41.5) {
                float dark = rlk_floor_shadow(((place - vec2(from)) / 128.0 - 1.0) * 0.72, at);
                if (dark < 0.004) discard;
                c = wall * (1.0 - dark);
            } else c = rlk_signs(wall, at, ivec3(rlkWine.rgb * 255.0 + 0.5), Sampler0, from);
        }
        // (so slow a run of light shows its steps: a grain of half a step hides them)
        fragColor = vec4(c + (fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715)))) - 0.5) / 255.0, 1.0);
        return;
    }
    #endif

    // rlk: a card of light has no picture from its edge: all it would leave there is a dotted line, and that would cut a dark gap into the light
    // behind it (a card hides what is drawn after it)
    if (rlkGone > 9.5 && rlkGone < 19.5) {
        float edge = abs(dot(normalize(cross(dFdx(rlkPos), dFdy(rlkPos))), normalize(rlkPos)));
        float seen = smoothstep(0.015, 0.06, edge);
        if (seen < 0.35) discard;
        color.a *= seen;
    }
    // rlk: the glowing body falls apart into grains that stream upward
    else if (rlkGone > 0.5 && rlkGone < 9.5) {
        if (rlkGone > 6.5) discard;      // nothing is left of it
        vec3 cell = floor(vec3(rlkPos.x, rlkPos.y - 0.09 * rlkGone, rlkPos.z) / vec3(0.045, 0.07, 0.045));
        if (fract(sin(dot(cell, vec3(127.1, 311.7, 74.7))) * 43758.5453) < rlkGone * 0.13) discard;
    }

    #ifndef OIT_ALPHA_ONLY
    // rlk: a perfect dodge. The alpha is the mark by which its screen effect (tools/post_fx/pdodge.fsh) knows her, 26, and what flies about her, 13: nothing is
    // blended here, so it stays in the picture. The crimson leaves texel by texel from the part's lower end upwards, with a paler edge; what it has left has no mark
    if (rlkGone > 29.5) {
        fragColor = vec4(color.rgb * clamp(0.62 + 0.55 * rlkWine.x, 0.0, 1.0), 13.0 / 255.0);
        return;
    }
    if (rlkGone > 19.5) {
        ivec2 cell = ivec2(texCoord0 * vec2(textureSize(Sampler0, 0)));
        float left = rlkWine.w > -1.0 ? clamp((rlkWine.w - 0.9 * rlkWine.z - 0.45 * rlk_hash(cell)) / 0.5, 0.0, 1.0) : 0.0;
        if (left >= 1.0) fragColor = calculateFinalColor(vec4(color.rgb * vertexColor.rgb, 1.0));
        else fragColor = vec4(mix(rlk_wine(color.rgb, cell), vec3(0.880, 0.560, 0.545), 0.8 * smoothstep(0.0, 0.8, left)), 26.0 / 255.0);
        return;
    }
    #endif

    color *= vertexColor * ColorModulator;

    #ifdef GLINT
    color.a = max(color.a, GlintAlpha);
    #endif

    #ifdef OIT_ALPHA_ONLY
    executeAlphaOnlyPhase(gl_FragCoord.z, color.a);
    #else
    fragColor = calculateFinalColor(color);
    #endif
}

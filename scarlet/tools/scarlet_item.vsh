#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:light.glsl>
#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>
#include <minecraft:sample_lightmap.glsl>
#include <rlk:room.glsl>
#include <rlk:studio.glsl>

layout(location = 0) in vec3 Position;
layout(location = 1) in vec4 Color;
layout(location = 2) in vec2 UV0;
layout(location = 3) in ivec2 UV1;
layout(location = 4) in ivec2 UV2;
#ifdef GLINT_SPECIAL
layout(location = 5) in vec2 UV3;
#endif
layout(location = 6) in vec3 Normal;

#ifndef OIT_ALPHA_ONLY
uniform sampler2D Sampler1;
uniform sampler2D Sampler2;

layout(location = 0) out float sphericalVertexDistance;
layout(location = 1) out float cylindricalVertexDistance;
#endif
layout(location = 2) out vec4 vertexColor;
#ifndef OIT_ALPHA_ONLY
layout(location = 3) out vec4 lightMapColor;
layout(location = 4) out vec4 overlayColor;
#endif

layout(location = 5) out vec2 texCoord0;
#ifdef GLINT
layout(location = 6) out vec2 texCoordGlint;
#endif

// rlk: the glowing body of 홍련 (tools/build_scarlet_rig.mjs writes this file; api.glow_tint). Her glowing forms are told by the low three bits
// of the tint: green 5, blue 3; red says how far she has fallen apart (0 whole .. 7 almost gone). Green 5, blue 4 is a card of her blade's light
// (build_mboss_hr_fx.CARD: rlkGone 10). A perfect dodge (tools/build_player_beat.mjs, tools/build_combat_fx.py) is told by two whole bytes, green 45 and:
// blue 69 = the avatar in crimson (rlkGone 20), 61 = her blade, the brighter of the two (21); 77 + 8 k (the blade: 133) = the crimson leaves this part, from
// the tick in red (game time mod 240) on, plus k / 2; 37 = a shred, a spark or a thread in the air about her (rlkGone 30).
// Green 253 and blue 254 = the armour of 라이덴 (tools/raiden/build_raiden.mjs: rlkGone 50): its texels carry their material and relief, raiden.glsl lights them.
// Every other item stays as the game draws it; in the death room all of them stand still in the picture (room.glsl: tools/build_fade.py).
layout(location = 7) out float rlkGone;
layout(location = 8) out vec3 rlkPos;
layout(location = 9) out vec4 rlkWine;      // the light on the avatar in crimson, its rim, how high in the part (0 .. 1), the ticks since it began to leave

void main() {
    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);
    vec3 camera = rlk_room_camera();
    float studio = 0.0;
    if (rlk_in_room(camera)) {
        // (nearer than two blocks: the sword in the player's own hand, seen in the first person. It would cover the picture: thrown out)
        vec3 seen = Position + camera;
        gl_Position = dot(seen, seen) < 4.0 ? vec4(0.0, 0.0, 2.0, 1.0) : rlk_still(seen);
        // the white room (studio.glsl; settings/room/ui_draw): told by the light its displays are given. 11 5 = a figure, black = the shadow under it; 12 5 = the lining
        if (UV2 == ivec2(80, 176)) {
            gl_Position = rlk_lens(seen);
            studio = Color.g < 0.5 ? 42.0 : 40.0;
        }
        if (UV2 == ivec2(80, 192)) studio = 41.0;
    }

    #ifndef OIT_ALPHA_ONLY
    sphericalVertexDistance = fog_spherical_distance(Position);
    cylindricalVertexDistance = fog_cylindrical_distance(Position);
    #endif
    vertexColor = minecraft_mix_light(Light0_Direction, Light1_Direction, Normal, Color);
    #ifndef OIT_ALPHA_ONLY
    lightMapColor = sample_lightmap(Sampler2, UV2);
    overlayColor = texelFetch(Sampler1, UV1, 0);
    #endif

    ivec3 rlk = ivec3(Color.rgb * 255.0 + 0.5);
    // (the game's own tint of a grass block in the hand has the same low bits as her body)
    rlk = rlk == ivec3(124, 189, 107) ? ivec3(0) : rlk & 7;
    rlkGone = -1.0;
    rlkPos = Position;
    if (rlk.g == 5 && rlk.b == 3) {
        // a light of its own: no lamp shades it; only a face seen from the side turns a little deeper, so the shape reads
        float side = 1.0 - abs(dot(normalize(Position), normalize(Normal)));
        vertexColor = vec4(Color.rgb * mix(vec3(1.0), vec3(0.95, 0.78, 0.95), smoothstep(0.2, 0.95, side)), Color.a);
        #ifndef OIT_ALPHA_ONLY
        lightMapColor = vec4(1.0);
        #endif
        rlkGone = float(rlk.r);
    }
    if (rlk.g == 5 && rlk.b == 4) {
        // light has no dark side: as bright at every angle, whatever the lamps of the game do
        vertexColor = Color;
        #ifndef OIT_ALPHA_ONLY
        lightMapColor = vec4(1.0);
        #endif
        rlkGone = 10.0;
    }

    rlkWine = vec4(0.0);
    ivec3 tint = ivec3(Color.rgb * 255.0 + 0.5);
    bool blade = tint.b == 61 || tint.b == 133, leaves = tint.b == 133 || (tint.b >= 77 && tint.b <= 125 && (tint.b - 77) % 8 == 0);
    if (tint.g == 45 && (tint.b == 69 || tint.b == 37 || blade || leaves)) {
        // a light of her own: from above, a little from the camera's left; a face seen from the side is brighter. It tells the shape at every time of day
        vec3 n = normalize(Normal), eye = normalize(-Position), left = normalize(vec3(-eye.z, 0.0, eye.x) + 1.0e-5);
        rlkWine.x = 0.50 + 0.36 * n.y + 0.13 * dot(n, left) + 0.07 * dot(n, eye) + (blade ? 0.16 : 0.0);
        rlkWine.y = 1.0 - abs(dot(n, eye));
        rlkWine.z = gl_VertexIndex % 4 == 0 || gl_VertexIndex % 4 == 3 ? 1.0 : 0.0;
        rlkWine.w = leaves ? mod(GameTime * 24000.0 - float(tint.r) + 40.0, 240.0) - 40.0 - (blade ? 1.5 : 0.5 * float((tint.b - 77) / 8)) : -100.0;
        vertexColor = minecraft_mix_light(Light0_Direction, Light1_Direction, Normal, vec4(1.0, 1.0, 1.0, Color.a));
        rlkGone = tint.b == 37 ? 30.0 : blade ? 21.0 : 20.0;
    }

    if (tint.g == 253 && tint.b == 254) {
        vertexColor = vec4(1.0, 1.0, 1.0, Color.a);
        rlkWine = vec4(float(tint.r) / 248.0, 0.0, 0.0, 0.0);      // how strong the lightning is
        rlkGone = 50.0;
    }

    if (studio > 0.0) {
        rlkGone = studio;
        rlkPos = vec3(gl_Position.x * ScreenSize.x / ScreenSize.y, gl_Position.yw);
        // the light of the studio: from above, a little from the left and from the viewer
        rlkWine = vec4(studio > 40.5 ? Color.rgb : vec3(min(1.0, 0.78 + 0.28 * dot(normalize(Normal), normalize(vec3(0.45, 0.62, -0.64))))), 0.0);
    }

    texCoord0 = UV0;
    #ifdef GLINT
    #ifdef GLINT_SPECIAL
    texCoordGlint = (TextureMat * vec4(UV3, 0.0, 1.0)).xy;
    #else
    texCoordGlint = (TextureMat * vec4(UV0, 0.0, 1.0)).xy;
    #endif
    #endif
}

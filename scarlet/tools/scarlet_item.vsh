#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:light.glsl>
#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>
#include <minecraft:sample_lightmap.glsl>
#include <rlk:room.glsl>
#include <rlk:studio.glsl>
#include <rlk:show.glsl>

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
// Green 250 and blue 250 = the box round 일심정토 (tools/build_story_surf.py: rlkGone 60): op_surf.glsl paints sky and water on it, by the direction one looks in.
// Green 250 and blue 254 = the vortex in the gate (61), 242 = a tear in the air that opens (62), 238 = one that shuts (63): cards one looks into (op_card there).
// Green 250 and blue 246 = the mirror image of somebody who stands on that water (64 + the low bits of red: 0 the player, 1 홍련, 2 라이덴; op_figure there).
// The red of the cards is the tick they began in (game time mod 240); of the gate 0 = it turns and stays, 1 .. 240 = one more than the tick it began to go in; of a tear 255 = it stands open.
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
        bool show = rlk_show(camera);
        gl_Position = dot(show ? Position : seen, show ? Position : seen) < 4.0 ? vec4(0.0, 0.0, 2.0, 1.0) : rlk_still(seen);
        // the white room (studio.glsl; settings/room/ui_draw): told by the light its displays are given. 11 5 = a figure, black = the shadow under it; 12 5 = the lining
        if (UV2 == ivec2(80, 176)) {
            gl_Position = rlk_lens(seen);
            studio = Color.g < 0.5 ? 42.0 : 40.0;
        }
        if (UV2 == ivec2(80, 192)) studio = 41.0;
        // the skill screen (show.glsl; settings/room/sk/draw): 12 6 = the wall, 11 6 = the sheet of the signs, before everything, 10 6 = the shadow; all else stands on the stage
        if (show) {
            studio = UV2 == ivec2(96, 192) ? 44.0 : UV2 == ivec2(96, 176) ? 45.0 : UV2 == ivec2(96, 160) ? 46.0 : 43.0;
            if (studio == 45.0) gl_Position.z = 0.95 * gl_Position.w;
            if (studio == 46.0 || studio == 43.0 && dot(Position, Position) > 4.0) gl_Position = rlk_show_lens(seen, camera);
        }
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

    if (tint.g == 250 && tint.b == 250) {
        vertexColor = vec4(1.0);
        rlkWine.x = 2.0 / (ProjMat[1][1] * ScreenSize.y);      // the width of a pixel
        rlkGone = 60.0;
    }
    if (tint.g == 250 && (tint.b == 254 || tint.b == 242 || tint.b == 238)) {
        bool gate = tint.b == 254, stands = tint.r == (gate ? 0 : 255);
        vertexColor = vec4(1.0);
        rlkWine.x = 2.0 / (ProjMat[1][1] * ScreenSize.y);
        rlkWine.y = stands ? (gate ? -1.0 : 1000.0) : mod(GameTime * 24000.0 - float(gate ? tint.r - 1 : tint.r) + 40.0, 240.0) - 40.0;      // its age in ticks
        rlkGone = gate ? 61.0 : tint.b == 242 ? 62.0 : 63.0;
    }

    if (tint.g == 250 && tint.b == 246) {
        // two grains in somebody's hip (tools/build_story_surf.py), spread over the water of 일심정토 to where the mirror image of the body is seen, 2.2 high and 1.3 wide, its left half and
        // its right one (red + 128): every corner of that image, hanging head down under the water, drawn towards the camera as far as the water. It is a hair higher along its middle:
        // where two images lie one over the other, each shows what is nearer to its own middle. (A camera in the water sees none)
        float eye = float(CameraBlockPos.y - 201) - CameraOffset.y + 0.002, hip = Position.y + eye, lift = max(hip - 0.85, 0.0);
        float high = gl_VertexIndex % 4 == 0 || gl_VertexIndex % 4 == 3 ? lift - min(0.15, 0.5 * eye) : lift + 2.2 * clamp(hip / 0.70, 0.25, 1.0);
        float x = (tint.r < 128 ? -0.65 : 0.0) + (gl_VertexIndex % 4 < 2 ? 0.0 : 0.65);
        // (each half begins at its own small grain: along the middle they lie a hair over each other, or the bare water would show between them)
        vec2 aside = normalize(vec2(-Position.z, Position.x)) * (x == 0.0 ? (tint.r < 128 ? 0.002 : -0.002) : x);
        rlkPos = vec3(Position.x + aside.x, -eye - high, Position.z + aside.y) * (eye / (eye + high) * (x == 0.0 ? 1.0 - 0.0012 / (1.0 + eye) : 1.0));
        gl_Position = eye < 0.03 ? vec4(0.0, 0.0, 2.0, 1.0) : ProjMat * ModelViewMat * vec4(rlkPos, 1.0);
        rlkWine = vec4(2.0 / (ProjMat[1][1] * ScreenSize.y), Position.x, hip, Position.z);
        rlkGone = 64.0 + float(tint.r & 127);
    }

    if (studio > 0.0) {
        rlkGone = studio;
        rlkPos = vec3(gl_Position.x * ScreenSize.x / ScreenSize.y, gl_Position.yw);
        // the light of the studio: from above, a little from the left and from the viewer
        rlkWine = vec4(studio > 40.5 ? Color.rgb : vec3(min(1.0, 0.78 + 0.28 * dot(normalize(Normal), normalize(vec3(0.45, 0.62, -0.64))))), 0.0);
        // on the stage the skills' own tint of her body stays in that light. Beside it: the veil; for the shadow, how high she is
        if (studio > 42.5) {
            if (studio == 43.0) rlkWine.rgb *= min(1.0, 0.78 + 0.28 * dot(normalize(Normal), normalize(vec3(0.45, 0.62, -0.64))));
            if (studio == 46.0) rlkWine.x = rlk_show_rise(camera);
            rlkWine.w = rlk_show_veil(camera);
        }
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

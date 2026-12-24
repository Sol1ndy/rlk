#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:light.glsl>
#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>
#include <minecraft:sample_lightmap.glsl>
#include <rlk:room.glsl>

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
// (build_mboss_hr_fx.CARD: rlkGone 10). Every other item stays as the game draws it; in the death room all of them stand still in the picture
// (room.glsl: tools/build_fade.py).
layout(location = 7) out float rlkGone;
layout(location = 8) out vec3 rlkPos;

void main() {
    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);
    vec3 camera = rlk_room_camera();
    if (rlk_in_room(camera)) {
        // (nearer than two blocks: the sword in the player's own hand, seen in the first person. It would cover the picture: thrown out)
        vec3 seen = Position + camera;
        gl_Position = dot(seen, seen) < 4.0 ? vec4(0.0, 0.0, 2.0, 1.0) : rlk_still(seen);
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

    texCoord0 = UV0;
    #ifdef GLINT
    #ifdef GLINT_SPECIAL
    texCoordGlint = (TextureMat * vec4(UV3, 0.0, 1.0)).xy;
    #else
    texCoordGlint = (TextureMat * vec4(UV0, 0.0, 1.0)).xy;
    #endif
    #endif
}

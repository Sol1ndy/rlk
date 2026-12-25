// The white room of the skins (rlk, tools/build_skin_room.py writes this file; the commands: settings/room/**). The room is the death room's with another
// lining, so room.glsl holds here too. Everything of the room that is not a figure is painted here: the wall, the floor, the signs.
#ifndef RLK_STUDIO_GLSL
#define RLK_STUDIO_GLSL

const float RLK_FAR = 24.0, RLK_MID = 4.0, RLK_HIGH = 2.80083;     // the figures' lens: from how far it looks, where they stand, half the picture there

// A place seen from the room's eye through the figures' lens, longer than the room's: nothing is pulled wide, near or far
vec4 rlk_lens(vec3 p) {
    float k = 1.0 + (p.z - RLK_MID) / RLK_FAR;
    return vec4(-p.x / RLK_HIGH * ScreenSize.y / ScreenSize.x, p.y / RLK_HIGH, 0.46 * k + 0.08, k);
}

// at: a place of the picture, 0 0 = the middle, 1 = half its height. A seamless studio: a soft pool of light on the wall, the floor a breath darker
vec3 rlk_studio(vec2 at) {
    vec2 a = vec2(at.x / 1.25, (at.y - 0.18) / 1.05), b = vec2(at.x, (at.y + 0.86) / 0.35);
    float v = mix(0.905 + 0.075 * exp(-dot(a, a)), 0.925 + 0.045 * exp(-dot(b, b)), smoothstep(0.0, 0.40, -0.60 - at.y));
    v -= 0.030 * pow(clamp((abs(at.x) - 1.05) / 0.9, 0.0, 1.0), 1.5);
    return v * vec3(0.992, 0.996, 1.004);
}

// how much of the studio's light lies between the eye and a figure: none in the middle, almost all at the sides
float rlk_mist(vec2 at) { return smoothstep(0.45, 1.55, abs(at.x)); }

// the shadow under the feet; p: from their middle, in blocks of the figure
float rlk_floor_shadow(vec2 p, vec2 at) {
    vec2 l = (p + vec2(0.125, 0.0)) / vec2(0.15, 0.17), r = (p - vec2(0.125, 0.0)) / vec2(0.15, 0.17);
    float s = 0.24 * exp(-dot(p, p) / 0.075) + 0.26 * (exp(-dot(l, l)) + exp(-dot(r, r)));
    return min(s * smoothstep(0.0, 0.25, 0.72 - length(p)), 0.5) * smoothstep(-0.735, -0.700, at.y) * (1.0 - rlk_mist(at));
}

float rlk_stroke(vec2 p, vec2 a, vec2 b) {
    vec2 d = b - a;
    return length(p - a - d * clamp(dot(p - a, d) / dot(d, d), 0.0, 1.0));
}

// The signs, in units: 540 = half the picture's height. say: what they show (settings/room/say): r = which name (0 .. 2) + 4 x the light on it (0 .. 3)
// + 16 x it is the one worn + 32 x the name's strength (0 .. 7); g = the light on the cross + 4 x on the left arrow + 16 x on the right one (0 .. 3 each).
// page: the items' atlas; from: the first texel of the room's own picture in it
vec3 rlk_signs(vec3 c, vec2 at, ivec3 say, sampler2D page, ivec2 from) {
    const vec3 INK = vec3(0.100, 0.105, 0.120), DARK = vec3(0.075, 0.080, 0.095);
    float one = 1080.0 / ScreenSize.y;                               // a pixel in units
    vec2 p = at * 540.0;
    // the arrows
    vec2 q = vec2(abs(p.x) - 388.8, p.y - 32.4);
    if (abs(q.x) < 40.0 && abs(q.y) < 70.0) {
        float on = float((p.x < 0.0 ? say.g >> 2 : say.g >> 4) & 3) / 3.0;
        float d = min(rlk_stroke(q, vec2(-12.5, 48.0), vec2(12.5, 0.0)), rlk_stroke(q, vec2(-12.5, -48.0), vec2(12.5, 0.0)));
        c = mix(c, INK, clamp(0.5 + (mix(1.2, 1.7, on) - d) / one, 0.0, 1.0) * mix(0.45, 0.95, on));
    }
    // the cross, in the corner (on a wide window not farther out than 16 : 9 minus a little)
    q = abs(vec2(p.x - (min(ScreenSize.x / ScreenSize.y, 1.75) - 0.13) * 540.0, p.y - 464.4));
    if (q.x < 24.0 && q.y < 24.0) {
        float on = float(say.g & 3) / 3.0;
        c = mix(c, INK, clamp(0.5 + (mix(1.2, 1.6, on) - rlk_stroke(q, vec2(0.0), vec2(14.0))) / one, 0.0, 1.0) * mix(0.50, 0.95, on));
    }
    // the name on its plate; the plate fills when the pointer is on it. The mark behind the name: worn, or to be put on
    q = vec2(p.x, p.y + 432.0);
    vec2 e = abs(q) - vec2(125.0, 35.0);
    float edge = max(e.x, e.y);
    if (edge < 2.0) {
        float on = float((say.r >> 2) & 3) / 3.0, word = float(say.r >> 5) / 7.0, worn = float((say.r >> 4) & 1);
        c = mix(c, INK, clamp(0.5 + (0.8 - abs(edge + 0.8)) / one, 0.0, 1.0) * 0.40 * (1.0 - on));
        c = mix(c, DARK, clamp(0.5 - edge / one, 0.0, 1.0) * 0.95 * on);
        vec3 ink = mix(INK, vec3(1.0), on);
        float mark = max(worn, on), wide = (say.r & 3) == 1 ? 27.6 : 40.5, side = -20.0 * mark;
        q.x -= side;
        // the name: 2 texels a unit, 88 px high letters in a row of 85 texels
        vec2 t = vec2(128.0 + 2.0 * q.x, 42.5 - 2.0 * q.y);
        if (all(greaterThan(t, vec2(1.0))) && all(lessThan(t, vec2(255.0, 84.0)))) {
            float sum = 0.0;
            for (int i = 0; i < 16; i++) {
                vec2 s = t + (vec2(i & 3, i >> 2) - 1.5) * 0.5 * one;
                sum += texelFetch(page, from + ivec2(floor(clamp(s, vec2(0.0), vec2(255.0, 84.0)))) + ivec2(0, 85 * (say.r & 3)), 0).r;
            }
            c = mix(c, ink, sum / 16.0 * word);
        }
        q.x -= wide + 34.0;
        float d = min(rlk_stroke(q, vec2(-12.0, -1.0), vec2(-4.0, -9.0)), rlk_stroke(q, vec2(-4.0, -9.0), vec2(12.0, 10.0)));
        c = mix(c, ink, clamp(0.5 + (1.5 - d) / one, 0.0, 1.0) * mix(0.70, 1.0, on) * mark * word);
    }
    return c;
}

#endif

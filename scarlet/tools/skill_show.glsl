// The skill screen (rlk, tools/build_skill_room.py writes this file; the commands: settings/room/sk/**). It stands in the white room of the skins (studio.glsl): the
// avatar does her skills on a stage behind the room's south wall. Everything there is seen through one long lens, so that she stands in the middle of the
// picture as large as a figure of that room, and is painted for a white wall. The signs lie on a sheet of their own before it all.
#ifndef RLK_SHOW_GLSL
#define RLK_SHOW_GLSL

#include <rlk:studio.glsl>

const vec3 RLK_HOME = vec3(1.0, -0.62, 11.1);                  // the middle of the stage, from the room's eye
const vec2 RLK_FRONT = vec2(-0.7880108, -0.6156615);           // where the avatar looks, on the ground (x, z): to the right of the picture, a little towards the viewer
const float RLK_DOWN = 0.1134464;                              // the lens looks down on her by 6.5 degrees
const float RLK_LONG = 20.0, RLK_STAGE = 2.5;                  // from how far it looks; half the picture there (blocks)
const float RLK_VEIL = 0.36;                                   // how far the camera's place is moved for the veil
const float RLK_SOLES = -100.0 / 540.0;                        // where she stands in the picture (half heights)

// What the commands tell (settings/room/sk/seat): the picture never shows where the camera really is, so its place in the player's cell carries it, as smooth
// between the ticks as a camera is. South: 0.06 b = 베타, 0.26 b = 버스트, + 0.05 for every block she has gone on; east: 0.36 b = the stage is veiled; down: 0.25 b
// for every block she is in the air. (The skins' room and the death room keep the camera in the eye.)
bool rlk_show(vec3 camera) { return camera.z > 0.03; }
bool rlk_show_red(vec3 camera) { return camera.z > 0.24; }
float rlk_show_way(vec3 camera) { return clamp((camera.z - (camera.z > 0.24 ? 0.26 : 0.06)) / 0.05, 0.0, 3.4); }
float rlk_show_rise(vec3 camera) { return clamp(-camera.y / 0.25, 0.0, 5.4); }
float rlk_show_veil(vec3 camera) { return smoothstep(0.1, 0.8, camera.x / RLK_VEIL); }      // (the camera's last steps are small: whole before it stands there, gone before it is back)

// A place of the stage, seen from the room's eye, through that lens. It goes half the way with her when she steps on, and up with her when she leaps: then it
// draws back, so that a leap of five blocks stays in the picture. Everything lies before the wall (depth: 1 = near)
vec4 rlk_show_lens(vec3 p, vec3 camera) {
    float rise = rlk_show_rise(camera), s = 1.0 / (1.0 + 0.09 * rise);
    p -= RLK_HOME;
    p.xz -= RLK_FRONT * 0.5 * rlk_show_way(camera);
    p.y -= rise;
    float far = cos(RLK_DOWN) * p.z - sin(RLK_DOWN) * p.y, up = cos(RLK_DOWN) * p.y + sin(RLK_DOWN) * p.z, k = 1.0 + far / RLK_LONG;
    return vec4(-p.x * s / RLK_STAGE * ScreenSize.y / ScreenSize.x, up * s / RLK_STAGE + (RLK_SOLES + 0.063 * rise) * k, 0.505 * k + 0.1, k);
}

// How far what stands on the stage has gone into the wall: at the picture's sides, and from the keys down to the name, so that a braid that hangs from her in a
// somersault and the shadow under a leap never lie behind the words. at: a place of the picture, as for the signs
float rlk_show_edge(vec2 at) { return max(smoothstep(1.10, 1.60, abs(at.x)), 1.0 - smoothstep(-232.0 / 540.0, -205.0 / 540.0, at.y)); }

// The soft shadow on the ground. p: from under her, in blocks (x along the picture, y away from the viewer)
vec3 rlk_show_shadow(vec3 wall, vec2 p, float rise, float veil) {
    p /= 1.0 + 0.10 * rise;
    vec2 a = p / vec2(0.66, 0.92), b = (p - vec2(0.06, 0.0)) / vec2(0.34, 0.60);
    float dark = (0.21 * exp(-dot(a, a)) + 0.17 * exp(-dot(b, b))) * (1.0 - smoothstep(0.85, 1.28, max(abs(p.x), abs(p.y)))) / (1.0 + 1.4 * rise) * (1.0 - veil);
    return mix(wall, vec3(0.235, 0.243, 0.275), dark);
}

// ---- the signs, in units: 540 = half the picture's height
// the words: where each lies on the sheet's own picture (texel x, y, how wide, which colour holds it), 2 texels a unit. One wider than the picture (RLK_WIDE) begins at
// its left edge and goes on in the row below
//WORDS//

// how much of a pixel word n covers; q: from the middle of its base line. box: how high its row is and how far down the base line lies (texels)
float rlk_word(sampler2D page, ivec2 from, int n, vec2 q, vec2 box, float one) {
    ivec4 r = RLK_WORD[n];
    vec2 t = vec2(0.5 * float(r.z) + 2.0 * q.x, box.y - 2.0 * q.y), end = vec2(float(r.z), box.x) - 1.0;
    if (any(lessThan(t, vec2(-1.0))) || any(greaterThan(t, end + 2.0))) return 0.0;
    float sum = 0.0;
    for (int i = 0; i < 16; i++) {
        vec2 s = t + (vec2(i & 3, i >> 2) - 1.5) * 0.5 * one;
        ivec2 at = ivec2(clamp(floor(s), vec2(0.0), end));
        sum += texelFetch(page, from + r.xy + ivec2(at.x % RLK_WIDE, at.y + at.x / RLK_WIDE * int(box.x)), 0)[r.w];
    }
    return sum / 16.0;
}

// lay ink on what is there already (both with the colour times its cover)
void rlk_lay(inout vec4 under, vec3 ink, float cover) { under = under * (1.0 - cover) + vec4(ink, 1.0) * cover; }

float rlk_plate(vec2 p, vec2 half_size, float r) {
    vec2 e = abs(p) - half_size + r;
    return length(max(e, vec2(0.0))) + min(max(e.x, e.y), 0.0) - r;
}

// a key; mid: its middle. pressed 0 .. 1: it goes down into its own edge
void rlk_key(inout vec4 c, sampler2D page, ivec2 from, vec2 p, vec2 mid, float wide, int word, float pressed, float one) {
    vec2 q = p - mid;
    if (abs(q.x) > wide + 4.0 || abs(q.y) > 34.0) return;
    rlk_lay(c, vec3(0.690, 0.702, 0.730), clamp(0.5 - rlk_plate(q + vec2(0.0, 4.0), vec2(wide, 25.0), 9.0) / one, 0.0, 1.0));
    q.y += 3.5 * pressed;
    float d = rlk_plate(q, vec2(wide, 25.0), 9.0);
    rlk_lay(c, mix(vec3(0.588, 0.600, 0.627), vec3(0.400, 0.412, 0.445), pressed), clamp(0.5 - d / one, 0.0, 1.0));
    rlk_lay(c, mix(vec3(0.988, 0.988, 0.992), vec3(0.905, 0.912, 0.925), pressed), clamp(0.5 - (d + 1.6) / one, 0.0, 1.0));
    rlk_lay(c, vec3(0.102, 0.106, 0.122), rlk_word(page, from, word, q + vec2(0.0, 8.8), RLK_BOX, one));
}

// everything that belongs to one page (0 .. 7): caption, keys, name, price, the line and the words under it
vec4 rlk_page(int n, vec2 p, float pressed, sampler2D page, ivec2 from, float one) {
    const vec3 SOFT = vec3(0.424, 0.435, 0.463);
    vec4 c = vec4(0.0);
    int red = n >> 2;
    if (p.y > 440.0) {
        rlk_lay(c, SOFT, rlk_word(page, from, red, p - vec2(0.0, 462.0), RLK_BOX, one));
        return c;
    }
    if (p.y > -212.0) {
        // the keys: right click or ALT, a plus, the number
        float wide = RLK_KEY[red], left = -wide - 50.5;                         // the whole row is centred: key 2 x wide, gap 49, key 52
        rlk_key(c, page, from, p, vec2(left + wide, -176.0), wide, 2 + red, pressed, one);
        rlk_key(c, page, from, p, vec2(-left - 26.0, -176.0), 26.0, 5 + (n & 3), pressed, one);
        rlk_lay(c, SOFT, rlk_word(page, from, 4, p - vec2(left + 2.0 * wide + 24.5, -185.0), RLK_BOX, one));
        return c;
    }
    if (p.y > -292.0) {
        rlk_lay(c, vec3(0.075, 0.078, 0.094), rlk_word(page, from, 9 + n, p - vec2(0.0, -272.0), RLK_BIG, one));
        // the price: sets of four squares
        vec2 q = vec2(p.x - RLK_NAME[n] - 62.5, -245.0 - p.y);
        float set = floor(q.x / 32.0);
        if (q.x > -2.0 && set < RLK_PRICE[n] && q.y > -2.0 && q.y < 23.0) {
            q.x -= 32.0 * max(set, 0.0);
            q = abs(q - 12.0 * step(10.5, q) - 4.5) - 4.5;
            float d = max(q.x, q.y);
            rlk_lay(c, red > 0 ? vec3(0.667, 0.306, 0.329) : vec3(0.471, 0.486, 0.518), clamp(0.5 - d / one, 0.0, 1.0));
            rlk_lay(c, vec3(0.980, 0.984, 0.992), clamp(0.5 - (d + 1.3) / one, 0.0, 1.0));
        }
        return c;
    }
    rlk_lay(c, vec3(0.714, 0.725, 0.749), clamp(0.5 + (0.6 - abs(p.y + 298.0)) / one, 0.0, 1.0) * clamp((230.0 - abs(p.x)) / 40.0, 0.0, 1.0));
    int row = int(floor((-312.0 - p.y) / 42.0));
    if (row >= 0 && row < 3 && RLK_LINE[3 * n + row] >= 0) rlk_lay(c, vec3(0.204, 0.212, 0.235), rlk_word(page, from, RLK_LINE[3 * n + row], p + vec2(0.0, 344.0 + 42.0 * float(row)), RLK_BOX, one));
    return c;
}

// at: a place of the picture, 0 0 = the middle, 1 = half its height. say: what the sheet shows (settings/room/sk/say): r = the page 0 .. 7 + 8 x the page before
// + 64 x how deep the keys are pressed (0 .. 3); g = how far the page has taken the other's place (0 .. 7) + 8 x the diamond pointed at + 64 x the light on it
// (0 .. 3); b = the light on the cross + 4 x on the left arrow + 16 x on the right one. page: the items' atlas; from: the first texel of the sheet's picture in it.
// -> the ink and how much of the pixel it covers
vec4 rlk_show_signs(vec2 at, ivec3 say, sampler2D page, ivec2 from) {
    const vec3 INK = vec3(0.100, 0.105, 0.120);
    float one = 1080.0 / ScreenSize.y;                               // a pixel in units
    vec2 p = at * 540.0;
    float turn = float(say.g & 7) / 7.0;
    int now = say.r & 7, was = (say.r >> 3) & 7;
    vec4 c = vec4(0.0);
    if (p.y > 440.0 && p.y < 490.0 && abs(p.x) < 120.0 || p.y < -142.0 && p.y > -450.0 && abs(p.x) < 560.0) {
        float pressed = float(say.r >> 6) / 3.0;
        c = rlk_page(now, p, pressed, page, from, one);
        if (turn < 1.0 && was != now) {
            // what both pages share stays (the line; caption and first key while the kind of skill is the same). Words would lie one over the other: the old ones go first,
            // then the new ones come
            vec4 old = rlk_page(was, p, 0.0, page, from, one);
            bool words = abs(p.y + 298.0) > 3.0 && (p.y < -212.0 || was >> 2 != now >> 2);
            c = !words ? mix(old, c, turn) : turn < 0.5 ? old * (1.0 - 2.0 * turn) : c * (2.0 * turn - 1.0);
        }
    }
    // the eight diamonds
    vec2 q = vec2(p.x - 13.0 * sign(p.x), p.y - 432.0);
    if (abs(p.x) > 13.0 && abs(q.x) < 104.0 && abs(q.y) < 14.0) {
        int i = clamp(int(floor(q.x / 26.0)) + 4, 0, 7);
        q.x -= 26.0 * (float(i) - 3.5);
        float on = i == ((say.g >> 3) & 7) ? float(say.g >> 6) / 3.0 : 0.0, here = i == now ? turn : i == was ? 1.0 - turn : 0.0;
        float d = (abs(q.x) + abs(q.y) - mix(5.0, 6.5, max(here, on))) * 0.7071;
        vec3 line = i > 3 ? mix(vec3(0.667, 0.306, 0.329), vec3(0.560, 0.120, 0.160), max(on, here)) : mix(vec3(0.588, 0.600, 0.627), INK, max(on, here));
        rlk_lay(c, line, clamp(0.5 + (0.7 - abs(d)) / one, 0.0, 1.0));
        rlk_lay(c, line, clamp(0.5 - d / one, 0.0, 1.0) * max(here, 0.18 * on));
    }
    // the arrows
    q = vec2(abs(p.x) - 640.0, p.y - 108.0);
    if (abs(q.x) < 40.0 && abs(q.y) < 70.0) {
        float on = float((p.x < 0.0 ? say.b >> 2 : say.b >> 4) & 3) / 3.0;
        float d = min(rlk_stroke(q, vec2(-12.0, 48.0), vec2(13.0, 0.0)), rlk_stroke(q, vec2(-12.0, -48.0), vec2(13.0, 0.0)));
        rlk_lay(c, INK, clamp(0.5 + (mix(1.2, 1.7, on) - d) / one, 0.0, 1.0) * mix(0.45, 0.95, on));
    }
    // the cross, in the corner (as in studio.glsl)
    q = abs(vec2(p.x - (min(ScreenSize.x / ScreenSize.y, 1.75) - 0.13) * 540.0, p.y - 464.4));
    if (q.x < 24.0 && q.y < 24.0) {
        float on = float(say.b & 3) / 3.0;
        rlk_lay(c, INK, clamp(0.5 + (mix(1.2, 1.6, on) - rlk_stroke(q, vec2(0.0), vec2(14.0))) / one, 0.0, 1.0) * mix(0.50, 0.95, on));
    }
    return c;
}

#endif

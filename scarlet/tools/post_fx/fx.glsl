#ifndef RLK_FX_GLSL
#define RLK_FX_GLSL
// Written by tools/build_post_fx.py from tools/post_fx/fx.glsl: what the post effects of this pack share.
// A number of ticks in three 8-bit channels (1/512 tick, up to 32767): the clock of an effect lives in a 2 x 1 picture (post/clock.fsh).
float rlk_dec(vec4 c) { return dot(floor(c.rgb * 255.0 + 0.5), vec3(65536.0, 256.0, 1.0)) / 512.0; }
vec4 rlk_enc(float t) { float n = floor(t * 512.0 + 0.5); return vec4(floor(n / 65536.0), mod(floor(n / 256.0), 256.0), mod(n, 256.0), 255.0) / 255.0; }
float rlk_hash(vec2 p) { vec3 q = fract(vec3(p.xyx) * 0.1031); q += dot(q, q.yzx + 33.33); return fract((q.x + q.y) * q.z); }
float rlk_noise(vec2 p) {
    vec2 i = floor(p), f = fract(p); f = f * f * (3.0 - 2.0 * f);
    return mix(mix(rlk_hash(i), rlk_hash(i + vec2(1, 0)), f.x), mix(rlk_hash(i + vec2(0, 1)), rlk_hash(i + vec2(1, 1)), f.x), f.y);
}
float rlk_luma(vec3 c) { return dot(c, vec3(0.299, 0.587, 0.114)); }
vec3 rlk_screen(vec3 a, vec3 b) { return 1.0 - (1.0 - a) * (1.0 - clamp(b, 0.0, 1.0)); }
#endif

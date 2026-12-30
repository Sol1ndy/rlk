// The sea of 「the strength」: its light (1 the place as it always is, 0 dark), the lightning, and how high the water stands. Ticks count from 577 on; at BACK the light comes back with one stroke
#define BACK 125.0
float gone, light, flash, up;          // up: 0 .. 1, how far the great wave has risen
vec2 flash_at;
// every stroke: when, where it comes down (x, z from the middle), how bright (the bolts themselves: scene_c5.py, strength())
const vec4 STROKES[7] = vec4[7](vec4(70.0, 26.0, -7.0, 0.45), vec4(86.0, 20.0, 27.0, 0.8), vec4(89.0, 24.0, 4.0, 0.7), vec4(98.0, 17.0, -8.0, 1.0), vec4(107.0, 23.0, 31.0, 0.85), vec4(110.0, 16.0, 1.0, 0.9), vec4(118.0, 21.0, 6.5, 1.0));
void c5_begin() {
    gone = rlk_t();
    light = gone < BACK ? mix(1.0, 0.10, smoothstep(42.0, 88.0, gone)) : 1.0;
    up = gone < BACK ? pow(smoothstep(-6.0, 122.0, gone), 1.25) : 0.0;
    flash = 0.0; flash_at = vec2(20.0, 0.0);
    for (int i = 0; i < 7; i++) {
        float a = gone - STROKES[i].x, f = a < 0.0 || a > 10.0 ? 0.0 : STROKES[i].w * (exp(-0.38 * a) * (a > 1.0 && a < 2.0 ? 0.45 : 1.0));
        if (f > flash) { flash = f; flash_at = STROKES[i].yz; }
    }
}
// a sheet of waves that repeats (story_c5.py waves(): r long hills, g torn foam, b small waves)
vec4 wave_at(vec2 p) { return texture(WaveSampler, (fract(p) * 512.0 + 1.0) / 514.0); }
// the great wave: how far a place lies behind its crest (b), and how high the crest stands there
vec2 wall(vec2 p) {
    float z = p.y + 6.0, front = mix(104.0, 38.0, up) + 4.0 * sin(z * 0.049 + 0.6) + 2.0 * sin(z * 0.113 + 2.0) - 0.0030 * z * z;
    return vec2(p.x - front, 36.0 * up * (0.86 + 0.13 * sin(z * 0.041 + 2.2 + gone * 0.006) + 0.07 * sin(z * 0.103 + 0.4 - gone * 0.01)));
}
// how high the sea stands: x, z from the middle
float sea(vec2 p) {
    vec2 w = wall(p);
    float r = length(p - vec2(0.0, 3.5)), u = w.x / 14.0;
    float h = w.y * (u < 0.0 ? 0.80 * exp(3.4 * u) + 0.20 * exp(0.75 * u) : exp(-u * u * 0.12));       // a long hollow foot, then steeply up to the crest
    // before it the swell runs in from the east, in long lines
    float ph = p.x * 0.30 + 0.5 * sin(p.y * 0.06 + 1.0) + 0.06 * p.y + gone * 0.13, s = pow(0.5 + 0.5 * sin(ph), 2.0);
    return h + smoothstep(8.0, 30.0, r) * up * (2.2 * s + 0.9 * pow(0.5 + 0.5 * sin(p.x * 0.17 - p.y * 0.21 + gone * 0.09), 2.0)) * smoothstep(0.5, -1.2, u);
}

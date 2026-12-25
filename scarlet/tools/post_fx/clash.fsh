// The light of two blades that meet, for the locked scenes: one source for all sizes. clash_<name>.fsh sets the constants below and takes this text in
// (//@use clash). Lengths are shares of the picture's width, times are ticks, colours are read from the original's frames.
#ifndef KIND
#define KIND 1                   // 0 small, 1 big, 2 the largest, 3 the kick, 4 the hilt on the hat, 5 a held lock (sparks, a heated point)
#endif
#ifndef CEN
#define CEN vec2(0.5, 0.5)       // the contact in the picture (from the left, from below)
#endif
#ifndef ANG
#define ANG 45.0                 // the way of the cut (small ones), degrees from the right, counter-clockwise
#endif
#ifndef SIZE
#define SIZE 1.0
#endif
#ifndef FLARE
#define FLARE 0.033              // the band across the picture at its first ticks
#endif
#ifndef BOLTS
#define BOLTS 7                  // lines of lightning
#endif
#ifndef ARCH
#define ARCH 0.0                 // 1: the lightning in arches that come down beside the two
#endif
#ifndef ROLL
#define ROLL 0.0                 // the picture is already tilted by this (degrees): the depth is read where it was
#endif
#ifndef NEAR
#define NEAR 4.5                 // nearer than this = the two bodies
#endif
const float TAU = 6.2831853;
float line(float x, float s) { float i = floor(x); return mix(rlk_hash(vec2(i, s)), rlk_hash(vec2(i + 1.0, s)), x - i); }
float seg(vec2 p, vec2 a, vec2 b) { vec2 d = b - a, q = p - a; return length(q - d * clamp(dot(q, d) / max(dot(d, d), 1e-9), 0.0, 1.0)); }
vec3 add(vec3 c, vec3 l) { return 1.0 - (1.0 - clamp(c, 0.0, 1.0)) * exp(-max(l, 0.0)); }

// thin rays from the contact: n of them, from r0 to r1, w wide at the root
float rays(vec2 p, float n, float s, float r0, float r1, float w) {
    float r = length(p), a = (atan(p.y, p.x) / TAU + 0.5) * n, k = floor(a), h = rlk_hash(vec2(k, s)), g = rlk_hash(vec2(k, s + 7.0));
    float d = abs(fract(a) - 0.5 - (g - 0.5) * 0.7) / n * TAU * r, lo = r0 * (0.35 + 0.65 * g), hi = max(lo + 0.01, r1 * (0.45 + 0.75 * h * h));
    float u = (r - lo) / (hi - lo);
    return smoothstep(0.0, 0.12, u) * (1.0 - smoothstep(0.55, 1.0, u)) * (1.0 - smoothstep(0.35, 1.0, d / (w * (0.5 + h) * (1.0 - 0.55 * clamp(u, 0.0, 1.0)))));
}

// one line of lightning along the x axis of p, len long: the distance to it, .x; how far along, .y
vec2 bolt(vec2 p, float len, float bend, float s) {
    float u = p.x / len, e = 0.012, env = min(1.0, u * 6.0);
    vec2 y = vec2(0.0);
    for (int i = 0; i < 2; i++) {
        float v = u + float(i) * e;
        y[i] = ((line(v * 6.0, s) - 0.5) * 0.17 + (line(v * 17.0, s + 3.0) - 0.5) * 0.075 + (line(v * 43.0, s + 5.0) - 0.5) * 0.03) * env + bend * v * (1.0 - v) * 4.0 * 0.25;
    }
    float k = (y.y - y.x) / e;
    return vec2(u < 0.0 || u > 1.0 ? 9.0 : abs(p.y - y.x * len) / sqrt(1.0 + k * k), u);
}
vec3 lightning(vec2 p, float t, float on) {
    vec3 o = vec3(0.0);
    float beat = floor(t * 0.5);
    for (int i = 0; i < BOLTS; i++) {
        float f = float(i), h = rlk_hash(vec2(f, 2.0)), side = mod(f, 2.0) < 0.5 ? 1.0 : -1.0, s = f * 13.0 + beat * 5.0;
        if (rlk_hash(vec2(f, beat + 40.0)) < 0.22) continue;
        float a = mix((h - 0.55) * 0.95, 0.25 + 0.5 * h, ARCH), len = mix(0.36 + 0.34 * rlk_hash(vec2(f, 9.0)), 0.30 + 0.12 * h, ARCH);
        vec2 q = vec2(p.x * side, p.y), d = vec2(cos(a), sin(a));
        vec2 b = bolt(vec2(dot(q, d), dot(q, vec2(-d.y, d.x))), len, mix(h - 0.6, -1.9 - h, ARCH), s);
        float w = 0.0021 * (1.15 - 0.6 * b.y);
        o += (vec3(1.0, 0.985, 0.92) * (1.0 - smoothstep(0.6, 1.4, b.x / w)) * 2.6 + vec3(1.0, 0.62, 0.25) * 0.55 * exp(-b.x / 0.0055)) * (1.0 - smoothstep(0.75, 1.0, b.y));
    }
    return o * on;
}

// short bars of light thrown out of the contact, slowing down and falling: n of them, thrown at tick 0 of t
vec3 sparks(vec2 p, float t, float n, float s, float v, float len, float w, float life, float up) {
    if (t <= 0.0 || t >= life) return vec3(0.0);
    const float K = 0.11, G = 0.0011;
    vec2 q = p + vec2(0.0, 0.5 * G * t * t);
    vec3 o = vec3(0.0);
    float a = (atan(q.y, q.x) / TAU + 0.5) * n, k0 = floor(a);
    for (float j = -1.0; j < 1.5; j++) {
        float k = mod(k0 + j, n), h = rlk_hash(vec2(k, s)), g = rlk_hash(vec2(k, s + 3.0)), m = rlk_hash(vec2(k, s + 6.0));
        float b = ((k + 0.5 + (g - 0.5) * 0.9) / n - 0.5) * TAU, sp = v * (0.30 + 0.95 * h) * (1.0 + up * sin(b)), end = life * (0.45 + 0.55 * m);
        if (t > end) continue;
        float s1 = sp * (1.0 - exp(-K * t)) / K, dt = len * (0.4 + g) / max(sp * exp(-K * t), 0.004), t0 = max(0.0, t - dt), s0 = max(sp * (1.0 - exp(-K * t0)) / K, s1 - len * (0.5 + 1.1 * g));
        vec2 e = vec2(cos(b), sin(b));
        float d = seg(q, e * s1, e * s0 + vec2(0.0, 0.5 * G * (t * t - t0 * t0)) * 0.6), ww = w * (0.6 + 0.8 * m), age = t / end;
        vec3 hot = mix(vec3(1.0, 0.97, 0.86), mix(vec3(0.98, 0.85, 0.65), vec3(0.95, 0.42, 0.16), smoothstep(0.5, 1.0, age)), smoothstep(0.1, 0.6, age));
        o += (hot * 3.2 * (1.0 - smoothstep(0.55, 1.1, d / ww)) + hot * vec3(0.9, 0.5, 0.2) * 0.35 * exp(-d / (ww * 1.8))) * (1.0 - smoothstep(0.8, 1.0, age));
    }
    return o;
}

// the band of light across the whole picture: th thick, red when it goes out
vec3 band(vec2 p, float th, float red) {
    float d = abs(p.y) / (th * 0.5 * (1.0 + 0.35 * exp(-abs(p.x) * 9.0)));
    vec3 c = mix(mix(vec3(1.0, 0.99, 0.62), vec3(0.99, 0.80, 0.26), smoothstep(0.25, 1.0, d)), mix(vec3(0.86, 0.33, 0.10), vec3(0.62, 0.18, 0.24), smoothstep(0.0, 0.4, abs(p.x))), red);
    return c * (2.4 * (1.0 - smoothstep(0.62, 1.12, d)) + 0.42 * exp(-d * 0.55)) * (1.0 - 0.25 * smoothstep(0.1, 0.6, abs(p.x)));
}
// a white heart with a ragged golden edge, r = its radius
vec3 heart(vec2 p, float r, float s) {
    float a = atan(p.y, p.x), d = length(p) / (r * (0.82 + 0.36 * rlk_noise(vec2(a * 5.0 + 20.0, s))));
    return vec3(1.0, 0.995, 0.955) * 5.0 * (1.0 - smoothstep(0.55, 1.05, d)) + vec3(1.0, 0.83, 0.32) * 2.2 * exp(-max(0.0, d - 0.55) * 1.9) + vec3(1.0, 0.62, 0.20) * 0.55 * exp(-d * 0.42);
}

void main() {
    float t = rlk_t(), asp = OutSize.y / OutSize.x;
    vec2 p = (texCoord - CEN) * vec2(1.0, asp), du = texCoord - 0.5;
    if (ROLL != 0.0) {
        float a = radians(ROLL), z = cos(a) + abs(sin(a)) / asp;
        du = vec2(du.x, du.y * asp) / z; du = vec2(du.x * cos(a) + du.y * sin(a), (-du.x * sin(a) + du.y * cos(a)) / asp);
    }
    float body = 1.0 - smoothstep(NEAR - 0.4, NEAR + 0.4, 0.05 / max(texture(DepthSampler, du + 0.5).r, 1e-5));
    vec3 c = texture(InSampler, texCoord).rgb, l = vec3(0.0);
    float r = length(p), gold = 0.0, dim = 0.0;
    vec2 cut = vec2(cos(radians(ANG)), sin(radians(ANG)));
#if KIND == 1 || KIND == 2
    gold = 1.0 - smoothstep(1.5, 6.0, t); dim = 1.0 - smoothstep(2.0, 9.0, t);
#elif KIND == 0
    gold = 0.8 * (1.0 - smoothstep(0.8, 3.2, t)); dim = 0.45 * (1.0 - smoothstep(1.0, 4.0, t));
#elif KIND == 3
    gold = 0.7 * (1.0 - smoothstep(1.0, 5.0, t)); dim = 0.6 * (1.0 - smoothstep(1.0, 6.0, t));
#elif KIND == 4
    gold = 0.0; dim = 0.5 * (1.0 - smoothstep(1.0, 6.0, t));
#endif
#if KIND == 2 || KIND == 3
    {   // the picture is drawn out from the contact
        float k = (KIND == 2 ? 0.16 : 0.11) * (1.0 - smoothstep(0.0, 6.0, t)); vec3 b = vec3(0.0);
        for (int i = 0; i < 10; i++) b += texture(InSampler, CEN + (texCoord - CEN) * (1.0 - k * (float(i) + rlk_hash(gl_FragCoord.xy)) / 10.0)).rgb;
        c = mix(c, b / 10.0, smoothstep(0.0, 0.02, k));
    }
#endif
    // the bodies stand in the light of the contact, what lies behind them goes dark
    float lum = rlk_luma(c), lit = 0.60 + 0.95 * exp(-r * 2.6);
    vec3 au = mix(mix(vec3(0.10, 0.045, 0.01), vec3(0.80, 0.52, 0.13), smoothstep(0.02, 0.42, lum)), vec3(1.0, 0.92, 0.50), smoothstep(0.38, 0.85, lum)) * lit;
    c = mix(c, mix(c * mix(vec3(1.0), vec3(0.62, 0.50, 0.46), dim), mix(c, au, gold), body), 1.0);
#if KIND == 1
    float g = SIZE * (t < 1.5 ? 1.0 : exp(-(t - 1.5) * 0.42));
    l += heart(p, 0.115 * g, floor(t)) * (1.0 - smoothstep(5.0, 9.0, t));
    l += band(p, t < 2.0 ? FLARE : t < 6.0 ? mix(FLARE, 0.017, min(1.0, (t - 2.0) * 0.6)) : 0.006, smoothstep(5.0, 7.0, t)) * (1.0 - smoothstep(7.0, 10.0, t));
    float o = 1.0 - exp(-t * 0.5), f = 1.0 - smoothstep(4.0, 7.0, t);
    l += mix(vec3(1.0, 0.985, 0.90), vec3(1.0, 0.80, 0.34), smoothstep(0.10, 0.32, r)) * 2.7 * f * (rays(p, 61.0, 1.0, 0.03 + 0.07 * o, 0.11 + 0.19 * o, 0.0042) + rays(p, 43.0, 2.0, 0.05 + 0.11 * o, 0.13 + 0.26 * o, 0.0036));
    l += vec3(1.0, 0.75, 0.32) * 0.35 * f * rays(p, 23.0, 5.0, 0.0, 0.62, 0.02);
    l += lightning(p, t, smoothstep(4.0, 5.0, t) * (1.0 - smoothstep(13.0, 17.0, t)) * (0.65 + 0.35 * rlk_hash(vec2(floor(t), 4.0))));
    l += sparks(p, t - 1.5, 41.0, 11.0, 0.040, 0.017, 0.0020, 17.0, 0.25) + sparks(p, t - 2.5, 31.0, 17.0, 0.026, 0.013, 0.0017, 16.0, 0.35) + sparks(p, t - 1.0, 17.0, 23.0, 0.058, 0.030, 0.0027, 14.0, 0.1);
#elif KIND == 2
    float o = 1.0 - exp(-t * 0.8), f = 1.0 - smoothstep(4.5, 9.0, t);
    l += heart(p, 0.17 * (t < 2.0 ? 1.0 : exp(-(t - 2.0) * 0.35)), floor(t)) * (1.0 - smoothstep(6.0, 10.0, t)) + vec3(1.0, 0.86, 0.50) * 1.5 * exp(-r * 2.4) * f;
    l += band(p, t < 3.0 ? 0.052 : t < 7.0 ? 0.022 : 0.006, smoothstep(6.0, 8.0, t)) * (1.0 - smoothstep(8.0, 12.0, t));
    l += mix(vec3(1.0, 0.99, 0.92), vec3(1.0, 0.84, 0.42), smoothstep(0.22, 0.62, r)) * 3.0 * f * (rays(p, 37.0, 1.0, 0.03 + 0.26 * o, 0.30 + 0.62 * o, 0.0085) + rays(p, 53.0, 2.0, 0.02 + 0.13 * o, 0.18 + 0.42 * o, 0.0055) + rays(p, 29.0, 3.0, 0.10 + 0.40 * o, 0.45 + 0.55 * o, 0.011));
    l += lightning(p, t, smoothstep(6.0, 7.0, t) * (1.0 - smoothstep(14.0, 18.0, t)));
    l += sparks(p, t - 2.0, 37.0, 11.0, 0.060, 0.030, 0.0034, 17.0, 0.2) + sparks(p, t - 3.0, 31.0, 17.0, 0.036, 0.020, 0.0024, 17.0, 0.3) + sparks(p, t - 4.0, 23.0, 29.0, 0.022, 0.015, 0.0022, 15.0, 0.4);
#elif KIND == 0
    float x = dot(p, cut), y = dot(p, vec2(-cut.y, cut.x)), L = 0.13 * SIZE * (0.35 + 0.65 * min(1.0, t));
    l += heart(p, 0.034 * SIZE * (1.0 - 0.6 * smoothstep(1.5, 4.0, t)), floor(t)) * (1.0 - smoothstep(2.0, 4.5, t));
    float w = 0.0062 * SIZE * (1.0 - pow(min(1.0, abs(x) / L), 2.2)), d = abs(y) / max(w, 1e-4);
    l += (vec3(1.0, 0.98, 0.93) * 4.0 * (1.0 - smoothstep(0.55, 1.05, d)) * step(abs(x), L) + vec3(1.0, 0.72, 0.32) * 0.9 * exp(-abs(y) / 0.010) * (1.0 - smoothstep(0.7, 1.1, abs(x) / L))) * (1.0 - smoothstep(1.6, 3.2, t));
    // the line breaks into pieces that drift off it and fall
    if (t > 1.6 && t < 13.0) {
        float e = t - 1.6; vec2 q = vec2(x, y) + vec2(cut.y, cut.x) * 0.00055 * e * e;
        for (float m = 0.0; m < 3.0; m++) {
            float n = 20.0, u = (q.x / (L * 1.25) * 0.5 + 0.5) * n, k = floor(u);
            float h = rlk_hash(vec2(k, 31.0 + m)), j = rlk_hash(vec2(k, 35.0 + m)), en = 5.0 + 7.0 * j;
            vec2 at = vec2(((k + 0.2 + 0.6 * h) / n * 2.0 - 1.0) * L * 1.25, (h - 0.5) * 0.010 * e * (0.4 + m) * SIZE), dl = vec2(0.004 + 0.007 * j, (h - 0.5) * 0.009);
            if (k >= 0.0 && k < n && e < en) l += vec3(1.0, 0.86, 0.62) * 3.0 * (1.0 - smoothstep(0.6, 1.1, seg(q, at - dl, at + dl) / 0.0019)) * (1.0 - e / en * 0.6);
        }
    }
    l += band(p, 0.010 * SIZE, 0.0) * 0.55 * (1.0 - smoothstep(0.10, 0.30, abs(p.x) / SIZE)) * (1.0 - smoothstep(1.0, 3.5, t));
    l += vec3(1.0, 0.92, 0.66) * 2.0 * (1.0 - smoothstep(2.0, 4.0, t)) * rays(p, 47.0, 1.0, 0.012, 0.07 * SIZE, 0.0026);
    l += sparks(p, t - 0.6, 29.0, 11.0, 0.024 * SIZE, 0.012, 0.0017, 13.0, 0.2) + sparks(p, t - 1.2, 17.0, 19.0, 0.014, 0.009, 0.0015, 12.0, 0.4);
    // the thin golden thread behind the blade's tip
    {
        vec2 q = p - vec2(-0.05, -0.12) * SIZE; float a = atan(q.y, q.x), R = 0.17 * SIZE * (1.0 + 0.10 * sin(a * 3.0));
        l += vec3(1.0, 0.80, 0.36) * 1.5 * (1.0 - smoothstep(0.5, 1.2, abs(length(q) - R) / 0.0013)) * smoothstep(0.15, 0.7, a) * (1.0 - smoothstep(1.0, 1.9, a)) * smoothstep(1.0, 2.0, t) * (1.0 - smoothstep(5.0, 12.0, t));
    }
#elif KIND == 3
    float f = 1.0 - smoothstep(0.8, 2.6, t), R = 0.105 + 0.030 * t, n = rlk_noise(vec2(atan(p.y, p.x) * 4.0 + 9.0, t * 0.7)) * 0.6 + rlk_noise(vec2(atan(p.y, p.x) * 11.0 + 3.0, t)) * 0.4;
    l += heart(p, 0.125, floor(t)) * f;
    float d = abs(r - R * (0.74 + 0.50 * n)) / (0.022 + 0.045 * n + 0.006 * t), ring = (1.0 - smoothstep(0.2, 1.1, d)) * (0.45 + 0.9 * rlk_noise(p * 26.0 + vec2(t * 0.5, 3.0))) * smoothstep(0.4, 1.2, t) * (1.0 - smoothstep(3.0, 6.5, t));
    l += mix(vec3(0.86, 0.36, 0.17), vec3(0.97, 0.80, 0.62), smoothstep(0.45, 1.05, ring * (0.5 + n))) * 1.7 * ring;
    float o = 1.0 - exp(-max(0.0, t - 1.0) * 0.45);
    l += mix(mix(vec3(1.0, 0.95, 0.84), vec3(1.0, 0.62, 0.30), smoothstep(0.12, 0.42, r)), vec3(0.96, 0.36, 0.24), smoothstep(4.0, 9.0, t)) * 2.8 * (1.0 - smoothstep(5.0, 10.0, t)) * step(1.0, t)
       * (rays(p, 41.0, 1.0, 0.10 + 0.22 * o, 0.18 + 0.42 * o, 0.0040) + rays(p, 23.0, 4.0, 0.14 + 0.30 * o, 0.24 + 0.55 * o, 0.0055));
    l += band(p, 0.012, smoothstep(2.0, 5.0, t)) * (1.0 - smoothstep(3.0, 7.0, t));
    l += sparks(p, t - 1.0, 31.0, 11.0, 0.050, 0.020, 0.0021, 17.0, 0.3) + sparks(p, t - 2.0, 23.0, 17.0, 0.028, 0.013, 0.0018, 16.0, 0.5);      // (out by tick 18: the scene ends 19 ticks after the kick)
    c *= 1.0 - 0.35 * (1.0 - smoothstep(0.7, 1.6, abs(r - R * 1.45) / 0.05)) * smoothstep(1.5, 3.0, t) * (1.0 - smoothstep(4.0, 9.0, t));
#elif KIND == 4
    float a = atan(p.y, p.x), j = (line(a * 7.0 / TAU * 6.0 + 60.0, floor(t * 0.7)) - 0.5) * 0.034 + (line(a * 19.0 / TAU * 6.0 + 90.0, floor(t * 0.7) + 5.0) - 0.5) * 0.014;
    // the hat takes the fire's colour
    c = mix(c, c * vec3(1.35, 0.66, 0.36) + vec3(0.20, 0.05, 0.0), body * exp(-r * r * 38.0) * (1.0 - smoothstep(3.0, 9.0, t)));
    l += heart(p, 0.058 * (t < 1.5 ? 1.0 : exp(-(t - 1.5) * 0.4)), floor(t)) * (1.0 - smoothstep(4.0, 7.0, t));
    float puff = rlk_noise(p * 34.0 - vec2(0.0, t * 0.35)) * 0.6 + rlk_noise(p * 71.0 - vec2(0.0, t * 0.6)) * 0.4;
    l += vec3(1.0, 0.45, 0.14) * 2.0 * smoothstep(0.42, 0.75, puff) * exp(-pow(r / (0.055 + 0.012 * t), 2.0)) * (1.0 - smoothstep(4.0, 9.0, t));
    float R = 0.082 + 0.020 * t, d = abs(r - R - j);
    float gap = smoothstep(0.30, 0.52, rlk_hash(vec2(floor(a * 9.0 / TAU + 9.0), floor(t * 0.7) + 11.0)) + 0.12);
    l += (vec3(0.95, 0.97, 1.0) * 2.6 * (1.0 - smoothstep(0.5, 1.4, d / 0.0017)) + vec3(0.45, 0.62, 1.0) * 0.55 * exp(-d / 0.007)) * gap * (1.0 - smoothstep(2.5, 5.0, t));
    l += band(p, 0.011, smoothstep(2.0, 5.0, t)) * (1.0 - smoothstep(3.0, 6.0, t));
    // blue-white bars that scatter upward, then a few thin curls
    vec3 s = sparks(p, t - 1.0, 31.0, 11.0, 0.042, 0.017, 0.0023, 16.0, 0.75) + sparks(p, t - 2.0, 19.0, 17.0, 0.030, 0.013, 0.0019, 16.0, 0.75);
    l += mix(s, vec3(0.92, 0.95, 1.05) * dot(s, vec3(0.45)), 0.8);
    for (float i = 0.0; i < 4.0; i++) {
        vec2 q = p - vec2((i - 1.5) * 0.085, 0.05 + 0.03 * mod(i, 2.0)); float b = atan(q.y, q.x) + i * 1.7, k = 0.022 + 0.006 * i + 0.028 * mod(b + 3.1, TAU) / TAU;
        l += vec3(0.85, 0.91, 0.98) * 1.6 * (1.0 - smoothstep(0.5, 1.3, abs(length(q) - k) / 0.0012)) * smoothstep(0.0, 0.8, mod(b, TAU) - 1.0) * (1.0 - smoothstep(3.2, 4.2, mod(b, TAU))) * smoothstep(6.0, 8.0, t) * (1.0 - smoothstep(12.0, 18.0, t));
    }
#elif KIND == 5
    // a throw of sparks every third tick, each its own way, and the heated point where the edges grind
    for (float i = 0.0; i < 4.0; i++) {
        float n = floor(t / 3.0) - i, e = t - n * 3.0; if (n < 0.0) continue;
        float side = rlk_hash(vec2(n, 3.0)) - 0.5; vec2 q = p - vec2(side * 0.012, 0.0);
        l += sparks(q + vec2(side, -0.4) * 0.004 * e, e, 13.0 + 2.0 * mod(n, 3.0), 11.0 + n * 7.0, 0.021 + 0.013 * rlk_hash(vec2(n, 8.0)), 0.013, 0.0017, 11.0, 0.55);
    }
    float b = 0.75 + 0.25 * rlk_hash(vec2(floor(t * 2.0), 6.0));
    l += (vec3(1.0, 0.95, 0.80) * 3.0 * exp(-pow(r / 0.0065, 2.0)) + vec3(1.0, 0.66, 0.26) * 1.1 * exp(-r / 0.017)) * b * SIZE;
    l += vec3(1.0, 0.86, 0.56) * 1.6 * rays(p, 23.0, floor(t) + 1.0, 0.006, 0.045, 0.0018) * b;
    l += vec3(1.0, 0.55, 0.22) * 0.8 * b * exp(-abs(p.y) / 0.0016) * exp(-abs(p.x) * 11.0);
    c += body * vec3(0.34, 0.20, 0.06) * exp(-r * 6.5) * b;
#endif
    fragColor = vec4(add(c, l), 1.0);
}

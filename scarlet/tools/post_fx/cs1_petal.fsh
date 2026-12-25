// The phase change (cs1), 639 .. 684: a petal comes in from the upper left, tumbles past the lens, opens and grows before the picture, which goes out of
// focus behind it; a line of light grows along its fold. u = ticks before the cut (0 = tick 685, cs1_cut takes over there). p = picture heights from the
// middle of the picture, y up. The curves are piecewise tables over u. The petal's picture: phase.py (alpha = distance to the outline).
//   -46 .. -42  out of focus, close to the lens, from the upper left     -42 .. -28  tumbling, seen from its edge     -28 .. -23  it opens
//   -33 .. -26  the picture behind goes out of focus and turns a cold blue (cs1_back_a, _b; frozen from -26 on)     -9 .. 0  the line of light
const float T0 = 46.0;
float asp;
#define FIT (0.82 * min(1.0, asp / 1.72))                                       // the petal's size in the picture; smaller where the picture is narrower than 16:9

float seg(float x, float a, float b) { return clamp((x - a) / (b - a), 0.0, 1.0); }
float gauss(float x) { return exp(-x * x); }

// three points of the open petal in its picture (the end of the stem, the tip of the upper lobe, the corner of the lower lobe) and where they are on the screen (width, height, y down)
const int NK = 11;
const float KU[NK] = float[](-46.0, -45.0, -43.0, -41.6, -30.0, -27.0, -25.0, -23.0, -18.0, -7.3, 0.0);
const vec2 PT = vec2(-0.761, -0.038), AT = vec2(0.412, 0.128), BT = vec2(0.622, -0.444);
const vec2 KP[NK] = vec2[](vec2(-0.20, 0.16), vec2(-0.13, 0.14), vec2(0.105, 0.11), vec2(0.29, 0.21), vec2(0.235, 0.30), vec2(0.163, 0.34), vec2(0.140, 0.42), vec2(0.132, 0.47), vec2(0.129, 0.538), vec2(0.109, 0.645), vec2(0.088, 0.667));
const vec2 KA[NK] = vec2[](vec2(0.17, 0.04), vec2(0.19, 0.06), vec2(0.345, 0.15), vec2(0.47, 0.20), vec2(0.50, 0.485), vec2(0.512, 0.475), vec2(0.558, 0.44), vec2(0.585, 0.415), vec2(0.620, 0.372), vec2(0.677, 0.235), vec2(0.727, 0.205));
const vec2 KB[NK] = vec2[](vec2(0.18, 0.50), vec2(0.195, 0.48), vec2(0.385, 0.46), vec2(0.55, 0.28), vec2(0.62, 0.60), vec2(0.640, 0.90), vec2(0.680, 0.94), vec2(0.698, 0.955), vec2(0.707, 0.944), vec2(0.766, 0.92), vec2(0.8235, 0.917));
vec2 herm(vec2 a, vec2 b, vec2 c, vec2 d, float x) { return 0.5 * (2.0 * b + (c - a) * x + (2.0 * a - 5.0 * b + 4.0 * c - d) * x * x + (3.0 * b - a - 3.0 * c + d) * x * x * x); }
vec2 scr(vec2 w) { return vec2((w.x - 0.5) * 2.388, 0.5 - w.y); }
vec2 petal_uv(vec2 p, float u) {
    int k = 0; for (int i = 0; i < NK - 1; i++) if (u >= KU[i]) k = i;
    int a = max(k - 1, 0), c = min(k + 1, NK - 1), d = min(k + 2, NK - 1); float x = seg(u, KU[k], KU[c]);
    bool lin = k <= 3; vec2 P = scr(lin ? mix(KP[k], KP[c], x) : herm(KP[a], KP[k], KP[c], KP[d], x)), A = scr(lin ? mix(KA[k], KA[c], x) : herm(KA[a], KA[k], KA[c], KA[d], x)), B = scr(lin ? mix(KB[k], KB[c], x) : herm(KB[a], KB[k], KB[c], KB[d], x));
    vec2 w = inverse(mat2(A - P, B - P)) * (p - P); return PT + w.x * (AT - PT) + w.y * (BT - PT);
}
// the open petal: rows 0 .. 319 of the picture, from its edge: rows 320 .. 479. A = 0.5 on the outline, 0.05 of a picture height of the petal from 0 to 1 on each side
vec4 petal(vec2 q) { return abs(q.x) > 0.79 || abs(q.y) > 0.49 ? vec4(0.0) : texture(PetalSampler, vec2(q.x / 1.6 + 0.5, 0.3125 - q.y * 0.625)); }
vec4 petal_fine(vec2 q) {                                                      // the same, sharper than bilinear (Catmull-Rom, 9 reads)
    if (abs(q.x) > 0.79 || abs(q.y) > 0.49) return vec4(0.0);
    vec2 sz = PetalSize, s = vec2(q.x / 1.6 + 0.5, 0.3125 - q.y * 0.625) * sz, b = floor(s - 0.5) + 0.5, f = s - b;
    vec2 w0 = f * (-0.5 + f * (1.0 - 0.5 * f)), w1 = 1.0 + f * f * (-2.5 + 1.5 * f), w2 = f * (0.5 + f * (2.0 - 1.5 * f)), w3 = f * f * (-0.5 + 0.5 * f), w12 = w1 + w2, o = w2 / w12;
    vec2 t0 = (b - 1.0) / sz, t3 = (b + 2.0) / sz, t12 = (b + o) / sz;
    vec4 c = texture(PetalSampler, t0) * w0.x * w0.y + texture(PetalSampler, vec2(t12.x, t0.y)) * w12.x * w0.y + texture(PetalSampler, vec2(t3.x, t0.y)) * w3.x * w0.y
        + texture(PetalSampler, vec2(t0.x, t12.y)) * w0.x * w12.y + texture(PetalSampler, t12) * w12.x * w12.y + texture(PetalSampler, vec2(t3.x, t12.y)) * w3.x * w12.y
        + texture(PetalSampler, vec2(t0.x, t3.y)) * w0.x * w3.y + texture(PetalSampler, vec2(t12.x, t3.y)) * w12.x * w3.y + texture(PetalSampler, t3) * w3.x * w3.y;
    return clamp(c, 0.0, 1.0);
}
float cover(float a, float soft) { return smoothstep(0.5 - soft, 0.5 + soft, a); }
const float EU[8] = float[](-42.5, -41.0, -39.0, -37.0, -35.0, -33.0, -31.0, -28.0);              // from its edge: the left and the right end on the screen
const vec2 EL[8] = vec2[](vec2(0.23, 0.14), vec2(0.30, 0.20), vec2(0.39, 0.41), vec2(0.44, 0.54), vec2(0.42, 0.56), vec2(0.355, 0.51), vec2(0.275, 0.34), vec2(0.19, 0.16));
const vec2 ER[8] = vec2[](vec2(0.48, 0.30), vec2(0.56, 0.27), vec2(0.62, 0.15), vec2(0.64, 0.16), vec2(0.645, 0.20), vec2(0.65, 0.28), vec2(0.655, 0.49), vec2(0.64, 0.80));
vec4 edge(vec2 p, float u) {
    int k = 0; for (int i = 0; i < 7; i++) if (u >= EU[i]) k = i;
    int a = max(k - 1, 0), c = min(k + 1, 7), d = min(k + 2, 7); float x = seg(u, EU[k], EU[c]);
    vec2 L = scr(herm(EL[a], EL[k], EL[c], EL[d], x)), R = scr(herm(ER[a], ER[k], ER[c], ER[d], x)), e = R - L; float n = length(e); vec2 q = p - L; q = vec2(dot(q, e), dot(q, vec2(-e.y, e.x))) / (n * n) * 1.52 - vec2(0.76, 0.02);
    q.y *= 0.70 + 0.12 * smoothstep(-32.0, -35.0, u);
    return abs(q.x) > 0.79 || abs(q.y) > 0.24 ? vec4(0.0) : texture(PetalSampler, vec2(q.x / 1.6 + 0.5, 0.78125 - q.y * 0.625));
}
// the line of the cut along the fold, in the petal's frame
float fold(float x) {
    float X[9] = float[](-0.80, -0.62, -0.42, -0.22, -0.02, 0.16, 0.34, 0.52, 0.78), Y[9] = float[](-0.050, -0.040, -0.075, -0.115, -0.110, -0.060, -0.020, -0.010, 0.010);
    for (int i = 0; i < 8; i++) if (x < X[i + 1]) { float f = seg(x, X[i], X[i + 1]); f = f * f * (3.0 - 2.0 * f); return mix(Y[i], Y[i + 1], f); }
    return Y[8];
}

void main() {
    asp = OutSize.x / OutSize.y; vec2 p = vec2((texCoord.x - 0.5) * asp, texCoord.y - 0.5) / FIT; float u = min(rlk_t(), T0) - T0;
    // the picture behind it
    float bl = smoothstep(-33.5, -26.5, u); vec3 bg = mix(texture(InSampler, texCoord).rgb, texture(BackSampler, texCoord).rgb, u > -26.5 ? 1.0 : smoothstep(0.02, 0.25, bl));
    float cool = smoothstep(-31.0, -24.0, u), dim = smoothstep(-17.0, -9.0, u);
    bg = mix(bg, (0.030 + rlk_luma(bg)) * vec3(0.44, 0.74, 1.0), cool); bg = mix(bg, bg * vec3(0.42, 0.42, 0.55), dim);
    float open = smoothstep(-29.6, -28.4, u), shut = smoothstep(-42.6, -41.8, u) * (1.0 - open), soft = 0.055 + 0.445 * smoothstep(-42.0, -46.0, u);
    float g = smoothstep(-9.0, 0.0, u), ab = 0.011 * g * (0.4 + length(p)), cut = 0.0, near = 0.0; vec4 f, r, b;
    if (shut > 0.5) { f = edge(p, u); f.a = cover(f.a, soft); r = f; b = f; f.rgb *= 0.86; }
    else {
        vec2 s = petal_uv(p, u), dx = normalize(p + 1e-4) * ab; f = petal_fine(s); f.a = cover(f.a, soft);
        if (u < -42.0) { vec4 m = vec4(0.0); for (int i = 0; i < 8; i++) { vec4 q = petal(petal_uv(p, u + (float(i) / 8.0 - 0.45) * 0.9)); q.a = cover(q.a, 0.5); m += vec4(q.rgb * q.a, q.a); } f = vec4(m.rgb / max(m.a, 1e-3), m.a / 8.0); }
        r = petal(petal_uv(p - dx, u)); b = petal(petal_uv(p + dx, u)); r.a = cover(r.a, soft + 0.3 * g); b.a = cover(b.a, soft + 0.3 * g); if (u < -42.0) { r = f; b = f; }
        float d = abs(s.y - fold(s.x) + 0.004 * (rlk_noise(vec2(s.x * 26.0, 3.0)) - 0.5)), br = 0.45 + 0.55 * rlk_noise(vec2(s.x * 7.0, 7.0));
        float where_ = max(max(gauss((s.x + 0.50) / 0.16), gauss((s.x - 0.05) / 0.16)) * smoothstep(-9.0, -6.5, u), smoothstep(0.0, 0.5, g - abs(s.x) * 0.55)) * smoothstep(-0.79, -0.72, s.x);
        cut = where_ * br * f.a * (0.35 + 0.65 * g); f.rgb = mix(f.rgb, vec3(1.0, 0.24, 0.72), gauss(d / 0.0052) * cut); f.rgb += vec3(0.85, 0.10, 0.55) * exp(-d / 0.018) * 0.26 * cut; near = clamp(gauss(d / 0.016) * cut * 1.5, 0.0, 1.0);
    }
    // it sinks into violet before the flash
    float v = seg(u, -18.0, 0.0); vec3 k = mix(vec3(1.0), vec3(0.70, 0.73, 0.82), v) * mix(0.80, 1.0, smoothstep(-28.0, -24.0, u)) * mix(0.62, 1.0, smoothstep(-44.5, -42.0, u));
    f.rgb = mix(f.rgb * k, f.rgb, near); r.rgb *= k; b.rgb *= k;
    vec3 a3 = mix(vec3(f.a), vec3(mix(f.a, r.a, 0.75), f.a, mix(f.a, b.a, 0.75)), step(0.0005, ab));
    vec3 col = vec3(mix(bg.r, mix(r.r, f.r, f.a), a3.r), mix(bg.g, f.g, a3.g), mix(bg.b, mix(b.b, f.b, f.a), a3.b));
    fragColor = vec4(clamp(col, 0.0, 1.0), 1.0);
}

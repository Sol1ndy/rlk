// The phase change (cs1), 650 .. 702: the cut through the picture and the red wave over the field. u = ticks since the cut. p = picture heights from the middle
// of the picture, y up; d = the distance from the cut's line, along = the place on it. The curves are piecewise tables over u.
//    0 ..  6   the petal inside out; a black bar tears through it, turns red and burns out into two thin lines on a pink glow
//    6 .. 24   the field, one tick inside out, then over-exposed; its two halves hang apart along the cut and slide home; the glow thins to a red line
//   19 .. 46   the red runs over the silver field from her row to the lens and back to the wood, petals storm over it, the whole field burns up, the light goes out
//   46 ..      the picture as it is (the effect can be taken off at any time from here on)
// The field is red already when this effect starts; what the wave has not reached is drawn in silver.
const float ANGLE = 0.2020;
float asp;
#define FIT (0.82 * min(1.0, asp / 1.72))                                       // as in cs1_petal.fsh

float seg(float x, float a, float b) { return clamp((x - a) / (b - a), 0.0, 1.0); }
mat2 rot(float a) { float c = cos(a), s = sin(a); return mat2(c, s, -s, c); }
float gauss(float x) { return exp(-x * x); }

// ==== the petal inside out (its picture and its place: cs1_petal.fsh at u = 0) =====================================================================
const vec2 PT = vec2(-0.761, -0.038), AT = vec2(0.412, 0.128), BT = vec2(0.622, -0.444), P0 = vec2(0.088, 0.667), A0 = vec2(0.727, 0.205), B0 = vec2(0.8235, 0.917);
vec2 scr(vec2 w) { return vec2((w.x - 0.5) * 2.388, 0.5 - w.y); }
vec2 petal_uv(vec2 p) { vec2 P = scr(P0), w = inverse(mat2(scr(A0) - P, scr(B0) - P)) * (p - P); return PT + w.x * (AT - PT) + w.y * (BT - PT); }
vec4 petal(vec2 q, float soft) { if (abs(q.x) > 0.79 || abs(q.y) > 0.49) return vec4(0.0); vec4 c = texture(PetalSampler, vec2(q.x / 1.6 + 0.5, 0.3125 - q.y * 0.625)); return vec4(c.rgb, smoothstep(0.5 - soft, 0.5 + soft, c.a)); }
float fold(float x) {
    float X[9] = float[](-0.80, -0.62, -0.42, -0.22, -0.02, 0.16, 0.34, 0.52, 0.78), Y[9] = float[](-0.050, -0.040, -0.075, -0.115, -0.110, -0.060, -0.020, -0.010, 0.010);
    for (int i = 0; i < 8; i++) if (x < X[i + 1]) { float f = seg(x, X[i], X[i + 1]); f = f * f * (3.0 - 2.0 * f); return mix(Y[i], Y[i + 1], f); }
    return Y[8];
}
vec3 petal_neg(vec2 p, float u, float d) {                                   // the upper half is flung away to the upper right, the lower half sinks
    vec3 bg = vec3(0.768, 0.764, 0.788) + 0.05 * (rlk_noise(p * 3.0) - 0.5); bg = mix(bg, vec3(0.69, 0.72, 0.74), seg(u, 3.3, 6.0)); bg = mix(bg, bg * vec3(0.45, 0.47, 0.47), smoothstep(-0.36, -0.5, p.y * FIT));
    if (u > 4.0) return bg;
    float fly = max(0.0, u - 0.6), a = 0.0; bool up = d > 0.0; vec3 c = vec3(0.0); int n = u < 0.6 ? 1 : 9;
    for (int i = 0; i < n; i++) {                                           // drawn along its way of one tick
        float w = fly + (float(i) / 9.0 - 0.5) * 0.9 * step(0.6, u); vec4 f = petal(petal_uv(rot((up ? -0.10 : 0.03) * w) * (p - (up ? vec2(0.24, 0.13) : vec2(0.05, -0.035)) * w)), u < 0.6 ? 0.05 : up ? 0.32 : 0.12); c += f.rgb * f.a; a += f.a;
    }
    c /= max(a, 1e-3); a /= float(n);
    float v = rlk_luma(c); vec3 inv = mix(vec3(0.745, 0.800, 0.800), vec3(0.600, 0.790, 0.755), smoothstep(0.62, 0.38, v)); inv = mix(inv, vec3(0.10, 0.76, 0.62), smoothstep(0.34, 0.18, v) * 0.9);
    vec2 s = petal_uv(p);
    if (u < 0.6) {
        float e = s.y - fold(s.x), ry = (s.y + 0.06) / (0.30 + s.x + 0.62), n0 = rlk_noise(vec2(s.x * 4.0 - s.y * 7.0, ry * 58.0 + 2.0 * rlk_noise(s * 9.0))), n1 = rlk_noise(vec2(s.x * 7.0, ry * 120.0));
        inv = mix(inv, inv * vec3(0.78, 0.99, 0.95), 0.62 * smoothstep(0.30, 0.90, n0 * 0.45 + n1 * 0.55) * smoothstep(0.25, 0.75, rlk_noise(s * vec2(5.0, 9.0) + 7.0)));
        float g0 = rlk_noise(vec2(s.x * 5.0, (e + 0.10 * s.x) * 46.0)) * 0.55 + rlk_noise(vec2(s.x * 11.0 + 3.0, (e + 0.10 * s.x) * 120.0)) * 0.45;
        inv = mix(inv, vec3(0.05, 0.74, 0.42), 0.95 * smoothstep(0.30, 0.60, g0) * smoothstep(0.02, 0.24, s.x) * smoothstep(0.62, 0.42, s.x) * gauss((e + 0.075) / 0.070));
        inv = mix(inv, vec3(0.60, 0.74, 0.40), 0.55 * smoothstep(0.30, 0.75, g0) * smoothstep(0.40, 0.62, s.x) * smoothstep(0.05, -0.05, e));
        inv = mix(inv, vec3(0.06, 0.80, 0.77), gauss(e / (0.005 + 0.006 * rlk_noise(vec2(s.x * 11.0, 2.0)))) * smoothstep(-0.79, -0.72, s.x) * smoothstep(0.62, 0.45, s.x) * (0.45 + 0.55 * smoothstep(0.24, 0.36, rlk_noise(vec2(s.x * 7.0 + 4.0, 8.0)))));
    } else if (up) {
        vec2 m = petal_uv(rot(-0.10 * fly) * (p - vec2(0.24, 0.13) * fly)); float cy = rlk_noise(vec2(m.x * 3.2 + m.y * 2.0, m.y * 7.0 - m.x * 2.5)) * 0.62 + rlk_noise(vec2(m.x * 7.0, m.y * 34.0 - m.x * 9.0)) * 0.38;
        cy = smoothstep(0.44, 0.60, cy + 0.10 * (rlk_noise(vec2(m.x * 9.0, m.y * 90.0 - m.x * 22.0)) - 0.5)) * (0.72 + 0.28 * rlk_noise(vec2(m.x * 5.0, m.y * 60.0 - m.x * 15.0)));
        inv = mix(inv, vec3(0.0, 0.83, 0.82), cy * smoothstep(3.0, 1.4, u)); a = min(1.0, a * (1.0 + 0.5 * cy));
    }
    return mix(bg, inv, a * (up ? smoothstep(3.6, 1.8, u) : smoothstep(4.0, 2.0, u)));
}

// ==== the cut =======================================================================================================================================
const int NS = 11;                                                           // how far the halves hang apart
const float SU[NS] = float[](6.0, 14.0, 15.33, 16.67, 18.0, 19.33, 20.67, 22.0, 23.33, 24.67, 99.0), SV[NS] = float[](0.605, 0.594, 0.548, 0.466, 0.348, 0.238, 0.152, 0.089, 0.023, 0.0, 0.0);
const int NB = 9;                                                            // the bar's thickness
const float BU[NB] = float[](0.67, 1.0, 1.67, 2.67, 3.0, 3.33, 3.67, 4.33, 4.9), BV[NB] = float[](0.198, 0.190, 0.160, 0.133, 0.111, 0.085, 0.059, 0.055, 0.040);
const int NW = 14;                                                           // the band: its width at half height, how square it is, its colours in the middle and at the rim
const float WU[NW] = float[](3.2, 3.67, 4.33, 5.0, 6.0, 7.0, 8.0, 9.0, 10.0, 11.0, 12.0, 14.0, 18.0, 22.0), WV[NW] = float[](0.40, 0.53, 0.61, 0.614, 0.575, 0.44, 0.355, 0.225, 0.155, 0.098, 0.074, 0.045, 0.020, 0.013),
    WN[NW] = float[](5.0, 5.0, 5.0, 5.0, 5.0, 4.5, 3.5, 2.6, 2.1, 1.8, 1.7, 1.7, 1.6, 1.6);
const vec3 CORE[NW] = vec3[](vec3(1.0, 0.85, 0.87), vec3(0.995, 0.88, 0.90), vec3(0.996, 0.905, 0.925), vec3(0.996, 0.92, 0.935), vec3(0.996, 0.93, 0.95), vec3(0.996, 0.92, 0.94), vec3(0.996, 0.90, 0.925), vec3(0.996, 0.82, 0.87), vec3(0.996, 0.745, 0.81), vec3(1.0, 0.69, 0.757), vec3(1.0, 0.66, 0.733), vec3(0.996, 0.608, 0.686), vec3(0.957, 0.522, 0.596), vec3(0.753, 0.404, 0.47));
const vec3 RIM[NW] = vec3[](vec3(0.99, 0.80, 0.83), vec3(0.99, 0.79, 0.82), vec3(0.99, 0.77, 0.81), vec3(0.99, 0.76, 0.80), vec3(0.99, 0.70, 0.735), vec3(0.996, 0.685, 0.745), vec3(0.996, 0.69, 0.775), vec3(0.985, 0.65, 0.75), vec3(0.97, 0.585, 0.68), vec3(0.94, 0.47, 0.555), vec3(0.88, 0.41, 0.485), vec3(0.83, 0.35, 0.42), vec3(0.78, 0.33, 0.40), vec3(0.62, 0.30, 0.37));

// thin lines torn out along the bar: place from its edge (> 0 above, < 0 below), half thickness, how much of the length they cover, colour
const int NL = 9;
const vec4 LN[NL] = vec4[](vec4(0.004, 0.0024, 0.9, 0.0), vec4(0.028, 0.0013, 0.8, 1.0), vec4(0.041, 0.0050, 0.45, 2.0), vec4(0.060, 0.0012, 0.5, 1.0), vec4(-0.006, 0.0040, 0.8, 3.0), vec4(-0.017, 0.0085, 0.65, 2.0), vec4(-0.034, 0.0060, 0.95, 4.0), vec4(-0.050, 0.0090, 0.5, 2.0), vec4(-0.070, 0.0015, 0.6, 5.0));
const vec3 LC[6] = vec3[](vec3(0.05, 0.38, 0.78), vec3(0.02, 0.10, 0.13), vec3(0.03, 0.74, 0.66), vec3(0.02, 0.52, 0.86), vec3(0.03, 0.33, 0.17), vec3(0.50, 0.55, 0.10));

// a half pushed away from the picture's edge leaves a strip without a picture: the outer part of that half is drawn out to the edge, more and more towards it, so that there is no
// seam and nothing shows twice (w: how wide that part is; the two figures stand inside of it)
vec2 beyond(vec2 uv, float s, bool up) {
    vec2 g = s * vec2(cos(ANGLE) / asp, sin(ANGLE)), w = (up ? vec2(0.43, 0.30) : vec2(0.37, 0.30)), t = max(up ? uv - 1.0 + w : w - uv, 0.0) / (w + g);
    return uv + (up ? -g : g) * t * t;
}
// how much a colour is of the red field (its reeds, its ground): red far over green and blue; pink and magenta (petals), skin and straw are not
float redness(vec3 c) { float o = c.r - max(c.g, c.b); return smoothstep(0.02, 0.09, o) * smoothstep(0.32, 0.50, o / (c.r + 0.02)) * smoothstep(0.42, 0.24, (c.b - c.g) / (c.r + 0.02)); }
vec3 silver(vec3 c, float red) {
    vec3 s = mix(vec3(0.70, 0.74, 0.86), vec3(0.95, 0.95, 1.0), smoothstep(0.25, 0.85, c.r)) * (0.07 + 0.84 * c.r * c.r + 0.11 * c.r); s = mix(s, vec3(0.46, 0.42, 0.28) * (0.13 + 0.72 * c.r), 0.75 * smoothstep(0.48, 0.24, c.r));   // dry stems between them
    float l = rlk_luma(c), pk = smoothstep(0.05, 0.25, c.b - c.g) * smoothstep(0.05, 0.20, c.r - c.g); return mix(mix(l * vec3(0.70, 0.78, 1.0), c, pk), s, red);
}

// petals carried over the field by the wind, down to the right; three depths and a few big blurred ones before the lens. k = the place in the petal: x along it
float leaf(vec2 k, float soft) { float x = k.x, w = sqrt(max(0.0, 1.0 - x * x)) * (0.62 + 0.22 * x) - max(0.0, 0.20 - abs(k.y)) * smoothstep(0.55, 1.0, x) * 1.6; return smoothstep(0.0, soft, w - abs(k.y)); }
vec4 storm(vec2 p, float u, float z) {
    vec4 o = vec4(0.0); float amount = smoothstep(20.5, 27.0, u) * smoothstep(46.0, 39.0, u); if (amount <= 0.0) return o;
    for (int l = 0; l < 5; l++) {
        float cell = l == 0 ? 0.042 : l == 1 ? 0.060 : l == 2 ? 0.095 : l == 3 ? 0.17 : 0.46, zz = l == 0 ? 11.0 : l == 1 ? 7.5 : l == 2 ? 4.5 : l == 3 ? 2.0 : 0.8, f = float(l); if (z < zz) continue;
        vec2 v = vec2(0.023, -0.017) * mix(0.75, 1.7, f / 4.0), w = p - v * u + 0.020 * vec2(sin(p.y * 9.0 + u * 0.23 + f), sin(p.x * 7.0 + u * 0.19 + f * 2.0)), g = floor(w / cell), e = w / cell - g;
        vec2 h = vec2(rlk_hash(g + f * 17.0), rlk_hash(g * 1.7 + 5.0 + f * 31.0)); if (h.x > (l == 4 ? 0.20 : l == 3 ? 0.20 : l == 2 ? 0.40 : 0.62) * amount) continue;
        float hh = fract(h.x * 91.7), sz = mix(0.13, 0.27, hh * hh), an = u * (0.15 + 0.25 * h.y) + h.y * 20.0, sq = 0.28 + 0.72 * abs(sin(u * 0.21 + h.y * 12.0));
        vec2 c = 0.29 + 0.42 * vec2(h.y, fract(h.y * 9.7)), k = rot(an) * (e - c) / sz; k.y /= sq; float m = leaf(k, l == 4 ? 0.9 : l == 0 ? 0.40 : 0.20);
        vec3 a = mix(vec3(0.72, 0.42, 0.58), vec3(0.86, 0.32, 0.46), smoothstep(22.0, 29.0, u)); a = mix(a, vec3(0.92, 0.17, 0.24), smoothstep(29.0, 34.0, u)); a = mix(a, vec3(0.93, 0.16, 0.10), smoothstep(34.0, 38.0, u)); a = mix(a, vec3(0.54, 0.06, 0.12), smoothstep(39.0, 44.0, u));
        a *= (l == 4 ? 0.55 : 0.50 + 0.75 * hh) * (0.92 + 0.20 * k.x + 0.22 * k.y * sign(h.y - 0.5)); a = mix(a, a * 0.35, step(0.88, hh) * float(l > 1)); o = mix(o, vec4(a, 1.0), m * (l == 4 ? 0.72 : 0.96));
    }
    return o;
}

// scraps of petals flung out from her along the ground right after the cut: white and pink, drawn out along their way, gone by u 15
vec4 scraps(vec2 q, float u) {
    vec4 o = vec4(0.0); if (u < 6.9 || u > 15.5) return o; vec2 r = (q - vec2(-0.22, 0.02)) * vec2(1.0, 1.9); float ra = length(r), an = atan(r.y, r.x), out_ = 0.55 * (1.0 - exp(-(u - 6.0) * 0.28));
    for (int l = 0; l < 3; l++) {
        float f = float(l), na = l == 0 ? 46.0 : l == 1 ? 70.0 : 34.0, lr = log(max(ra, 0.03) / (0.35 + out_)) * (l == 2 ? 3.0 : 5.0); vec2 w = vec2(an * na / 6.2832, lr), g = floor(w), e = w - g; g.x = mod(g.x, na);
        vec2 h = vec2(rlk_hash(g + f * 13.0 + 2.0), rlk_hash(g * 1.9 + 7.0 + f * 23.0)); if (h.x > (l == 2 ? 0.16 : 0.34) * smoothstep(1.9, 0.5, ra)) continue;
        float sz = (0.30 + 0.45 * fract(h.y * 57.0)) * smoothstep(15.5, 10.0, u), m = leaf((e - 0.3 - 0.4 * vec2(h.y, fract(h.y * 9.1))).yx / vec2(0.27, 0.27) / max(sz, 0.02), 0.45);
        vec3 a = mix(vec3(0.99, 0.96, 1.0), mix(vec3(0.98, 0.62, 0.80), vec3(0.86, 0.22, 0.56), h.y), smoothstep(7.5, 11.0, u + 2.0 * h.y)); o = mix(o, vec4(a, 1.0), m * smoothstep(0.10, 0.20, ra) * 0.95);
    }
    return o;
}

void main() {
    asp = OutSize.x / OutSize.y; float u = rlk_t();
    vec2 p = vec2((texCoord.x - 0.5) * asp, texCoord.y - 0.5), dir = vec2(cos(ANGLE), sin(ANGLE)), nor = vec2(-dir.y, dir.x);
    float d = dot(p, nor), ad = abs(d), along = dot(p, dir);
    // the band of this moment
    float w = 0.0, n = 2.0; vec3 core = vec3(1.0), rim = vec3(1.0);
    for (int i = 0; i < NW - 1; i++) if (u >= WU[i]) { float x = seg(u, WU[i], WU[i + 1]); w = mix(WV[i], WV[i + 1], x) * 0.5; n = mix(WN[i], WN[i + 1], x); core = mix(CORE[i], CORE[i + 1], x); rim = mix(RIM[i], RIM[i + 1], x); }
    float band = w > 0.0 ? exp(-0.693 * pow(ad / w, n)) * smoothstep(3.2, 3.7, u) * smoothstep(24.0, 21.5, u) : 0.0; vec3 bcol = mix(core, rim, smoothstep(0.0, u < 9.0 ? 0.80 : 1.25, ad / max(w, 1e-4)));
    vec3 col;
    if (u < 6.0) {
        col = petal_neg(p / FIT, u, d);
        if (u > 0.6) {
            float th = 0.0; for (int i = 0; i < NB - 1; i++) if (u >= BU[i]) th = mix(BV[i], BV[i + 1], seg(u, BU[i], BU[i + 1])); th = (u < 0.67 ? 0.198 : th) * 0.5;
            float neg = smoothstep(3.0, 2.5, u), warm = smoothstep(2.5, 3.0, u) * smoothstep(4.0, 3.5, u), far = u - 0.6, st = rlk_noise(vec2(along * 1.4, d * 130.0)) * 0.6 + rlk_noise(vec2(along * 3.0 + 9.0, d * 420.0)) * 0.4, dd = d + 0.003 * (st - 0.5);
            // the petal's colour smeared along the cut below the bar, then the torn lines on both sides
            col = mix(col, vec3(0.0, 0.70, 0.62), smoothstep(0.38, 0.74, st) * exp(-pow((d + th + 0.034) / 0.042, 2.0)) * neg * 0.8);
            col = mix(col, vec3(0.97, 0.82, 0.825), 0.80 * gauss(ad / 0.17) * smoothstep(2.3, 3.1, u));
            for (int i = 0; i < NL; i++) {
                vec4 q = LN[i]; float e = d - sign(q.x) * th - q.x * (1.0 + 0.25 * far), r = rlk_noise(vec2(along * 1.3 + far * 0.8 + float(i) * 7.3, float(i) * 3.1 + floor(u) * 1.7));
                float th1 = q.y * (0.35 + 1.5 * rlk_noise(vec2(along * 2.3 + float(i) * 5.1, floor(u) * 2.3 + float(i)))); if (i == 0) th1 *= 1.0 + 3.0 * warm * smoothstep(-0.5, 0.5, along); vec3 lc = mix(LC[int(q.w)], i == 0 || i == 2 ? vec3(0.80, 0.45, 0.27) : i == 4 ? vec3(0.95, 0.50, 0.28) : vec3(0.74, 0.68, 0.66), warm);
                col = mix(col, lc, smoothstep(th1 * 1.4, th1 * 0.4, abs(e + 0.0015 * (st - 0.5))) * smoothstep(1.0 - q.z, 1.30 - q.z, r) * max(neg * 0.92, warm * 0.70));
            }
            col = mix(col, bcol, band);
            float lines = u < 4.9 ? smoothstep(th + 0.002, th - 0.002, abs(dd)) : max(smoothstep(0.0072, 0.0044, abs(ad - 0.0122 + 0.002 * (st - 0.5))) * smoothstep(0.10, 0.15, rlk_noise(vec2((along + d * 1.8) * 16.0, 11.0 + sign(d)))), 0.14 * smoothstep(0.014, 0.010, ad)) * smoothstep(6.1, 5.6, u);
            vec3 c0 = vec3(0.004, 0.016, 0.024), c1 = vec3(0.12, 0.06, 0.07), c2 = vec3(0.365, 0.13, 0.12), c3 = vec3(0.72, 0.225, 0.225), c4 = vec3(0.86, 0.36, 0.29), c5 = vec3(0.99, 0.74, 0.28);
            vec3 ck = u < 3.0 ? c0 : u < 3.33 ? mix(c0, c1, seg(u, 3.0, 3.33)) : u < 3.67 ? mix(c1, c2, seg(u, 3.33, 3.67)) : u < 4.0 ? mix(c2, c3, seg(u, 3.67, 4.0)) : u < 4.33 ? mix(c3, c4, seg(u, 4.0, 4.33)) : mix(c4, c5, seg(u, 4.33, 4.67));
            ck = mix(ck, vec3(0.95, 0.52, 0.42), smoothstep(th * 0.55, th, abs(dd)) * smoothstep(3.5, 4.0, u)); if (u >= 4.9) ck = vec3(0.985, 0.78, 0.40);
            // pieces of the red bar already burn yellow
            ck = mix(ck, vec3(0.99, 0.70, 0.20), smoothstep(0.71, 0.73, rlk_noise(vec2((along + d * 1.8) * 4.0 + 2.0, floor(d / th * 1.5) * 3.7))) * smoothstep(3.5, 3.9, u) * smoothstep(th, th * 0.7, abs(dd)) * step(u, 4.9));
            col = mix(col, ck, lines);
        }
        fragColor = vec4(clamp(col, 0.0, 1.0), 1.0); return;
    }
    // the field, cut along the line: the upper half hangs to the lower left, the lower half to the upper right
    float s = 0.0; for (int i = 0; i < NS - 1; i++) if (u >= SU[i]) s = mix(SV[i], SV[i + 1], seg(u, SU[i], SU[i + 1])); s *= 0.5;
    vec2 q = p + dir * (d > 0.0 ? s : -s), uv = s > 0.0 ? beyond(vec2(q.x / asp + 0.5, q.y + 0.5), s, d > 0.0) : texCoord;
    vec3 src = texture(InSampler, uv).rgb; float z = 0.05 / max(texture(DepthSampler, uv).r, 1e-5);
    // the red leaves of the arena that drift by right before the lens would be big blocks: the picture beside them is shown in their place
    if (z < 2.4 && uv.y > 0.36 && u < 44.0 && redness(src) > 0.3) for (int i = 0; i < 6; i++) {
        vec2 o = uv + vec2((i % 2 == 0 ? -0.07 : 0.07) * float(i / 2 + 1), 0.0); float zo = 0.05 / max(texture(DepthSampler, o).r, 1e-5); if (zo > 3.0) { src = texture(InSampler, o).rgb; z = zo; break; }
    }
    float back = smoothstep(26.0, 36.0, z), L = rlk_luma(src);
    // the front of the wave: from her row (10.8 blocks before the lens at u 19.5) to the lens (u 30) and back to the wood (28 blocks at u 29); later toward the sides
    float lz = log(clamp(z, 2.6, 40.0) / 10.8), tf = 19.5 + (lz < 0.0 ? -lz / 0.135 : lz / 0.100) + 13.0 * max(0.0, abs(q.x / asp + 0.5 - 0.55) - 0.24) * smoothstep(3.0, 7.0, z);
    tf += 2.2 * (rlk_noise(q * vec2(5.0, 8.0) + 3.0) - 0.5) + 1.6 * (rlk_noise(q * vec2(24.0, 34.0)) - 0.5);
    float is = smoothstep(-0.2, 1.3, u - tf), red = redness(src), deep = smoothstep(30.0, 37.0, u), settle = smoothstep(41.0, 46.0, u);
    // the dark ground between the reeds belongs to the field: as red as what is round it
    if (L < 0.22) { float n8 = 0.0; for (int i = 0; i < 8; i++) { float t8 = float(i) * 0.7854; n8 += redness(texture(InSampler, uv + vec2(cos(t8) / asp, sin(t8)) * (i % 2 == 0 ? 0.012 : 0.026)).rgb); } red = max(red, smoothstep(1.5, 4.5, n8) * smoothstep(0.22, 0.13, L)); }
    red = max(red, step(21.0, u) * step(uv.y, 0.4) * smoothstep(0.12, 0.17, abs(uv.x - 0.45)));                                                 // (beside the player there is nothing else)
    back = max(back, (1.0 - red) * smoothstep(6.5, 8.0, z) * smoothstep(0.52, 0.24, L) * smoothstep(17.0, 13.0, u));                         // what shines through the light round the petals is the wood
    back = max(back, (1.0 - red) * smoothstep(12.5, 15.0, z));                // the trees and stones round the field, all behind her
    vec3 sil = silver(src, red); float own = (1.0 - red) * (1.0 - back) * smoothstep(6.5, 8.0, z); sil = mix(sil, src * vec3(0.94, 0.95, 1.03), own); sil = mix(sil, sil * vec3(1.45, 0.96, 1.14), smoothstep(21.5, 28.0, u) * red);                                     // not reached yet: lavender pink
    vec3 coral = mix(sil, mix(vec3(0.86, 0.38, 0.45), vec3(0.96, 0.31, 0.38), smoothstep(25.0, 31.0, u)) * (0.24 + 0.92 * src.r), red), burn = mix(src, clamp(vec3(src.r * 1.16 + 0.14, src.g * 0.55 + 0.02 + 0.15 * smoothstep(0.55, 0.95, src.r), src.b * 0.80 + 0.04 + 0.16 * smoothstep(0.55, 0.95, src.r)), 0.0, 1.0), red);
    col = mix(sil, mix(coral, mix(burn, src, settle), deep), max(is, 0.62 * gauss(lz / 0.40) * gauss((q.x + 0.05) / 0.70) * smoothstep(10.5, 14.0, u)));                 // her row glows faintly from u 13
    // the wood and the sky: near black, then a violet and a dark crimson glow behind the trunks
    float lum = smoothstep(0.03, 0.36, L);
    vec3 night = mix(vec3(0.024, 0.032, 0.062), vec3(0.15, 0.18, 0.26), lum), vio = mix(vec3(0.050, 0.022, 0.100), vec3(0.42, 0.26, 0.42), lum), mag = mix(mix(vec3(0.150, 0.008, 0.095), vec3(0.085, 0.016, 0.125), smoothstep(0.24, 0.46, q.y)), vec3(0.60, 0.12, 0.32), lum);
    vec3 bk = mix(mix(night, vio, smoothstep(19.0, 25.0, u)), mag, smoothstep(25.0, 34.0, u));
    bk = mix(bk, src * vec3(0.95, 0.88, 0.75), smoothstep(0.52, 0.66, L) * smoothstep(0.03, 0.08, src.r - src.b) * smoothstep(0.72, 0.82, src.g / (src.r + 0.01)) * smoothstep(34.0, 29.0, z));   // the lanterns stay lit
    bk = mix(bk, src, settle); col = mix(col, bk, back);
    // the glow on the reeds round her (her row by its depth)
    float hx = q.x + 0.05; col = rlk_screen(col, vec3(1.0, 0.40, 0.17) * exp(-hx * hx / 0.045 - lz * lz / 0.06) * smoothstep(7.0, 9.0, u) * smoothstep(17.0, 12.0, u) * (0.10 + 0.9 * L) * red);
    vec4 so = storm(p, u, z); col = col * (1.0 - so.a) + so.rgb;
    // too much light on the reeds, then the haze of the flash goes
    float over = smoothstep(11.0, 7.5, u), pk = smoothstep(0.05, 0.22, src.b - src.g) * smoothstep(0.04, 0.16, src.r - src.g) * (1.0 - red) * (1.0 - back); pk = max(pk, 0.55 * own); vec3 hz = u < 8.0 ? mix(vec3(0.60, 0.565, 0.60), vec3(0.62, 0.61, 0.67), u - 7.0) : mix(vec3(0.62, 0.61, 0.67), vec3(0.36, 0.38, 0.43), seg(u, 8.0, 10.5));
    vec3 lit = vec3(0.98, 0.95, 1.03) * (0.10 + 1.75 * pow(rlk_luma(col), 0.80)); col = mix(col, lit, over * 0.85 * (1.0 - pk) * (1.0 - back)); col = mix(col, mix(hz, vec3(0.86, 0.82, 0.93), 0.75 * (1.0 - back)), smoothstep(13.0, 7.0, u) * mix(0.30 + 0.24 * smoothstep(9.0, 7.4, u), 0.88, back) * (1.0 - 0.75 * pk));
    col = mix(col, vec3(0.50, 0.38, 0.66), 0.42 * smoothstep(0.20, 0.42, abs(q.x / asp - 0.03)) * mix(0.35, 1.0, back) * smoothstep(6.9, 7.3, u) * smoothstep(10.5, 8.0, u));
    col = mix(col, vec3(1.0, 0.52, 0.28) * (0.40 + 1.05 * L), 0.62 * red * smoothstep(0.50, 0.70, rlk_noise(q * vec2(9.0, 15.0) + 4.0) * 0.5 + rlk_noise(q * vec2(24.0, 46.0)) * 0.5) * gauss((q.x - 0.12) / 0.45) * gauss((q.y + 0.09) / 0.15) * smoothstep(6.9, 7.4, u) * smoothstep(12.5, 9.0, u));
    so = scraps(q, u); col = col * (1.0 - so.a) + so.rgb;
    // the player: a dark figure before all the light (what is near and not of the red field)
    float fig = (1.0 - red) * (1.0 - back) * smoothstep(8.5, 6.5, z) * (1.0 - settle); col = mix(col, vec3(0.012, 0.016, 0.026) + L * mix(vec3(0.15, 0.17, 0.23), vec3(0.27, 0.06, 0.12), smoothstep(26.0, 34.0, u)), 0.90 * fig);
    col = mix(col, hz, fig * 0.28 * smoothstep(12.0, 7.0, u));
    // one tick still inside out: a flat grey green ground, only what is dark or bright in the picture shows, in green, olive and blue
    if (u < 6.9) { float l = rlk_luma(silver(src, red)); float a0 = rlk_noise(q * 6.0 + 3.0), a1 = rlk_noise(q * 17.0); vec3 k = mix(vec3(0.03, 0.07, 0.05), mix(mix(vec3(0.02, 0.42, 0.34), vec3(0.42, 0.42, 0.04), smoothstep(0.45, 0.62, a0)), vec3(0.04, 0.42, 0.66), smoothstep(0.58, 0.72, a1)), smoothstep(0.25, 0.60, a1)); k = mix(k, vec3(0.30, 0.07, 0.05), smoothstep(0.70, 0.78, a0 * 0.6 + a1 * 0.4)); col = mix(vec3(0.56, 0.62, 0.62), k, smoothstep(0.20, 0.52, l) * mix(0.45, 1.0, smoothstep(9.0, 4.0, z)) * (1.0 - back) * (1.0 - 0.85 * fig)); }
    col = mix(col, bcol, band);
    if (u < 24.0) col = rlk_screen(col, vec3(0.80, 0.18, 0.26) * exp(-ad / 0.030) * 0.22 * smoothstep(9.0, 12.0, u) * smoothstep(24.0, 20.0, u));
    fragColor = vec4(clamp(col, 0.0, 1.0), 1.0);
}

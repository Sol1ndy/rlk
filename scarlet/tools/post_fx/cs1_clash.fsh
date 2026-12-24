// The clash of CS1: the star on the crossed blades with its lens bar, the golden light it throws on the two bodies, lightning running over them,
// sparks flying out and violet shards in the air behind. The contact stands near the middle of the picture while the effect is on.
const vec2 K = vec2(0.492, 0.512);          // the contact on the screen
const float KZ = 1.20;                      // ... and its distance from the lens, blocks
const vec3 GOLD = vec3(1.0, 0.66, 0.24), EMBER = vec3(1.0, 0.40, 0.10), CORE = vec3(1.0, 0.97, 0.86), VIOLET = vec3(0.70, 0.36, 1.0);
const float TAU = 6.2831853;

float seg(vec2 p, vec2 a, vec2 b) { vec2 d = b - a, q = p - a; return length(q - d * clamp(dot(q, d) / max(dot(d, d), 1e-6), 0.0, 1.0)); }

// lightning = a straight line whose joints (N of them) are thrown sideways: kink = the throw of a joint, joint = its place
float kink(float i, float n, float id) { float u = i / n; return (rlk_hash(vec2(i + id * 17.0, id * 3.7 + 1.3)) - 0.5) * min(1.0, 7.0 * u * (1.0 - u)); }
vec2 joint(vec2 a, vec2 b, float i, float id) { vec2 d = b - a; return a + d * i / 9.0 + vec2(-d.y, d.x) * kink(i, 9.0, id) * 0.42; }
float bolt(vec2 p, vec2 a, vec2 b, float id) {
    vec2 d = b - a, q = p - a; float L = length(d), u = dot(q, d) / (L * L), v = dot(q, vec2(-d.y, d.x)) / (L * L);
    float k = clamp(u, 0.0, 0.9999) * 9.0, i = floor(k), h0 = kink(i, 9.0, id), h1 = kink(i + 1.0, 9.0, id), s = (h1 - h0) * 0.42 * 9.0;
    return L * max(abs(v - mix(h0, h1, k - i) * 0.42) / sqrt(1.0 + s * s), max(u - 1.0, -u));
}

// what stands at a texel of the depth picture: beside and above the contact's axis, and its distance from the lens (blocks)
vec3 place(ivec2 q, ivec2 n) {
    float z = 0.05 / max(texelFetch(DepthSampler, clamp(q, ivec2(0), n - 1), 0).r, 1e-5);
    return vec3(((vec2(q) + 0.5) / vec2(n) - K) * vec2(float(n.x) / float(n.y), 1.0) * 2.0 * z, z);
}

void main() {
    float t = rlk_t(), asp = OutSize.x / OutSize.y, px = 1.0 / OutSize.y;
    // the blow shakes the whole picture for a few ticks (a little larger meanwhile, so no edge shows)
    float jolt = exp(-t / 2.4);
    vec2 uv = 0.5 + (texCoord - 0.5) * (1.0 - 0.026 * jolt) + vec2(sin(t * 4.7 + 0.8), sin(t * 5.9 + 2.1)) * 0.013 * jolt;
    vec2 p = (uv - K) * vec2(asp, 1.0);
    // the surface under the pixel; a hairline between two cards of a body, where the dark behind shows through, takes what is beside it
    ivec2 n = textureSize(DepthSampler, 0), at = ivec2(uv * vec2(n));
    vec3 P = place(at, n), Pl = place(at - ivec2(2, 0), n), Pr = place(at + ivec2(2, 0), n), Pd = place(at - ivec2(0, 2), n), Pu = place(at + ivec2(0, 2), n);
    vec2 seam = vec2(0.0);
    if (P.z > max(Pl.z, Pr.z) + 0.004) { P = 0.5 * (Pl + Pr); seam.x = 2.0 / float(n.x); }
    else if (P.z > max(Pd.z, Pu.z) + 0.004) { P = 0.5 * (Pd + Pu); seam.y = 2.0 / float(n.y); }
    float r = length(p), z = P.z;
    float body = 1.0 - smoothstep(2.6, 4.2, z), hit = exp(-t / 2.2), glow = 0.9 * exp(-t / 5.0) + 0.7 * hit, out_ = 1.0 - smoothstep(16.0, 22.0, t);

    // the blow pulls the picture toward the contact for two ticks
    vec3 c = seam.x + seam.y > 0.0 ? 0.5 * (texture(InSampler, uv - seam).rgb + texture(InSampler, uv + seam).rgb) : texture(InSampler, uv).rgb;
    float pull = 0.055 * exp(-t / 1.3);
    if (pull > 0.004) { for (int i = 1; i <= 5; i++) c += texture(InSampler, uv - (uv - K) * pull * float(i) / 5.0).rgb; c /= 6.0; }

    // the golden light of the contact on the faces turned to it; the rest of the picture falls back
    vec3 dx_ = abs(Pr.z - P.z) < abs(P.z - Pl.z) ? Pr - P : P - Pl, dy_ = abs(Pu.z - P.z) < abs(P.z - Pd.z) ? Pu - P : P - Pd;       // the side that is on the same face
    vec3 N = normalize(cross(dx_, dy_) + vec3(0.0, 0.0, 1e-7)), L = vec3(0.0, 0.0, KZ) - P;
    if (N.z > 0.0) N = -N;
    float far2 = dot(L, L), lamb = max(dot(N, L / sqrt(max(far2, 1e-4))), 0.0);
    float lit = body * glow * (0.25 + 1.25 * lamb) / (0.35 + 1.6 * far2) * (0.86 + 0.14 * sin(t * 9.0));
    lit = 1.3 * lit / (1.3 + lit);           // near the star the light does not burn the faces out
    float y = rlk_luma(c);
    c = mix(c, c * mix(vec3(0.42, 0.36, 0.52), vec3(0.62, 0.52, 0.46), body), clamp(glow * 0.75, 0.0, 0.8));
    c = 1.0 - (1.0 - min(c, 1.0)) * exp(-(GOLD * (0.06 + 1.9 * y * y + 0.5 * y) + EMBER * 0.12) * lit * 1.9);

    // violet shards hanging in the air behind them, drifting outward
    float shard = 0.0;
    for (int l = 0; l < 2; l++) {
        float s = l == 0 ? 0.115 : 0.075, e = 1.0 - 0.012 * t * (1.0 + float(l));
        vec2 g = (p * e + vec2(0.0, 0.004 * t) + 7.0 * float(l + 1)) / s, id = floor(g), f = fract(g) - 0.5;
        float a = rlk_hash(id + 1.7) * TAU, k = step(rlk_hash(id + 4.3), 0.42);
        vec2 q = f - 0.5 * (vec2(rlk_hash(id + 2.2), rlk_hash(id + 5.5)) - 0.5), u = vec2(cos(a), sin(a));
        float len = 0.10 + 0.20 * rlk_hash(id + 3.9), d = seg(q, -u * len, u * len) * s;
        shard += k * (0.45 + 0.55 * rlk_hash(id + floor(t * 0.5))) * (smoothstep(3.0 * px, 0.6 * px, d) + 0.30 * exp(-d / (7.0 * px)));
    }
    float air = (1.0 - body) * exp(-1.5 * max(r - 0.15, 0.0)) * smoothstep(0.0, 2.0, t) * (1.0 - smoothstep(14.0, 21.0, t));
    c += mix(VIOLET, vec3(1.0, 0.62, 0.95), 0.35) * shard * air * 0.95;

    // lightning over her hat, face and arm, along the blades and down to the other's arm, rolled anew every second tick; three of the strands fork
    float on = smoothstep(11.5, 6.0, t);
    if (on > 0.0) {
        float w = 8.0 * floor(t / 1.6);
        vec2 a1 = vec2(0.02, 0.03), b1 = vec2(0.70, 0.36), a3 = vec2(0.03, -0.02), b3 = vec2(0.52, -0.10), a5 = vec2(0.0, 0.02), b5 = vec2(0.18, 0.52), j1 = joint(a1, b1, 5.0, w + 1.0), j3 = joint(a3, b3, 6.0, w + 3.0),
             j5 = joint(a5, b5, 4.0, w + 5.0);
        float m = min(bolt(p, a1, b1, w + 1.0), bolt(p, vec2(0.10, 0.20), vec2(0.78, 0.10), w + 2.0));
        m = min(m, min(bolt(p, a3, b3, w + 3.0), bolt(p, j3, j3 + vec2(0.06, -0.36), w + 4.0)));
        m = min(m, min(bolt(p, a5, b5, w + 5.0), bolt(p, vec2(-0.02, -0.02), vec2(-0.40, -0.30), w + 6.0)));
        m = min(m, 1.5 * min(bolt(p, j1, j1 + vec2(0.24, -0.12), w + 7.0), bolt(p, j5, j5 + vec2(-0.20, 0.22), w + 7.5)));
        float dim = mix(0.5, 1.0, body) * (0.75 + 0.25 * rlk_hash(vec2(w, 2.0)));
        c += (CORE * smoothstep(3.4 * px, 0.8 * px, m) * 1.1 + GOLD * exp(-m / (6.0 * px)) * 0.55 + EMBER * exp(-m / (26.0 * px)) * 0.22) * on * dim;
    }

    // sparks: short thick streaks thrown out from the contact one after the other, slowed by the air, falling; the blades grind on, so some leave late
    float sp = 0.0, emb = 0.0;
    for (int l = 0; l < 4; l++) {
        float fall = l < 2 ? t : max(t - 6.0, 0.0);
        vec2 sq = p + vec2(0.0, 0.0010 * fall * fall);
        float ang = atan(sq.y, sq.x), rr = length(sq), n = 9.0 + 4.0 * float(l), a = (ang / TAU + 0.5 + 0.13 * float(l)) * n, id = mod(floor(a), n);
        vec3 h = vec3(rlk_hash(vec2(id, 3.0 + float(l) * 7.0)), rlk_hash(vec2(id + 11.0, float(l))), rlk_hash(vec2(id + 29.0, 5.0 + float(l))));
        float age = max(t - (l < 2 ? 1.2 * h.z : 2.0 + 9.0 * h.z), 0.0);
        float v = 0.055 + 0.13 * h.x * h.x, k = exp(-0.12 * age), R = v * (1.0 - k) / 0.12, L_ = v * k * (0.8 + 0.7 * h.y) + 0.010;
        float dx = (fract(a) - 0.5 - 0.62 * (h.y - 0.5)) / n * TAU * rr, dy = max(max(rr - R, R - L_ - rr), 0.0), d = length(vec2(dx, dy));
        float w = (1.0 - smoothstep(8.0 + 8.0 * h.z, 12.0 + 9.0 * h.z, age)) * smoothstep(0.015, 0.05, rr) * step(1e-4, age);
        sp += w * smoothstep(4.4 * px, 1.6 * px, d); emb += w * exp(-d / (6.5 * px));
    }
    c += (mix(CORE, vec3(1.0, 0.62, 0.22), clamp(t / 6.0, 0.0, 1.0)) * sp + mix(GOLD, EMBER, clamp(t / 7.0, 0.0, 1.0)) * emb * 0.6) * out_;

    // the star: a white core, uneven rays, a warm bloom; the lens bar from edge to edge, thinning in three ticks
    float s = exp(-t / 1.7);
    if (s > 0.02) {
        float a = (atan(p.y, p.x) / TAU + 0.5) * 15.0, id = mod(floor(a), 15.0), roll = floor(t / 1.5), th = (fract(a) - 0.5 - 0.6 * (rlk_hash(vec2(id, 8.0 + roll)) - 0.5)) / 15.0 * TAU;
        float l = (0.16 + 0.42 * rlk_hash(vec2(id, 21.0))) * (0.45 + 0.75 * s), q = clamp(1.0 - r / l, 0.0, 1.0), star = q * q * exp(-r * abs(sin(th)) / (0.0105 * q + 0.0012));
        c = rlk_screen(c, GOLD * star * 1.25 * s + CORE * star * star * 0.5 * s);
        c = rlk_screen(c, CORE * 1.4 * s * exp(-r * r / (0.0065 * (0.35 + s))) + GOLD * 0.95 * s * exp(-r / 0.13) + EMBER * 0.55 * s * exp(-r / 0.42));
    }
    float bar = exp(-t / 2.6) * (1.0 - smoothstep(6.0, 9.0, t));
    if (bar > 0.02) {
        float h = 0.0024 + 0.016 * exp(-t / 1.1), x = abs(p.x);
        c = rlk_screen(c, bar * (CORE * exp(-abs(p.y) / h) * (0.30 + 1.0 * exp(-x / 0.34)) + mix(GOLD, EMBER, clamp(x / 0.8, 0.0, 1.0)) * exp(-abs(p.y) / (h * 4.5)) * (0.55 + 0.5 * exp(-x / 0.5))));
    }
    // the ember that stays on the blades while they press
    float ember = smoothstep(2.0, 5.0, t) * out_ * (0.7 + 0.3 * sin(t * 5.0) * sin(t * 3.1));
    c = rlk_screen(c, ember * (CORE * 0.7 * exp(-r * r / 0.0006) + GOLD * 0.35 * exp(-r / 0.035) + EMBER * 0.14 * exp(-r / 0.16)));
    fragColor = vec4(c, 1.0);
}

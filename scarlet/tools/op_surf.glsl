// rlk: 일심정토, the place of 라이덴 (tools/build_story_surf.py puts this file, its picture sheet and the box it is drawn on into the packs). Everything round the
// figures is one picture painted by the direction one looks in: a sky of stars, a vortex on the north horizon, mist, and still shallow water that mirrors them.
// So nothing of it has an edge, wherever the camera stands. `page` = the item atlas, `from` = the first texel of the sheet in it, `t` = the game's tick (it
// starts again every 24000: whatever moves on goes round a whole number of times in that time), `px` = the width of a pixel, in radians.
const float OP_DAY = 24000.0, OP_TURN = 6.2831853;

// the camera, from the middle of the water: the centre block of the place (tools/mboss_arena_rd_plane.py), the water a hair under the block's top
vec3 op_eye() { return vec3(CameraBlockPos - ivec3(280, 201, 440)) - CameraOffset - vec3(0.5, -0.005, 0.5); }

// a tile of the sheet, endless and smooth; p in tiles. The sheet: silk (512) at 0 0, clouds (256) at 512 0, the net of light (256) at 512 256
vec4 op_tile(sampler2D page, ivec2 from, int size, vec2 p) {
    p = p * float(size) - 0.5;
    vec2 f = fract(p);
    ivec2 i = ivec2(floor(p)), a = from + (i & (size - 1)), b = from + ((i + 1) & (size - 1));
    return mix(mix(texelFetch(page, a, 0), texelFetch(page, ivec2(b.x, a.y), 0), f.x), mix(texelFetch(page, ivec2(a.x, b.y), 0), texelFetch(page, b, 0), f.x), f.y);
}

vec3 op_hash(vec3 p) {
    p = fract(p * vec3(0.1031, 0.1030, 0.0973));
    p += dot(p, p.yxz + 33.33);
    return fract((p.xxy + p.yxx) * p.zyx);
}

// one net of stars: the sphere of the sky cuts through cells of space, each cell near it may hold one. Most are faint (least), few are bright, none is large
vec3 op_stars(vec3 d, float many, float size, float least, float px, float t) {
    vec3 c = floor(d * many), h = op_hash(c + 7.0), at = c + 0.25 + 0.5 * h, k = op_hash(c.zxy + 71.0);
    float r = length(at);
    if (abs(r - many) > 0.22) return vec3(0.0);
    float off = length(d - at / r), m = k.x * k.x * k.x, own = size * (0.7 + 0.9 * m), wide = max(own, 0.8 * px), q = off / wide;
    if (q > 4.0) return vec3(0.0);
    float light = (least + 1.1 * m) * (own * own) / (wide * wide) * (exp(-1.6 * q * q) + 0.10 * m * exp(-0.45 * q * q));
    light *= 1.0 + 0.22 * sin(OP_TURN * (t / OP_DAY * floor(150.0 + 260.0 * k.y) + k.z));
    return light * mix(vec3(0.74, 0.88, 1.0), k.y > 0.9 ? vec3(1.0, 0.80, 0.90) : vec3(1.0, 0.97, 0.92), k.z);
}

// the vortex, seen on a flat picture that stands in the north; its middle is 11.5 degrees high
const vec3 OP_V = vec3(0.0, 0.1994, -0.9799);
vec2 op_flat(vec3 d) { return vec2(d.x, d.y * -OP_V.z - d.z * -OP_V.y) / (max(dot(d, OP_V), 0.08) * 0.56); }

// the wide light round it
float op_glow(vec3 d) {
    vec2 p = op_flat(d);
    float q = dot(p, p);
    return (exp(-q / 0.75) + 0.30 * exp(-sqrt(q) * 0.9)) * smoothstep(0.08, 0.45, dot(d, OP_V));
}

// how much of it lies there (0 .. 1), and how white. It turns once in two minutes
vec2 op_vortex(sampler2D page, ivec2 from, vec3 d, float t) {
    float w = dot(d, OP_V);
    if (w < 0.08) return vec2(0.0);
    vec2 p = op_flat(d);
    float r = length(p) + 1.0e-4, s = log(r + 0.05), a = atan(p.y, p.x) + OP_TURN * 10.0 * t / OP_DAY;
    // along an arm `a + 2.7 s` stays the same: across the arms the sheet is read by it, along them by s; the stuff of the arms runs slowly inwards
    float u = (a + 2.7 * s) / OP_TURN, v = s / 2.6 + 6.0 * t / OP_DAY;
    vec4 n = op_tile(page, from, 512, vec2(u, v)), big = op_tile(page, from, 512, vec2(u, 0.5 * v + 0.37));
    float arm = 0.5 + 0.5 * cos(2.0 * OP_TURN * u + 2.4 * (big.b - 0.5)), far = smoothstep(0.30, 1.0, r);
    float thread = mix(n.r, n.g, 0.35 + 0.4 * far), body = pow(arm, mix(1.4, 5.0, far));
    float env = smoothstep(1.05, 0.22, r), tail = smoothstep(0.35, 0.75, r) * exp(-1.9 * max(r - 0.5, 0.0)) * smoothstep(0.35, 0.75, big.r);
    float m = 1.15 * exp(-r * r / 0.030) + 0.30 * exp(-pow(r / 0.40, 3.0)) + body * (env * (0.58 + 0.90 * thread) + 0.60 * tail * thread) + 0.22 * env * env * n.r;
    m *= smoothstep(0.08, 0.45, w);
    return vec2(1.0 - exp(-1.3 * m), smoothstep(0.45, 1.60, m));
}

vec3 op_mist(vec3 d) { return vec3(0.630, 0.810, 0.855) + vec3(0.075, 0.100, 0.105) * op_glow(d); }

// the sky without its stars; veil = how much of them something covers. Low over the water it is lighter: there the figures stand before it
vec3 op_air(sampler2D page, ivec2 from, vec3 d, float t, out float veil) {
    float y = abs(d.y), side = atan(d.x, -d.z) / OP_TURN;
    vec3 c = mix(vec3(0.290, 0.500, 0.630), vec3(0.145, 0.310, 0.475), smoothstep(0.0, 0.20, y));
    c = mix(c, vec3(0.075, 0.170, 0.315), smoothstep(0.12, 0.52, y));
    c = mix(c, vec3(0.042, 0.092, 0.190), smoothstep(0.42, 0.95, y));
    // broad, hardly seen clouds of light in the blue
    c *= 1.0 + 0.36 * (op_tile(page, from + ivec2(512, 0), 256, vec2(3.0 * side + t / OP_DAY, 1.3 * y + 0.2)).r - 0.5) * smoothstep(0.95, 0.5, y) * smoothstep(0.02, 0.30, y);
    vec2 v = op_vortex(page, from, d, t);
    c += vec3(0.070, 0.190, 0.220) * op_glow(d);
    c = mix(c, mix(vec3(0.360, 0.700, 0.800), vec3(0.950, 0.990, 1.0), v.y), 0.94 * v.x);
    // the mist: a thin band, never quite even, that drifts
    float band = exp(-y / (0.030 + 0.045 * op_tile(page, from + ivec2(512, 0), 256, vec2(5.0 * side - 2.0 * t / OP_DAY, 2.6 * y + 0.6)).g));
    veil = max(v.x, band);
    return mix(c, op_mist(d), 0.93 * band);
}

vec3 op_space(sampler2D page, ivec2 from, vec3 d, float t, float px) {
    float veil;
    vec3 c = op_air(page, from, d, t, veil), s = op_stars(d, 26.0, 0.0017, 0.22, px, t) + op_stars(d, 61.0, 0.0011, 0.22, px, t);
    return c + s * (1.0 - veil) * smoothstep(0.02, 0.28, d.y);
}

// how the water leans at a place: slow fine waves, each a little shorter and lower than the one before and turned by a fixed angle, each moved on by the
// slope so far. Waves that a pixel (foot, in blocks) cannot hold are left out
vec2 op_waves(vec2 q, float foot, float t) {
    vec2 slope = vec2(0.0), dir = vec2(0.80, 0.60);
    float k = 0.85, high = 0.020;
    for (int i = 0; i < 9; i++) {
        float ph = dot(q, dir) * k + t * OP_TURN * floor(120.0 + 46.0 * float(i)) / OP_DAY + float(i) * 1.7;
        vec2 g = dir * exp(sin(ph) - 1.0) * cos(ph) * high * (1.0 - smoothstep(0.5, 1.7, foot * k));
        slope += g;
        q += g * 9.0 / k;
        dir = mat2(-0.7374, -0.6755, 0.6755, -0.7374) * dir;
        k *= 1.42;
        high *= 0.90;
    }
    return slope;
}

// cherry petals that lie on the water, few, and drift with it: their colour and how much of the pixel they take
vec4 op_petals(vec2 at, float foot, float t) {
    vec2 p = at / 2.3 + vec2(16.0, -32.0) * t / OP_DAY, c = floor(p);
    vec3 h = op_hash(vec3(ivec2(c) & 15, 3.0)), k = op_hash(vec3(ivec2(c) & 15, 11.0));
    if (h.z > 0.42) return vec4(0.0);
    float turn = OP_TURN * (k.x + (k.y > 0.5 ? 2.0 : -3.0) * t / OP_DAY);
    vec2 q = mat2(cos(turn), sin(turn), -sin(turn), cos(turn)) * (p - c - 0.15 - 0.7 * h.xy) * 2.3 / (0.055 + 0.030 * k.z);
    if (dot(q, q) > 2.5) return vec4(0.0);
    // a drop, its broad end notched
    float x = clamp(q.x, -1.0, 1.0), wide = 0.66 * sqrt(1.0 - x * x) * (1.0 + 0.34 * x), soft = max(0.05, 1.2 * foot / 0.07);
    float on = smoothstep(soft, -soft, abs(q.y) - wide) * smoothstep(soft, -soft, abs(q.x) - 1.0 + 0.24 * exp(-60.0 * q.y * q.y) * step(0.0, q.x));
    return vec4(mix(vec3(0.95, 0.72, 0.84), vec3(1.0, 0.92, 0.96), 0.45 + 0.4 * x + 0.35 * abs(q.y)), on * (1.0 - smoothstep(0.05, 0.12, foot)));
}

// the mirror image of somebody who stands on the water: p.x aside of the middle, p.y over the water (blocks); the colour, and how much of it is there. The higher, the softer: the waves
// have had more way to scatter it; up: how high somebody floats over the water. who: 0 the player, 1 홍련, 2 라이덴
vec4 op_figure(vec2 p, float up, int who) {
    vec3 legs = who == 2 ? vec3(0.300, 0.215, 0.400) : who == 1 ? vec3(0.430, 0.400, 0.420) : vec3(0.175, 0.165, 0.195);
    vec3 coat = who == 2 ? vec3(0.420, 0.320, 0.500) : who == 1 ? vec3(0.400, 0.360, 0.385) : vec3(0.150, 0.145, 0.175);
    vec3 hair = who == 2 ? vec3(0.245, 0.155, 0.395) : who == 1 ? vec3(0.380, 0.345, 0.370) : vec3(0.300, 0.265, 0.270);
    float soft = 0.05 + 0.07 * (max(p.y, 0.0) + 2.0 * up), wide = mix(mix(0.20, 0.40, smoothstep(0.62, 0.82, p.y)), 0.25, smoothstep(1.36, 1.50, p.y));
    vec3 c = mix(mix(legs, coat, smoothstep(0.60, 0.85, p.y)), hair, smoothstep(1.34, 1.52, p.y));
    return vec4(c, smoothstep(soft, -soft, abs(p.x) - wide) * smoothstep(soft, -soft, p.y - 1.84) * smoothstep(-0.16, 0.02 + 1.5 * up, p.y) * (1.0 - 0.18 * p.y));
}

// the water: d looks down, eye = the camera from the middle of the place, its height over the water in y. who >= 0: somebody is seen in it, whose hip is at man (x and z from the camera, y over the water)
vec3 op_water(sampler2D page, ivec2 from, vec3 d, vec3 eye, float t, float px, vec3 man, int who) {
    float down = max(-d.y, 1.0e-4), way = eye.y / down, foot = way * px / down;      // foot: how long a pixel is on the water
    vec2 at = eye.xz + d.xz * way, slope = op_waves(at, foot, t);
    vec3 n = normalize(vec3(-slope.x, 1.0, -slope.y)), r = reflect(d, n);
    r.y = abs(r.y) + 0.002;
    r = normalize(r);
    float glass = 0.06 + 0.74 * pow(1.0 - clamp(-dot(d, n), 0.0, 1.0), 4.0), veil;
    vec3 sky = op_air(page, from, r, t, veil);
    // the brighter stars in it: a smooth mirror bends each into a short thread
    sky += (1.0 - veil) * 1.5 * op_stars(r, 26.0, 0.0028, 0.03, 2.0 * px, t) * smoothstep(0.10, 0.32, r.y);
    if (who >= 0) {
        // the mirrored ray, as far as the upright plane the figure is in. A low hip makes a low figure (it kneels, sits, lies), a high one is a leap: then there is water between
        vec2 to = normalize(man.xz), go = man.xz - d.xz * way;
        float far = dot(go, to) / max(dot(r.xz, to), 1.0e-3);
        float up = max(man.y - 0.85, 0.0);
        vec4 body = op_figure(vec2(dot(r.xz * far - go, vec2(-to.y, to.x)), (r.y * far - up) / clamp(man.y / 0.70, 0.25, 1.0)), up, who);
        if (body.a < 0.05) discard;      // (the box shows the bare water there, or somebody else's image)
        sky = mix(sky, body.rgb, body.a);
        glass = mix(glass, max(glass, 0.34), body.a);
    }
    // the water's own light: shallow, over a pale ground; broad soft patches, and near by the net of light that the waves throw on the ground
    vec3 own = mix(vec3(0.225, 0.595, 0.695), vec3(0.345, 0.745, 0.820), smoothstep(0.10, 0.90, op_tile(page, from + ivec2(512, 0), 256, at / 46.0 + vec2(t / OP_DAY, 0.0)).r));
    ivec2 net = from + ivec2(512, 256);
    float light = min(op_tile(page, net, 256, at / 4.7 + slope * 1.5 + vec2(13.0, 6.0) * t / OP_DAY).r, op_tile(page, net, 256, at.yx / 5.9 - slope * 1.5 + vec2(-7.0, 11.0) * t / OP_DAY).r);
    own += vec3(0.17, 0.23, 0.21) * (light - 0.12) * exp(-foot * 32.0);
    vec3 c = mix(own * (1.0 - 3.6 * slope.y), sky, glass);
    vec4 leaf = op_petals(at + slope * 0.4, foot, t);
    c = mix(c, leaf.rgb * (0.92 - 3.0 * slope.y), leaf.a * smoothstep(0.03, 0.30, down));
    return mix(c, op_mist(normalize(vec3(d.x, 0.0, d.z))), 0.80 * (1.0 - exp(-pow(way / 105.0, 1.5))));
}

// the camera of the game may dip under the water when one looks up steeply: the sky broken by the waves, and the deep
vec3 op_under(sampler2D page, ivec2 from, vec3 d, vec3 eye, float t, float px) {
    vec3 deep = mix(vec3(0.120, 0.400, 0.500), vec3(0.055, 0.235, 0.330), smoothstep(0.1, -0.8, d.y));
    if (d.y < 0.02) return deep;
    float way = -eye.y / d.y, veil;
    vec2 slope = op_waves(eye.xz + d.xz * way, way * px / d.y, t);
    d = normalize(d + vec3(slope.x, 0.0, slope.y) * 3.0);
    vec3 sky = op_air(page, from, d, t, veil);
    sky += (1.0 - veil) * 1.4 * op_stars(d, 26.0, 0.0028, 0.10, 2.0 * px, t);
    return mix(deep, sky, smoothstep(0.25, 0.75, d.y) * 0.85) * (1.0 - 4.0 * slope.y);
}

vec3 op_place(sampler2D page, ivec2 from, vec3 d, vec3 eye, float t, float px, vec3 man, int who) {
    vec3 c = eye.y < 0.0 ? op_under(page, from, d, eye, t, px) : d.y < 0.0 ? op_water(page, from, d, eye, t, px, man, who) : op_space(page, from, d, t, px);
    // (so slow a run of light shows its steps: a grain of half a step hides them)
    return c + (fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715)))) - 0.5) / 255.0;
}

// ---------------------------------------------------------------------------------------------------------------- cards one looks into: the tear in the air, the gate

// the tear, 3.4 x 3.8 b: the line it opens along, bottom to top: height, how far aside, how far its left and its right side go from it. Both sides are this same line, so they fit into each other when it shuts
const vec4 OP_TEAR[15] = vec4[15](vec4(-1.88, 0.14, 0.00, 0.00), vec4(-1.50, -0.04, 0.28, 0.26), vec4(-1.41, 0.20, 0.30, 0.30), vec4(-1.06, 0.08, 0.40, 0.38), vec4(-0.97, -0.14, 0.42, 0.42),
    vec4(-0.44, -0.30, 0.48, 0.50), vec4(-0.26, 0.00, 0.50, 0.50), vec4(0.04, 0.12, 0.50, 0.48), vec4(0.14, 0.34, 0.48, 0.44), vec4(0.66, 0.10, 0.36, 0.32), vec4(0.74, -0.08, 0.32, 0.32),
    vec4(1.10, 0.04, 0.20, 0.19), vec4(1.17, 0.18, 0.17, 0.15), vec4(1.52, -0.06, 0.08, 0.08), vec4(1.88, 0.02, 0.00, 0.00));
// where a side turns, the long piece before runs on into the air as a crack, thinner and thinner: the corner, the one it comes from, which side; how far (blocks)
const ivec3 OP_RUN[6] = ivec3[6](ivec3(8, 9, 1), ivec3(5, 4, -1), ivec3(2, 3, 1), ivec3(10, 11, -1), ivec3(12, 13, 1), ivec3(1, 0, -1));
const float OP_LONG[6] = float[6](0.46, 0.56, 0.26, 0.34, 0.22, 0.24);

// how far it is open at a height (0 .. 1), age in ticks. It is torn open from its middle on and springs back a little; it shuts from its ends on, faster and faster
float op_wide(float y, float age, bool shut) {
    float far = abs(y) / 1.88, q = shut ? clamp((age - 0.9 * (1.0 - far)) / 4.3, 0.0, 1.0) : clamp((age - 3.0 - 1.2 * far) / 5.0, 0.0, 1.0);
    return shut ? 1.0 - q * q : q * q * (3.0 - 2.0 * q) + 0.42 * q * q * (1.0 - q);
}

// where a side stands at a corner
vec2 op_side(int i, float side, float age, bool shut) {
    vec4 c = OP_TEAR[i];
    return vec2(c.y + side * (side < 0.0 ? c.z : c.w) * op_wide(c.x, age, shut), c.x);
}

// how far a place lies inside it (blocks, from the nearer side), how that side leans, which one it is (-1 left, 1 right), and how far it is to it straight aside
vec4 op_tear(vec2 p, float age, bool shut) {
    for (int i = 0; i < 14; i++) {
        if (p.y < OP_TEAR[i].x || p.y >= OP_TEAR[i + 1].x) continue;
        vec2 l0 = op_side(i, -1.0, age, shut), l1 = op_side(i + 1, -1.0, age, shut), r0 = op_side(i, 1.0, age, shut), r1 = op_side(i + 1, 1.0, age, shut);
        float u = (p.y - l0.y) / (l1.y - l0.y), l = p.x - mix(l0.x, l1.x, u), r = mix(r0.x, r1.x, u) - p.x;
        vec2 lean = vec2(l1.x - l0.x, r1.x - r0.x) / (l1.y - l0.y);
        return l < r ? vec4(l / sqrt(1.0 + lean.x * lean.x), lean.x, -1.0, l) : vec4(r / sqrt(1.0 + lean.y * lean.y), lean.y, 1.0, r);
    }
    return vec4(-9.0, 0.0, 1.0, -9.0);
}

// what lies between the worlds: dark, without a ground. Shreds of cloud hang in it one behind the other; far behind them it is a little lighter. way = how far one goes aside there for a block of depth
vec3 op_between(sampler2D page, ivec2 from, vec2 p, vec2 way, float t, float px) {
    ivec2 cloud = from + ivec2(512, 0);
    vec2 d = vec2(1.0, -1.0) * t / OP_DAY;
    float far = op_tile(page, cloud, 256, (p + way * 9.0) / 15.0 + vec2(0.13, 0.42) + 6.0 * d).r, mid = op_tile(page, cloud, 256, (p + way * 3.0) / 7.0 + vec2(0.37, 0.11) + 40.0 * d.yx).r;
    float near = op_tile(page, cloud, 256, (p + way * 0.9) / 4.4 + vec2(0.71, 0.33) - 90.0 * d).g;
    vec3 c = mix(vec3(0.100, 0.095, 0.235), vec3(0.270, 0.265, 0.545), smoothstep(0.20, 0.85, far));
    c += 0.7 * op_stars(normalize(vec3(way + 0.02, 1.0)), 34.0, 0.0013, 0.25, px, t);
    c = mix(c, vec3(0.068, 0.060, 0.160), 0.80 * smoothstep(0.30, 0.95, mid));
    return mix(c, vec3(0.030, 0.026, 0.075), 0.80 * smoothstep(0.35, 1.0, near));
}

vec4 op_rift(sampler2D page, ivec2 from, vec2 p, vec2 way, float foot, float age, bool shut, float t, float px) {
    if (age < 0.0 || shut && age > 7.0) return vec4(0.0);
    vec4 e = op_tear(p, age, shut);
    // the line itself, before the sides part and after they have met; it shines for three ticks
    float reach = 1.88 * (shut ? 1.0 - smoothstep(5.0, 7.0, age) : pow(clamp(age / 2.6, 0.0, 1.0), 0.6)), line = max(0.013, 0.7 * foot) * sqrt(max(0.0, 1.0 - abs(p.y) / reach));
    vec3 hair = mix(vec3(0.045, 0.045, 0.100), vec3(0.93, 0.96, 1.0), shut ? 0.0 : 1.0 - smoothstep(1.8, 3.6, age));
    if (abs(p.y) < reach && e.x > -line) {
        if (e.x < line) return vec4(hair, 1.0);
        // the thickness of what is broken: seen where the same tear a little behind it is not open any more
        vec4 k = op_tear(p + way * 0.12, age, shut);
        if (k.x < 0.0) {
            float lit = 0.5 + 0.5 * dot(normalize(vec2(-k.z, k.z * k.y)), vec2(0.45, 0.89)), grain = op_tile(page, from + ivec2(512, 0), 256, vec2(p.y * 1.7, k.x * 1.5 + 0.2)).g;
            return vec4(mix(vec3(0.070, 0.080, 0.165), vec3(0.330, 0.420, 0.590), lit * lit * (0.45 + 0.75 * grain)), 1.0);
        }
        return vec4(op_between(page, from, p, way, t, px) * mix(0.30, 1.0, smoothstep(0.0, 0.55, k.w)), 1.0);
    }
    float grown = shut ? 1.0 - smoothstep(1.5, 4.5, age) : smoothstep(2.0, 6.5, age);
    for (int i = 0; i < 6 && grown > 0.0; i++) {
        vec2 o = op_side(OP_RUN[i].x, float(OP_RUN[i].z), age, shut), v = normalize(o - op_side(OP_RUN[i].y, float(OP_RUN[i].z), age, shut)) * OP_LONG[i] * grown;
        float u = clamp(dot(p - o, v) / dot(v, v), 0.0, 1.0);
        if (length(p - o - v * u) < max(0.018 * (1.0 - u), 0.5 * foot)) return vec4(hair, 1.0);
    }
    return vec4(0.0);
}

// the vortex between the pillars of the gate, 7.0 x 7.8 b: a funnel of dark violet cloud, the deeper the nearer to its middle; one turn in 92 seconds, its stuff runs slowly inwards.
// gone = 0 .. 1: it is drawn into its middle: it shrinks, winds itself up, and its rim is torn into its arms
vec4 op_gate(sampler2D page, ivec2 from, vec2 p, vec2 way, float t, float gone, float px) {
    vec2 q = p - vec2(0.0, 0.25), m = q;
    for (int i = 0; i < 3; i++) q = m + way * 2.6 * exp(-dot(q, q) / 3.0);
    float r = length(q) / 3.5 / max(1.0 - gone * gone * (0.35 + 0.65 * gone), 0.01), s = log(r + 0.12), a = atan(q.y, q.x) + 0.95 * s - OP_TURN * 13.0 * t / OP_DAY - 1.5 * gone * gone / (r + 0.30);
    ivec2 cloud = from + ivec2(512, 0);
    vec2 turned = r * vec2(cos(a), sin(a));
    float silk = op_tile(page, from, 512, vec2(a / OP_TURN, s / 3.1 + 9.0 * t / OP_DAY)).r, big = op_tile(page, cloud, 256, turned * 0.62 + 0.5).r, small = op_tile(page, cloud, 256, turned * 1.45 + 0.21).r;
    float w = (0.44 * silk + 0.36 * big + 0.20 * small - 0.5) * 1.6;
    float body = smoothstep(0.18, 1.05, r + 0.62 * w), edge = smoothstep(0.80, 1.45, r + 0.5 * w) * (0.25 + 0.75 * smoothstep(-0.4, 0.9, 0.12 * abs(p.x) + 0.17 * p.y));
    float lum = 0.03 + 0.50 * body + 0.55 * w * smoothstep(0.15, 0.60, r) + 0.42 * edge;
    vec3 c = mix(vec3(0.034, 0.016, 0.088), vec3(0.080, 0.040, 0.190), smoothstep(0.0, 0.20, lum));
    c = mix(c, vec3(0.170, 0.108, 0.395), smoothstep(0.20, 0.40, lum));
    c = mix(c, vec3(0.285, 0.216, 0.600), smoothstep(0.40, 0.58, lum));
    c = mix(c, vec3(0.430, 0.365, 0.785), smoothstep(0.58, 0.78, lum));
    c = mix(c, vec3(0.640, 0.580, 0.930), smoothstep(0.78, 1.00, lum));
    c = mix(c, vec3(0.800, 0.755, 0.985), smoothstep(1.00, 1.25, lum));
    c += 1.00 * op_stars(normalize(vec3(way + 0.01, 1.0)), 21.0, 0.0017, 0.16, px, t);
    // as it goes it tears off along its own streaks, and what is about to go has lost its light
    float left = mix(2.1, 1.05, smoothstep(0.0, 0.45, gone)) - r - 0.60 * w;
    if (gone > 0.0) c *= mix(1.0, 0.34 + 0.66 * smoothstep(0.0, 0.24, left), smoothstep(0.10, 0.45, gone));
    return vec4(c, gone > 0.0 && left < 0.0 ? 0.0 : 1.0);
}

// kind: 61 the gate (age: ticks since it began to go), 62 a tear that opens and stays, 63 one that shuts. at, pos: the place on the sheet (texels) and in the world (from the camera), with how much both change to the next pixel.
// The card shows the square of the sheet the net of light is in: green and blue tell each texel's own column and row there. So a pixel knows where on the card it lies, and where the sheet begins
vec4 op_card(sampler2D page, vec2 at, vec3 pos, vec2 ux, vec2 uy, vec3 dx, vec3 dy, float kind, float age, float t, float px) {
    ivec2 texel = ivec2(floor(at)), net = texel - ivec2(texelFetch(page, texel, 0).gb * 255.0 + 0.5);
    vec2 size = kind < 61.5 ? vec2(3.5, 3.9) : vec2(1.7, 1.9), p = (at - vec2(net) - 128.0) / 127.5 * size * vec2(1.0, -1.0);
    // the card's own axes in the world: x along its columns, y against its rows
    float k = ux.x * uy.y - ux.y * uy.x;
    k = abs(k) < 1.0e-9 ? 1.0e-9 : k;
    vec3 X = normalize((dx * uy.y - dy * ux.y) / k), Y = -normalize((dy * ux.x - dx * uy.x) / k), d = normalize(pos);
    vec2 way = vec2(dot(d, X), dot(d, Y)) / max(abs(dot(d, cross(X, Y))), 0.10);
    float foot = sqrt(abs(k)) / 127.5 * sqrt(size.x * size.y);
    ivec2 from = net - ivec2(512, 256);
    if (kind < 61.5) {
        // far away a pixel holds more than a texel of the sheet: there it is the mean of four, or the cloud would crawl as one walks towards it
        float gone = clamp(age / 50.0, 0.0, 1.0);
        if (foot < 0.012) return op_gate(page, from, p, way, t, gone, px);
        vec2 a = foot * vec2(0.125, 0.375), b = vec2(a.y, -a.x);
        return 0.25 * (op_gate(page, from, p + a, way, t, gone, px) + op_gate(page, from, p - a, way, t, gone, px) + op_gate(page, from, p + b, way, t, gone, px) + op_gate(page, from, p - b, way, t, gone, px));
    }
    return op_rift(page, from, p, way, foot, age, kind > 62.5, t, px);
}

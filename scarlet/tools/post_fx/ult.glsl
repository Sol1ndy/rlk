// What the pictures of the great attack share (tools/post_fx/ult.py puts it in front of ult_a.fsh, ult_b.fsh and ult_tile.fsh, behind a few numbers).
// Places are in picture widths from the upper left corner, y down. S turns parts of the picture into them.
const vec3 MAG = vec3(0.98, 0.34, 0.90), PINK = vec3(1.0, 0.56, 0.90), HOT = vec3(1.0, 0.975, 0.995);
vec2 S = vec2(1.0, InSize.y / InSize.x);
float PX = 1.0 / InSize.x;
vec2 MID = vec2(0.5, 0.44) * S;                                              // the colours part away from here

vec2 uv_of(vec2 p) { vec2 q = p / S; return clamp(vec2(q.x, 1.0 - q.y), 0.001, 0.999); }
float cross2(vec2 a, vec2 b) { return a.x * b.y - a.y * b.x; }
float bell(float x, float c, float w) { x = (x - c) / w; return exp(-x * x); }
mat2 turn(float a) { float c = cos(a), s = sin(a); return mat2(c, s, -s, c); }
vec3 three(float n) { return fract(sin(vec3(n, n + 17.3, n + 41.9) * 12.9898) * 43758.547); }
// light laid over a picture: what is more than white spills into the other colours
vec3 lit(vec3 c, vec3 l) { return 1.0 - (1.0 - clamp(c, 0.0, 1.0)) * exp(-l); }

// the colours of white light behind the edge of a glass: u 0 blue (at the edge) .. 1 red
vec3 spectrum(float u) { return vec3(0.98 * bell(u, 0.82, 0.20) + 0.28 * bell(u, 0.02, 0.12), 0.62 * bell(u, 0.54, 0.20), 0.95 * bell(u, 0.20, 0.21)); }

// a beam of light shot from a (width w.x) to b (width w.y): white in the middle, ragged and violet at its rim, thin rays beside it. age: ticks since it set out
vec3 beam(vec2 p, vec2 a, vec2 b, vec2 w, float age, float seed) {
    if (age <= 0.0) return vec3(0.0);
    vec2 u = b - a; float l = length(u); u /= l;
    float s = dot(p - a, u) / l, v = cross2(u, p - a), hw = 0.5 * mix(w.x, w.y, clamp(s, 0.0, 1.0)), x = v / hw;
    if (abs(x) > 7.0 || s < -0.05 || s > 1.05) return vec3(0.0);
    float n = rlk_noise(vec2(x * 2.2 + seed * 7.0, seed)), n2 = rlk_noise(vec2(x * 8.0 + seed, s * 2.5 + seed * 3.0));
    float tip = min(age / 0.75, 1.0) * (1.0 - 0.13 * n), on = smoothstep(tip + 0.004, tip - 0.035, s);
    float rim = abs(x) + 0.55 * (n2 - 0.5), body = smoothstep(1.02, 0.72, rim) * on;
    float rays = smoothstep(0.60, 0.80, rlk_noise(vec2(x * 4.0 + seed * 3.0, s * 1.3 + seed))) * exp(-max(abs(x) - 0.8, 0.0) * 0.85) * smoothstep(min(age / 0.9, 1.0) * 1.02, 0.55, s);
    float halo = exp(-max(abs(x) - 0.7, 0.0) * 1.15) * on;
    return HOT * 5.0 * body + MAG * (1.5 * halo + 1.7 * rays) + vec3(0.35, 0.05, 1.0) * 0.8 * bell(x, 1.25, 0.35) * on;
}

// the place at which the white opens first (0 last .. 1 first): the corners, along torn streaks
float tearing(vec2 p) {
    vec2 d = (p - vec2(0.52, 0.55) * S) * vec2(1.0, 1.35);
    float n = 0.55 * rlk_noise(p * vec2(7.0, 16.0) + 5.0) + 0.30 * rlk_noise(p * vec2(19.0, 60.0) + 9.0) + 0.15 * rlk_noise(p * vec2(60.0, 150.0));
    return clamp(length(d) / 0.62, 0.0, 1.2) * 0.72 + 0.42 * n;
}
// the white of a cut over the picture c: open = how far it is torn open (0 whole, 1.2 nothing left)
vec3 whiteout(vec3 c, vec2 p, float open) {
    float f = 1.12 - tearing(p), k = smoothstep(open - 0.02, open + 0.05, f), rim = smoothstep(open - 0.30, open, f);
    c = mix(c, MAG * (0.25 + 1.05 * rlk_luma(c)), 0.55 * rim);
    return mix(lit(c, MAG * (0.5 * rim + 1.9 * rim * rim * rim)), HOT, 0.95 * k);
}

// the table of the cells (picture ult_net, a row for each): xyz of a place in it = x, y in parts of the picture, and what its alpha holds, 0 .. 1.
// middle: the middle of the cell i and the circle round it. corner: its j-th point and the width of the crack from there to the next one
vec3 net(int j, int i) { vec4 b = floor(texelFetch(NetSampler, ivec2(j, i), 0) * 255.0 + 0.5); float g = floor(b.g / 16.0); return vec3(vec2(b.r * 16.0 + g, (b.g - g * 16.0) * 256.0 + b.b) / 4095.0 * NET.y + NET.x, (255.0 - b.a) / 240.0); }
vec3 middle(int i) { return net(0, i) * vec3(1.0, 1.0, NET.w); }
vec3 corner(int i, int j) { return net(2 + j, i) * vec3(1.0, 1.0, NET.z); }
int corners(int i) { return int(texelFetch(NetSampler, ivec2(1, i), 0).r * 255.0 + 0.5); }

int cell_at(vec2 p) { vec2 q = p / S; return int(texelFetch(CellSampler, clamp(ivec2(q * CellSize), ivec2(0), ivec2(CellSize) - 1), 0).r * 255.0 + 0.5); }
// p shaken a little: the cracks are not drawn with a ruler
vec2 rough(vec2 p) { return p + 0.0034 * (vec2(rlk_noise(p * 21.0 + 3.0), rlk_noise(p * 21.0 + 57.0)) - 0.5) + 0.0016 * (vec2(rlk_noise(p * 88.0 + 11.0), rlk_noise(p * 88.0 + 31.0)) - 0.5); }

// the cracks round the cell i as seen from p: x how far beside the nearest one (its half width = its own width times `wide`, `least` at least), y that half width,
// z the way to the next crack towards MID, w that crack's width. n: the direction from the nearest crack to p. side: -1 in the cell, 1 outside of it.
// EDGE: how far the nearest crack's middle line is
float EDGE = 1.0;
vec4 cracks(int i, vec2 p, float wide, float least, out vec2 n, out float side) {
    vec4 o = vec4(1.0, 0.0, 9.0, 0.0); n = vec2(0.0); side = 1.0; EDGE = 1.0; vec2 to = normalize(MID - p); int k = corners(i); vec3 a = corner(i, k - 1);
    for (int j = 0; j < k; j++) {
        vec3 b = corner(i, j); vec2 u = (b.xy - a.xy) * S, q = p - a.xy * S;
        if ((q.y < 0.0) != (q.y < u.y) && (u.x * q.y - u.y * q.x > 0.0) == (u.y > 0.0)) side = -side;
        if (a.z > 0.0) {
            vec2 e = q - u * clamp(dot(q, u) / dot(u, u), 0.0, 1.0); float d = length(e), g = max(a.z * wide, least);
            EDGE = min(EDGE, d); if (d - g < o.x) { o.x = d - g; o.y = g; n = e / max(d, 1.0e-5); }
            float m = cross2(to, u), h = -cross2(q, u) / m, s = -cross2(q, to) / m;
            if (h > 0.0 && h < o.z && s > -0.02 && s < 1.02) { o.z = h; o.w = a.z; }
        }
        a = b;
    }
    return o;
}
// where p lies on a piece (o: its middle) that has flown for f ticks, seen from the middle of the piece and before it flew. Each grows as it comes nearer (k) and turns about an axis
// of its own (u; c is the cosine of that turn). h: its three random numbers. Those from the middle are past the camera first
vec2 flown(vec3 o, vec2 p, float f, vec3 h, out float k, out vec2 u, out float c) {
    vec2 m = (o.xy - O) * S; float go = 0.80 + 0.75 * h.x + 0.9 * exp(-dot(m, m) / 0.012);
    k = 1.0 + go * f * (0.010 + 0.0040 * f); u = vec2(cos(6.283 * h.y), sin(6.283 * h.y)); c = cos(min(f * (0.020 + 0.085 * h.z), 1.36));
    vec2 v = (p - O * S - m * k - normalize(m) * go * f * (0.006 + 0.0016 * f)) * turn((h.x - 0.5) * 0.05 * f) / k;
    return v + u * dot(u, v) * (1.0 / c - 1.0);
}
// the rainbow a crack throws outwards into the cell behind it: wider the farther from the middle. rgb its light, a how much it darkens what is behind it
vec4 rainbow(vec2 p, vec4 c, float seed) {
    float r = length(p - MID), u = (c.z / max(0.012 + 0.16 * r * r, 1.0e-3) - 0.18) / 0.95, k = smoothstep(0.15, 0.34, r) * smoothstep(0.08, 0.40, seed) * clamp(c.w / 0.007, 0.35, 1.0) * (0.60 + 0.65 * rlk_noise(p * 9.0 + seed * 40.0));
    return vec4(spectrum(u) * k, k * smoothstep(-0.25, 0.10, u) * smoothstep(1.55, 0.80, u));
}

const vec3 NODE[4] = vec3[](vec3(0.135, 0.31, 1.0), vec3(0.89, 0.72, 0.62), vec3(0.405, 0.435, 0.30), vec3(0.565, 0.29, 0.30));  // where many cracks meet, how brightly it flares
const vec4 LENS[5] = vec4[](vec4(0.118, 0.355, 0.026, 0.62), vec4(0.250, 0.660, 0.017, 1.00), vec4(0.905, 0.735, 0.027, 0.20), vec4(0.052, 0.420, 0.012, 2.75), vec4(0.965, 0.385, 0.012, 1.00));  // place, half length, direction

// the broken pane at the tick t of the first cut. stay 1 .. 0 takes it away, heat 1 = its cracks are white once more, dark = how much light the picture behind it keeps, light = what else shines on it
vec3 glass(vec2 p, float t, float stay, float heat, float dark, vec3 light) {
    vec2 q = rough(p), n; int i = cell_at(q); vec3 h = three(float(i) + 1.0); float r = length(p - MID), side;
    float cool = smoothstep(10.5, 17.0, t) * (1.0 - heat), hot = max(1.0 - smoothstep(7.0, 13.5, t), heat), rest = mix(1.0, 0.30, smoothstep(13.0, 24.0, t)) * stay;
    float wide = mix(mix(0.30, 0.52, hot), 0.10, cool) * (0.55 + 0.95 * rlk_noise(q * 26.0 + 7.0)) * (1.0 + 0.9 * heat);
    vec4 c = cracks(i, q, wide, PX * mix(0.95, 0.55, cool) * (1.0 + 2.0 * heat), n, side);
    float shift = mix(0.0014, 0.0085, 1.0 - smoothstep(7.0, 15.0, t)) * mix(0.35, 1.0, smoothstep(0.05, 0.25, r)) * stay * (1.0 + 2.5 * heat);
    vec2 at = p + (h.xy * 2.0 - 1.0) * shift + (q - middle(i).xy * S) * (h.z - 0.5) * 3.2 * shift, part = n * shift * 0.22;
    vec3 col = vec3(texture(InSampler, uv_of(at + part)).r, texture(InSampler, uv_of(at)).g, texture(InSampler, uv_of(at - part)).b) * dark;
    // every pane throws back a little light of its own
    float pane = 0.5 + 0.5 * sin(dot(q, turn(h.x * 6.28) * vec2(26.0, 0.0)) + h.y * 6.28);
    col *= 1.0 + (h.z - 0.55) * 0.34 * rest; col = lit(col, vec3(0.75, 0.62, 0.90) * 0.085 * pane * step(0.35, h.y) * rest);
    // the violet film
    float film = 0.66 * (1.0 - smoothstep(6.0, 15.0, t)) + 0.05 * rest + 0.22 * heat, cloud = mix(0.45, 1.15, smoothstep(0.10, 0.62, p.x + 0.25 * p.y)) * (0.60 + 0.75 * rlk_noise(p * vec2(3.0, 5.0) + vec2(-0.06 * t, 2.0)));
    film = clamp(film * cloud, 0.0, 0.88); col = mix(col, MAG * (0.12 + 1.0 * rlk_luma(col)), 0.62 * film); col = lit(col, vec3(0.92, 0.16, 0.74) * 0.36 * film);
    // the rainbow behind the cracks
    vec4 bow = rainbow(q, c, h.x) * max(1.0 - smoothstep(9.5, 16.5, t), heat); col = lit(col * (1.0 - 0.50 * bow.a), bow.rgb * 1.7);
    // the cracks: a white core whose red and blue rims do not lie on each other, a glow; cold they are thin grey-pink hairs
    float free = max(mix(1.0, smoothstep(0.65, 1.25, length((p / S - vec2(0.47, 0.44)) / vec2(0.17, 0.30))), smoothstep(12.0, 17.0, t)), heat);
    vec3 e = vec3(0.0011, 0.0, -0.0011) * dot(n, normalize(p - MID)) * smoothstep(0.1, 0.4, r) * 2.0, line = 1.0 - smoothstep(vec3(-0.35 * c.y), vec3(0.35 * c.y + PX), vec3(c.x) + e * hot);
    vec2 glow = texture(CellSampler, q / S).gb;
    light += PINK * (glow.x * mix(0.05, 1.05, hot * hot) + glow.y * 0.42 * hot * hot) * free * (1.0 + heat);
    // the places where they meet flare up, torn into rays
    for (int k = 0; k < 4 && hot > 0.0; k++) {
        vec2 v = p - NODE[k].xy * S; float d = length(v), m; v /= max(d, 1.0e-5); m = NODE[k].z * hot * (0.40 + 1.5 * pow(rlk_noise(v * 5.0 + float(k) * 7.0 + 20.0), 2.0) + 0.5 * rlk_noise(v * 21.0 + 90.0));
        light += HOT * 3.4 * exp(-d / (0.0125 * m + 0.0010)) + MAG * 1.3 * exp(-d / (0.034 * m + 0.0010));
    }
    col = lit(col, light);
    vec3 cold = mix(vec3(0.80, 0.66, 0.74), vec3(0.95, 0.90, 0.95), 0.35 * h.y); col = mix(col, mix(HOT, cold, cool), line * mix(1.0, mix(0.72, 0.42, smoothstep(17.0, 24.0, t)), cool) * mix(0.16, 1.0, free) * stay);
    // flakes that catch the light like lenses
    for (int k = 0; k < 5; k++) {
        vec2 v = (p - LENS[k].xy * S) * turn(LENS[k].w); float l = LENS[k].z, x = v.x / l, w = l * 0.20 * (1.0 - x * x) * (0.75 + 0.5 * x);
        if (abs(x) < 1.0) col = mix(col, vec3(1.0, 0.97, 0.99), smoothstep(w + PX, w - 2.0 * PX, abs(v.y)) * smoothstep(8.0, 10.0, t) * mix(1.0, 0.55, smoothstep(17.0, 24.0, t)) * stay);
    }
    return col;
}

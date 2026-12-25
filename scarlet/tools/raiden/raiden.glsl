// rlk: the surface of 라이덴's armour (tools/raiden/raiden_kit.mjs writes the marks into the lowest bits of the texels): every texel knows its material, which way
// it is tilted and how worn it is. The light is the game's own; on top of it lacquer, gold and steel mirror a plain sky, texel by texel, so the pixels stay
// whole. `lamp` = the light of the place, `charge` = how strong the lightning is (1 = as painted), `clock` in seconds.
float rlk_rd_hash(vec3 p) { return fract(sin(dot(p, vec3(127.1, 311.7, 74.7))) * 43758.5453); }
float rlk_rd_noise(vec3 p) {
    vec3 i = floor(p), f = fract(p); f = f * f * (3.0 - 2.0 * f);
    return mix(mix(mix(rlk_rd_hash(i), rlk_rd_hash(i + vec3(1, 0, 0)), f.x), mix(rlk_rd_hash(i + vec3(0, 1, 0)), rlk_rd_hash(i + vec3(1, 1, 0)), f.x), f.y),
               mix(mix(rlk_rd_hash(i + vec3(0, 0, 1)), rlk_rd_hash(i + vec3(1, 0, 1)), f.x), mix(rlk_rd_hash(i + vec3(0, 1, 1)), rlk_rd_hash(i + vec3(1, 1, 1)), f.x), f.y), f.z);
}
// One texel. P = its middle from the camera, T and B = the way its columns and rows run (length 1), N = the way the face looks
vec3 rlk_raiden(ivec3 t8, vec3 P, vec3 T, vec3 B, vec3 N, vec3 lamp, float charge, float clock) {
    int m = (t8.r & 1) | ((t8.g & 1) << 1) | ((t8.b & 1) << 2), tu = (t8.r >> 1) & 3, tv = (t8.g >> 1) & 3, worn = (t8.b >> 1) & 3;
    vec3 c = (vec3(t8 & 248) + 4.0) / 255.0, V = normalize(P), n = N;
    if (tu == 1) n += 0.55 * T;
    if (tu == 2) n -= 0.55 * T;
    if (tv == 1) n -= 0.55 * B;
    if (tv == 2) n += 0.55 * B;
    n = normalize(n);
    if (m == 4) {
        // the lightning: a light of its own; a slow run of brighter places goes along it
        float run = rlk_rd_noise(P * 2.3 + vec3(0.0, -clock * 1.7, clock * 0.9)), fine = rlk_rd_noise(P * 9.0 + vec3(clock * 2.0));
        return c * clamp(mix(0.62, 1.12, smoothstep(0.25, 0.8, run)) * (0.92 + 0.16 * fine) * charge, 0.0, 1.6);
    }
    const vec3 L0 = vec3(0.16165, 0.80823, -0.56576), L1 = vec3(-0.16165, 0.80823, 0.56576);
    float d0 = max(0.0, dot(L0, n)), d1 = max(0.0, dot(L1, n)), L = min(1.0, (d0 + d1) * 0.6 + 0.4);
    if (m == 5) return c * (0.30 + 0.72 * L) * lamp;                                      // paper, bone: the light goes a little into it
    if (m == 0) return c * L * lamp;
    vec3 R = reflect(V, n);
    float face = clamp(-dot(V, n), 0.0, 1.0), rim = pow(1.0 - face, 5.0), keep = 1.0 - 0.28 * float(worn);
    // the sky that is mirrored: dark ground, a bright band over the horizon, softer above; and the two lamps of the game
    float sky = 0.10 + 0.55 * smoothstep(-0.12, 0.22, R.y) - 0.18 * smoothstep(0.30, 0.95, R.y);
    float key = max(dot(R, L0), dot(R, L1));
    if (m == 6) return c * (L * 0.96 + 0.16 * smoothstep(0.55, 0.95, key) * keep) * lamp;  // hair, silk
    if (m == 2) {
        vec3 g = c * (0.34 + 0.34 * L + 0.78 * sky * keep) + vec3(1.0, 0.86, 0.60) * (0.34 * smoothstep(0.80, 0.985, key) * keep);
        return g * lamp;
    }
    if (m == 3) return (c * (0.32 + 0.30 * L + 0.72 * sky * keep) + vec3(0.92, 0.94, 1.0) * (0.42 * smoothstep(0.82, 0.99, key) * keep + 0.18 * rim)) * lamp;
    if (m == 7) return (c * (L * 0.92 + 0.22 * sky * keep) + vec3(0.8, 0.82, 0.95) * 0.10 * smoothstep(0.80, 0.98, key) * keep) * lamp;
    // lacquer: its own colour under a clear coat: a broad soft light, a small hard one, and the horizon at the edge
    return (c * (0.06 + 0.86 * L) + vec3(0.88, 0.86, 1.0) * ((0.03 + 0.46 * rim) * sky + 0.30 * smoothstep(0.93, 0.998, key) + 0.13 * smoothstep(0.62, 0.97, key)) * keep) * lamp;
}
// One pixel. `at` = the place on the sheet in texels, `pos` = the place in the world from the camera; ux, uy and dx, dy = how much both change to the next pixel.
// Four spots inside the pixel are lit each for itself and mixed: from afar thin lines neither break nor flicker. (Every patch of the sheet has one more texel
// around it, therefore a spot lies at most one texel away.) Gives the colour and how much of the pixel is covered.
vec4 rlk_raiden_at(sampler2D sheet, vec2 at, vec3 pos, vec2 ux, vec2 uy, vec3 dx, vec3 dy, vec3 lamp, float charge, float clock) {
    float k = ux.x * uy.y - ux.y * uy.x, n = 0.0; k = abs(k) < 1.0e-9 ? 1.0e-9 : k;
    vec3 T = (dx * uy.y - dy * ux.y) / k, B = (dy * ux.x - dx * uy.x) / k, N = normalize(cross(B, T)), Tn = normalize(T), Bn = normalize(B), sum = vec3(0.0);
    if (dot(N, pos) > 0.0) N = -N;
    for (int i = 0; i < 4; i++) {
        vec2 s = i == 0 ? vec2(-0.125, -0.375) : i == 1 ? vec2(0.375, -0.125) : i == 2 ? vec2(0.125, 0.375) : vec2(-0.375, 0.125);
        vec2 spot = floor(at + clamp(ux * s.x + uy * s.y, -1.0, 1.0)), off = spot + 0.5 - at;
        vec4 texel = texelFetch(sheet, ivec2(spot), 0);
        if (texel.a > 0.5) {
            sum += rlk_raiden(ivec3(texel.rgb * 255.0 + 0.5), pos + T * off.x + B * off.y, Tn, Bn, N, lamp, charge, clock);
            n += 1.0;
        }
    }
    return vec4(sum / max(n, 1.0), n * 0.25);
}

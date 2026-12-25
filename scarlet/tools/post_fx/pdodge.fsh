// A perfect dodge: in one frame, the one in which her crimson arrives, the world is dark and grey, high in contrast, only what is nearly white keeps its light, and the coloured warnings of the
// enemy keep their colour; the avatar, painted crimson by the item shader, stands out of it, with red haze about her and red light on the ground beside her.
// Held to tick 9.5, the world comes back until 14; the red goes with her own (tick 12-17).

// the ink she is painted in, by its brightness: the stops of rlk_wine (tools/scarlet_item.fsh). It changes nothing of hers unless another effect below has
const vec3 INK[5] = vec3[5](vec3(0.105, 0.028, 0.046), vec3(0.300, 0.070, 0.112), vec3(0.590, 0.185, 0.255), vec3(0.805, 0.405, 0.450), vec3(0.955, 0.765, 0.750));

vec3 ink(float y) {
    vec3 c = INK[0];
    for (int i = 0; i < 4; i++) c = mix(c, INK[i + 1], clamp((y - rlk_luma(INK[i])) / (rlk_luma(INK[i + 1]) - rlk_luma(INK[i])), 0.0, 1.0));
    return c;
}

void main() {
    float t = rlk_t();
    ivec2 px = ivec2(gl_FragCoord.xy);
    vec4 own = texelFetch(InSampler, px, 0);
    float d = texelFetch(DepthSampler, px, 0).r, asp = OutSize.x / OutSize.y;
    float k = 1.0 - smoothstep(9.5, 14.0, t);                           // the grey world
    float h = 1.0 - smoothstep(12.0, 17.0, t);                          // the red
    if (h <= 0.0) { fragColor = own; return; }
    float body = rlk_her(own.a, d), bits = rlk_bits(own.a, d);
    vec4 at = texelFetch(AtSampler, ivec2(0, 0), 0);
    float size = clamp(at.w - at.z, 0.30, 0.80);
    vec4 more = texelFetch(AtSampler, ivec2(1, 0), 0);
    // a display takes its new look with the client's next tick, the effect is there at once: until her crimson is seen the picture stays as it is (or she would be
    // grey for a moment before she is red). A tick at most: where nothing of her is in the picture the world turns grey without her
    if (more.g <= 0.0 && t < 1.2) { fragColor = own; return; }
    float z0 = more.r * 16.0, z = min(0.05 / max(d, 1.0e-4), 60.0);
    // behind a strong light card there is less of her than half: there a texel of the reeds can look the same, so only where she is
    vec2 off = (texCoord - at.xy) * vec2(asp, 1.0) / size;
    if (own.a >= 0.5 && own.a < 0.85) body = (1.0 - own.a) / 0.89 * (1.0 - smoothstep(0.4, 0.8, length(off))) * (1.0 - smoothstep(0.7, 1.3, abs(z - z0)));

    // the world
    vec3 col = own.rgb;
    float y = rlk_luma(col), hi = max(max(col.r, max(col.g, col.b)), 1.0e-3), lo = min(col.r, min(col.g, col.b));
    // dark and hard, measured by how bright this world is: the night field, the red one and a bright day all become the same dark picture
    float m = clamp(more.b, 0.14, 0.60), v = rlk_grey(col);
    float g = min((0.080 + 0.40 * m) * pow(v / m, 1.45), 0.97 * v);
    vec3 dim = mix(g * mix(vec3(0.985, 0.995, 1.030), vec3(1.030, 1.000, 0.940), smoothstep(0.05, 0.5, g)), col * (g / max(v, 1.0e-3)), 0.05);
    vec2 e = (texCoord - 0.5) * vec2(min(asp, 1.9) / 1.78, 1.0);
    dim *= 1.0 - 0.45 * smoothstep(0.32, 0.85, length(e));
    // a warning, by the colours her signs are painted in, as they are and under the blue of the arena's night: blue (stronger than the moonlit reeds are),
    // a deep violet (more red than green: no moonlight has that; the violet in her blade's arcs and on her dress is paler), yellow; and a red far purer than
    // the red field. The pink of petals and arcs is none, nor is anything farther than 25 blocks (the sky, hills in the haze, water). Only in the arena: the
    // valley has no such warnings, but it has flowers of the same yellow
    float blue = smoothstep(0.02, 0.10, col.b - max(col.r, col.g)) * smoothstep(0.74, 0.90, col.b) * smoothstep(0.36, 0.48, hi - lo);
    float violet = smoothstep(0.16, 0.26, col.b - col.g) * smoothstep(0.50, 0.60, (col.b - col.g) / hi) * smoothstep(0.03, 0.09, col.r - col.g) * smoothstep(0.03, 0.08, col.b - col.r)
        * smoothstep(0.26, 0.38, col.b);
    float gold = smoothstep(0.55, 0.65, col.g / hi) * smoothstep(0.22, 0.34, (min(col.r, col.g) - col.b) / hi) * smoothstep(0.90, 0.96, col.r / max(col.g, 1.0e-3)) * smoothstep(0.70, 0.82, hi);
    float red = (1.0 - smoothstep(0.11, 0.18, max(col.g, col.b) / hi)) * smoothstep(0.92, 1.00, col.r);
    float arena = step(distance(vec2(CameraBlockPos.xz), vec2(880.0, 8.0)), 72.0);
    float warn = max(max(blue, violet), max(gold, red)) * step(0.002, d) * arena;
    dim = mix(dim, col * 0.96, warn);
    col = mix(col, dim, k);

    // her light on the ground beside her, in patches
    vec3 p = vec3((texCoord - vec2(at.x, at.z)) * vec2(asp, 1.0) * 2.0 * z, z - z0);
    p.y += 0.2;
    vec2 s = vec2(p.x, p.z + 1.6 * p.y);
    float patchy = smoothstep(0.30, 0.68, 0.6 * rlk_noise(s * 1.7 + 11.0) + 0.4 * rlk_noise(s * 4.6 - 5.0));
    float lamp = exp(-(p.x * p.x + 1.4 * p.y * p.y + 0.6 * p.z * p.z) / 1.7) * mix(0.25, 1.0, patchy) * h * (1.0 - body) * (1.0 - bits) * (1.0 - warn);
    lamp *= min(8.0 * more.g, 1.0);                                     // (nothing of her to be seen: no light either)
    float yy = rlk_luma(col);
    float lit = 0.85 * (1.0 - exp(-2.41 * yy));                         // (a light ground by day must not glow)
    col = mix(col, lit * vec3(1.00, 0.37, 0.46) + vec3(0.045, 0.006, 0.014), clamp(lamp, 0.0, 0.9) * (1.0 - smoothstep(0.78, 0.95, y)));

    // the haze, behind what is nearer than she is
    vec4 mist = texture(HazeSampler, texCoord);
    float a = smoothstep(z0 - 1.6, z0 - 0.8, z) * (1.0 - smoothstep(10.0, 15.0, t)) * (1.0 - bits) * (1.0 - body);
    mist.gb *= mix(0.35, 1.0, smoothstep(0.8, 2.0, z0));                // (a wall has pushed the camera against her: no scratches all over the picture)
    col = mix(col, ink(0.115), clamp(mist.r * 1.10, 0.0, 0.55) * a);
    col = mix(col, ink(0.062 + 0.215 * mist.a), mist.g * 0.86 * a);
    col = mix(col, ink(0.55), mist.b * 0.65 * a);
    col = mix(col, ink(rlk_luma(own.rgb)), max(body, bits));
    fragColor = vec4(col, 1.0);
}

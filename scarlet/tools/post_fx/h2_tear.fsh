// The view back through the tear of scene h: a jagged hole in the dark that grows smaller as the lens is drawn away from it, then narrow, then shut.
// LEFT, RIGHT: how far the two sides stand off the middle at eleven heights from below to above, in halves of its width. They follow the tear itself (op_rift in tools/op_surf.glsl): two bows, one after the other.
const float LEFT[11] = float[](0.02, -0.16, -0.74, -0.52, -1.00, -0.62, -0.46, -0.80, -0.30, -0.40, 0.03), RIGHT[11] = float[](0.05, 0.36, 0.26, 0.82, 0.55, 0.70, 1.00, 0.52, 0.72, 0.14, 0.06);

float side(float table[11], float v) {
    float x = clamp(v, 0.0, 1.0) * 10.0; int i = min(int(x), 9);
    return mix(table[i], table[i + 1], x - float(i));
}

void main() {
    float t = rlk_t(), x = WAY.x * pow(max(0.0, t + AHEAD), WAY.y) - PASS;            // so far the lens is behind the tear
    vec3 c = texelFetch(InSampler, ivec2(gl_FragCoord.xy), 0).rgb;
    if (x < 0.03) { fragColor = vec4(c, 1.0); return; }
    float shut = 1.0 - smoothstep(SHUT.x, SHUT.y, t), tan40 = 0.8391;
    vec2 p = (texCoord - 0.5) * 2.0 * vec2(OutSize.x / OutSize.y, 1.0) * tan40 * x;       // the point of the plane of the tear that lies here, in blocks from its middle
    float v = p.y / (HIGH * (0.55 + 0.45 * sqrt(shut))) * 0.5 + 0.5, px = 2.0 * tan40 * x / OutSize.y;            // px: a pixel, there
    // the sides are rough in the small as well; the roughness belongs to the tear and grows small with it
    float rough = 0.10 * (rlk_noise(vec2(v * 23.0, 3.0)) - 0.5) + 0.05 * (rlk_noise(vec2(v * 61.0, 7.0)) - 0.5), w = WIDE * shut;
    float a = p.x - w * (side(LEFT, v) + rough), b = w * (side(RIGHT, v) + rough) - p.x, d = min(a, b);           // d: how far inside, in blocks
    if (v <= 0.0 || v >= 1.0 || shut <= 0.0) d = -1.0e3;
    float inside = smoothstep(-0.7 * px, 0.7 * px, d), thick = max(1.1 * px, 0.014);
    // the broken edge: a dark violet rim outside, a thin light on it that breaks off here and there
    float rim = d < 0.0 && d > -1.0e2 ? exp(d / (6.0 * thick)) : 0.0, line = (1.0 - smoothstep(0.4 * thick, 1.2 * thick, abs(d))) * mix(0.35, 1.0, rlk_noise(vec2(v * 17.0, 11.0 + 0.2 * t)));
    vec3 dark = vec3(0.012, 0.008, 0.022) + vec3(0.10, 0.07, 0.19) * rim;
    c = mix(dark, c * (1.0 - 0.35 * exp(-max(d, 0.0) / (5.0 * thick))), inside);
    c += vec3(0.74, 0.70, 0.98) * line * 0.85 * smoothstep(0.03, 0.25, x);
    fragColor = vec4(c + (rlk_hash(gl_FragCoord.xy) - 0.5) / 255.0, 1.0);
}

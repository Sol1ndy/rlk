// The air of the talk after the fight: what lies behind the two is out of focus and dark violet, lanterns and fireflies glow there, petals drift, and the
// moon's light runs along the edge of hair and cloth. SOFT 0 = the wide picture: only the colours.
#ifndef SOFT
#define SOFT 1.0
#endif
#ifndef SHOT
#define SHOT 0.0                     // moves the lights with the cuts
#endif
#ifndef ROSE
#define ROSE 0.0                     // the moon's rose light on the white of her hat (the hat tip; from the bow on: before it the light would lie on her face)
#endif
float far_(vec2 uv) { return 0.05 / max(texture(DepthSampler, uv).r, 1e-5); }
float disc(vec2 d, float r, float s) { return 1.0 - smoothstep(r * (1.0 - s), r, length(d)); }
void main() {
    float t = rlk_t(), asp = OutSize.x / OutSize.y, z = far_(texCoord);
    vec3 c = texture(InSampler, texCoord).rgb;
    vec2 q = vec2(texCoord.x * asp, texCoord.y);
    float back = smoothstep(4.0, 7.0, z);
    if (SOFT > 0.0 && back > 0.0) {
        float R = mix(0.004, 0.0135, smoothstep(5.0, 24.0, z)) * SOFT, n = 0.0, j = rlk_hash(gl_FragCoord.xy) * 6.2832; vec3 b = vec3(0.0);
        for (float i = 0.0; i < 16.0; i++) {
            vec2 uv = texCoord + sqrt((i + 0.5) / 16.0) * R * vec2(cos(i * 2.39996 + j) / asp, sin(i * 2.39996 + j));
            vec3 s = texture(InSampler, uv).rgb; float w = smoothstep(3.6, 5.0, far_(uv)) * (1.0 + 5.0 * pow(rlk_luma(s), 3.0)) + 1e-4; b += s * w; n += w;
        }
        c = mix(c, b / n, back);
    }
    // the background: no green, a haze that grows with the distance, magenta over the reeds and violet above; the moon, its light and the marks
    // of the slabs stay
    float l = rlk_luma(c), keep = max(smoothstep(0.42, 0.72, l) * max(smoothstep(0.02, 0.15, c.r - c.g), smoothstep(0.60, 0.78, l)),
                                      0.8 * smoothstep(0.12, 0.30, c.b - c.g) * smoothstep(0.24, 0.46, l));
    vec3 g = vec3(c.r, mix(c.g, min(c.g, (c.r + c.b) * 0.5), 0.75), c.b), air = mix(vec3(0.37, 0.085, 0.30), vec3(0.125, 0.068, 0.29), smoothstep(0.34, 0.86, texCoord.y));
    g = mix(g * vec3(0.92, 0.80, 0.94), air, 0.05 + 0.43 * smoothstep(7.0, 34.0, z));
    c = mix(c, g, back * (1.0 - keep));
    // the two stand in the moon's rose light
    c *= mix(vec3(1.0), vec3(1.03, 0.90, 0.95), (1.0 - back) * SOFT);
    c = mix(c, c * vec3(1.02, 0.60, 0.70), ROSE * smoothstep(80.0, 98.0, t) * (1.0 - back) * smoothstep(0.40, 0.75, l) * smoothstep(0.32, 0.46, texCoord.y));
    // lanterns far behind and fireflies, both only behind the bodies
    vec3 o = vec3(0.0);
    for (float i = 0.0; i < 2.0 * step(0.5, SOFT); i++) {
        float h = rlk_hash(vec2(i + 1.0, SHOT)), k = rlk_hash(vec2(i + 5.0, SHOT)); vec2 d = q - vec2((i < 1.0 ? 0.05 + 0.17 * h : 0.80 + 0.14 * h) * asp + t * 0.00012, 0.40 + 0.22 * k);
        float e = length(max(abs(d) - vec2(0.008, 0.011), 0.0));      // a window of paper out of focus and its glow
        o += (vec3(1.0, 0.86, 0.62) * (1.0 - smoothstep(0.0, 0.013, e)) * 0.90 + vec3(0.98, 0.42, 0.20) * 0.42 * exp(-e / 0.030) + vec3(0.70, 0.16, 0.24) * 0.16 * exp(-e / 0.09)) * (0.90 + 0.10 * sin(t * 0.23 + i * 2.0));
    }
    for (float i = 0.0; i < 12.0; i++) {
        float h = rlk_hash(vec2(i, SHOT + 20.0)), k = rlk_hash(vec2(i, SHOT + 30.0));
        vec2 d = q - vec2(fract(h + 0.02 * sin(t * 0.021 + i * 2.3) + t * 0.00025 * (k - 0.3)) * asp, 0.22 + 0.62 * k + 0.022 * sin(t * 0.034 + i * 1.7));
        float s = 0.0030 + 0.0040 * rlk_hash(vec2(i, 41.0));
        o += vec3(1.0, 0.80, 0.62) * (disc(d, s, 0.7) + 0.25 * exp(-length(d) / (s * 2.2))) * (0.35 + 0.65 * smoothstep(-0.4, 0.6, sin(t * (0.05 + 0.05 * h) + i * 4.0)));
    }
    c = 1.0 - (1.0 - clamp(c, 0.0, 1.0)) * (1.0 - clamp(o * back, 0.0, 1.0));
    // the moon behind her: a rose edge on what stands before the far background
    float e = 0.0; vec2 px = vec2(1.0 / asp, 1.0) * 0.0052;
    for (int i = 0; i < 6; i++) { float a = float(i) * 0.63; e += step(5.0, far_(texCoord + px * vec2(cos(a), sin(a)))); }
    c += (1.0 - back) * vec3(0.95, 0.40, 0.52) * (e / 6.0) * 0.60 * SOFT * (0.35 + rlk_luma(c));
    // petals: small ones behind, two large soft ones before the lens
    for (float i = 0.0; i < 7.0; i++) {
        float h = rlk_hash(vec2(i, 51.0)), k = rlk_hash(vec2(i, 52.0)), big = i < 1.0 ? 0.021 : 0.0052 + 0.0055 * k, v = 0.0021 + 0.0022 * h;
        vec2 at = vec2(fract(h + t * v) * (asp + 0.3) - 0.15, fract(k + 0.3 - t * v * (0.35 + 0.3 * k)) * 1.2 - 0.1) + vec2(0.0, 0.02 * sin(t * 0.06 + i)), d = q - at;
        float a = t * (0.03 + 0.04 * h) + i; d = vec2(d.x * cos(a) + d.y * sin(a), (-d.x * sin(a) + d.y * cos(a)) / max(0.3, abs(cos(t * 0.05 + i * 2.0))));
        float m = disc(d * vec2(1.0, 1.5), big, i < 1.0 ? 0.65 : 0.3) * (i < 1.0 ? 0.55 : 0.85) * (i < 3.0 ? 1.0 : back);
        c = mix(c, vec3(0.95, 0.36, 0.52), m);
    }
    fragColor = vec4(c, 1.0);
}

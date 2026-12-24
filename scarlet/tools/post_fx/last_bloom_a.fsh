// The glow of the flower (last_bloom), a small picture, first half: across. Only bright crimson (redder than the reeds, which have no blue in them) and white.
vec3 light(vec3 c) {
    float w = min(c.r, min(c.g, c.b));
    return c * max(smoothstep(0.35, 0.80, c.r) * smoothstep(0.02, 0.12, c.b - c.g), smoothstep(0.45, 0.85, w));
}
void main() {
    vec3 s = vec3(0.0); float w = 0.0;
    for (int i = -12; i <= 12; i++) {
        float x = float(i) / 12.0, k = exp(-2.8 * x * x) + 1.6 * exp(-22.0 * x * x);
        for (int j = 0; j < 2; j++) { s += light(texture(InSampler, texCoord + vec2(x * 0.115 * InSize.y / InSize.x, (float(j) - 0.5) / 360.0)).rgb) * k; w += k; }
    }
    fragColor = vec4(sqrt(s / w), 1.0);          // (the root: finer steps in the dark, no bands on the black ground)
}

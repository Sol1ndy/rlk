// The actor's sword goes out (the ending, 593): a cold star where it was, a thin line of light along it, splinters of light that rise and go out.
void main() {
    float t = rlk_t(), asp = OutSize.x / OutSize.y;
    vec3 c = texture(InSampler, texCoord).rgb, l = vec3(0.0);
    vec2 p = (texCoord - vec2(0.545, 0.80)) * vec2(1.0, 1.0 / asp);
    float r = length(p), k = exp(-t * 0.42);
    // the star: a round core and four rays, the long ones along the blade
    l += vec3(0.86, 0.95, 1.0) * k * (0.0011 / (r * r + 0.0004) + 0.5 * exp(-abs(p.x) * 420.0) * exp(-abs(p.y) * 14.0) + 0.35 * exp(-abs(p.y) * 620.0) * exp(-abs(p.x) * 22.0));
    // the splinters: small upright glints, each on its own way up
    for (int i = 0; i < 26; i++) {
        float h = rlk_hash(vec2(float(i), 3.0)), g = rlk_hash(vec2(float(i), 8.0)), w = rlk_hash(vec2(float(i), 5.0)), s = 1.0 + 1.6 * w, a = clamp(t / (8.0 + 8.0 * g), 0.0, 1.0);
        vec2 q = p - vec2((h - 0.5) * 0.05 * (1.0 + 2.2 * a), (g - 0.55) * 0.26 + 0.10 * a * (0.5 + w));
        float d = length(q * vec2(1.0, 0.42)) * 1.0;
        l += mix(vec3(0.55, 0.84, 1.0), vec3(1.0), w * w) * (1.0 - a) * (1.0 - a) * smoothstep(0.0026 * s, 0.0, d) * (0.7 + 0.6 * sin(t * 1.9 + h * 30.0));
    }
    fragColor = vec4(1.0 - (1.0 - c) * exp(-l * smoothstep(0.0, 0.6, t + 0.6)), 1.0);
}

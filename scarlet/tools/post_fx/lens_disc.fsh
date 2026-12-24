// The lens of the scenes, second pass: every spot of light opens into a disc; what is in focus has no part in it, so it does not smear into its surroundings.
const int N = 32;

void main() {
    vec4 c = texture(SmallSampler, texCoord);
    vec2 k = vec2(InSize.y / InSize.x, 1.0) * RADIUS * max(c.a, 0.4);
    vec3 s = vec3(0.0);
    float n = 1e-4;
    for (int i = 0; i < N; i++) {
        float a = float(i) * 2.3999632, r = sqrt((float(i) + 0.5) / float(N));
        vec4 p = texture(SmallSampler, texCoord + k * r * vec2(cos(a), sin(a)));
        float y = rlk_luma(p.rgb), w = smoothstep(0.0, 0.5, p.a / max(c.a, 0.4)) * (1.0 + 5.0 * y * y * y);
        s += p.rgb * w;
        n += w;
    }
    fragColor = vec4(s / n, 1.0);
}

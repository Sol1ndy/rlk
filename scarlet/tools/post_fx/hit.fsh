// Being hit: a ragged red edge, the colours part at the rim, a short rush and jolt. Gone after 6 ticks.
const vec3 RED = vec3(0.440, 0.085, 0.090);
const vec2 C = vec2(0.5, 0.5);
const float WIDTH = 0.030, SPLIT = 0.0036, LEN = 0.026, ZOOM = 0.015, JOLT = 0.0080, END = 6.0;
const int N = 12;

void main() {
    float t = rlk_t();
    float k = 1.0 - smoothstep(1.5, END, t);
    if (k <= 0.0) { fragColor = vec4(texture(InSampler, texCoord).rgb, 1.0); return; }
    float asp = OutSize.y / OutSize.x;
    vec2 d = texCoord - C;
    float r = max(length(d * vec2(1.0, asp)), 1.0e-4);
    vec2 n = d / r;
    vec2 uv = C + d / (1.0 + ZOOM * k) + vec2(0.35, 1.0) * JOLT * cos(t * 3.3) * exp(-t * 0.6);
    float m = LEN * (1.0 - smoothstep(1.0, END - 1.0, t)) * clamp((r - 0.12) / 0.38, 0.0, 1.35);
    float s = SPLIT * k * smoothstep(0.15, 0.55, r);
    float j = rlk_hash(gl_FragCoord.xy);
    vec3 col = vec3(0.0);
    for (int i = 0; i < N; i++) {
        vec2 q = uv + n * m * ((float(i) + j) / float(N) - 0.5);
        col += vec3(texture(InSampler, clamp(q + n * s, 0.001, 0.999)).r, texture(InSampler, clamp(q, 0.001, 0.999)).g, texture(InSampler, clamp(q - n * s, 0.001, 0.999)).b);
    }
    col /= float(N);
    // the red: thick and thin along the rim, torn on its inner side
    vec2 e = min(texCoord, 1.0 - texCoord) * vec2(1.0, asp);
    float rag = 0.55 + 0.95 * rlk_noise(texCoord * vec2(7.0, 5.0) + 3.7) + 0.35 * rlk_noise(texCoord * vec2(31.0, 23.0));
    float f = exp(-min(e.x, e.y) / (WIDTH * rag * (0.75 + 0.25 * k)));
    f = max(f, 0.9 * exp(-(e.x + e.y) / (WIDTH * 3.2 * rag))) * k;
    col = col * (1.0 - 0.90 * f) + RED * f * (0.80 + 0.35 * rlk_luma(col));
    fragColor = vec4(col, 1.0);
}

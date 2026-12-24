// Little health left: the corners and the sides of the picture beat red once in 20 ticks (8 up, 12 down). The middle stays as it is.
const vec3 RED = vec3(0.650, 0.165, 0.185);

void main() {
    float t = rlk_t();
    vec3 col = texture(InSampler, texCoord).rgb;
    float q = mod(t, 20.0);
    float beat = q < 8.0 ? smoothstep(0.0, 8.0, q) : 1.0 - smoothstep(8.0, 20.0, q);
    beat = mix(0.38, 1.0, beat) * smoothstep(0.0, 6.0, t);
    float asp = OutSize.y / OutSize.x;
    vec2 e = min(texCoord, 1.0 - texCoord) * vec2(1.0, asp);
    float rag = 0.72 + 0.56 * rlk_noise(texCoord * vec2(9.0, 6.0) + 11.3);
    float f = max(0.97 * exp(-(e.x + e.y) / (0.135 * rag)), 0.72 * exp(-min(e.x, e.y) / (0.023 * rag))) * beat;
    f *= smoothstep(0.02, 0.10, f);
    col = col * (1.0 - 0.86 * f) + RED * f * (0.90 + 0.5 * rlk_luma(col));
    fragColor = vec4(col, 1.0);
}

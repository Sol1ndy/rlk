// The slow second (scene b, B20). Within five ticks a quarter of the colour goes and the edges darken, in the last four of LEN both come back; nothing else.
void main() {
    float t = rlk_t(), k = smoothstep(0.0, 5.0, t) * (1.0 - smoothstep(LEN - 4.0, LEN, t));
    vec3 c = texelFetch(InSampler, ivec2(gl_FragCoord.xy), 0).rgb;
    if (k > 0.0) {
        c = mix(c, vec3(rlk_luma(c)), 0.25 * k) * (1.0 - 0.36 * k * smoothstep(0.28, 0.74, length((texCoord - 0.5) * vec2(1.0, 0.92))));
        c += (rlk_hash(gl_FragCoord.xy) - 0.5) / 255.0;
    }
    fragColor = vec4(c, 1.0);
}

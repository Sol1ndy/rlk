// The lens is thrown back (`last` 7 .. 17: nine blocks in ten ticks): the outer half of the picture is drawn out along the way, strong at once, nothing at tick 10;
// in the first three ticks the edges are pushed violet. The middle third stays sharp. Reads: at most 15.
void main() {
    float t = rlk_t(), asp = OutSize.x / OutSize.y, k = max(0.0, 1.0 - t * 0.1);
    vec2 d = texCoord - 0.5; float r = length(d * vec2(asp, 1.0)), m = k * k * smoothstep(0.24, 0.80, r);
    vec3 c = texture(InSampler, texCoord).rgb;
    if (m > 0.002) {
        // the streaks: some directions are drawn out longer than others, and they are not the same from one moment to the next (a walk round a circle in the
        // noise: no seam)
        vec2 a = d * vec2(asp, 1.0) / r; float n = rlk_noise(a * 23.0 + 60.0 + floor(t * 1.5) * 7.0) * 0.6 + rlk_noise(a * 71.0 + 160.0 + floor(t * 1.5) * 5.0) * 0.4;
        float len = m * (0.10 + 0.26 * n * n), j = fract(52.98292 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715)))), w = 1.0; vec3 s = c;
        for (int i = 0; i < 14; i++) {
            float u = (float(i) + j) / 14.0, q = 1.0 - 0.6 * u; vec3 e = texture(InSampler, 0.5 + d * (1.0 - len * u)).rgb; q *= 0.35 + 1.6 * rlk_luma(e); s += e * q; w += q;
        }
        c = mix(c, s / w, min(1.0, m * 6.0));
    }
    float v = max(0.0, 1.0 - t / 3.0) * smoothstep(0.36, 1.00, r);
    fragColor = vec4(rlk_screen(c * (1.0 - 0.25 * v), vec3(0.34, 0.12, 0.70) * 0.40 * v), 1.0);
}

// Straight from above (`last` 30 .. 37): the dark closes in on the ring from the outside, a little at first, more as the lens falls. From tick 3 on the eight rush to
// the middle and the picture is drawn toward its middle, more and more until tick 7, and stands still at 7.5. The eight themselves stay sharp. Reads: at most 15.
void main() {
    float at = rlk_t(), t = at - 3.0, asp = OutSize.x / OutSize.y, k = pow(clamp(t * 0.25, 0.0, 1.0), 1.5) * clamp((4.5 - t) * 2.0, 0.0, 1.0);
    vec2 d = texCoord - 0.5; float r = length(d * vec2(asp, 1.0)), m = k * smoothstep(0.27, 0.72, r);
    vec3 c = texture(InSampler, texCoord).rgb;
    if (m > 0.002) {
        vec2 a = d * vec2(asp, 1.0) / r; float n = rlk_noise(a * 21.0 + 60.0 + r * 1.6 + t * 0.6) * 0.6 + rlk_noise(a * 69.0 + 160.0 + r * 2.8 + t * 1.1) * 0.4;
        float len = m * (0.12 + 0.30 * n * n), j = fract(52.98292 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715)))), w = 1.0; vec3 s = c;
        for (int i = 0; i < 14; i++) {
            float u = (float(i) + j) / 14.0, q = 1.0 - 0.5 * u; vec3 e = texture(InSampler, 0.5 + d * (1.0 - len * u)).rgb; q *= 0.35 + 1.6 * rlk_luma(e); s += e * q; w += q;
        }
        c = mix(c, s / w, min(1.0, m * 5.0)) * (1.0 + m * (n - 0.45) * 0.7);
    }
    float near = clamp(t * 0.25, 0.0, 1.0);
    fragColor = vec4(c * (1.0 - 0.94 * smoothstep(mix(0.44, 0.34, near), mix(0.90, 0.80, near), r)), 1.0);
}

// The flower of light seen from straight above on black ground (`last` 37 .. 53): a soft glow round what is crimson or white, laid on the dark beside it, so
// the flower itself stays crisp; over ticks 4 .. 10, as the petals open, one light pulse runs outward through them; at 13, as the flower flies apart, a thin
// ring of light runs out of the picture in three ticks. Reads: 2 (and the two small pictures of the glow).
void main() {
    float t = rlk_t(), asp = OutSize.x / OutSize.y, px = OutSize.y / 1080.0;
    // the heart of the flower in the picture (from below): a little under the middle, a little over it once the lens has gone up
    vec2 d = (texCoord - vec2(0.5, mix(0.468, 0.540, smoothstep(13.0, 15.0, t)))) * vec2(asp, 1.0); float r = length(d);
    vec3 c = texture(InSampler, texCoord).rgb, glow = texture(GlowSampler, texCoord).rgb; glow *= glow;
    float l = max(c.r, max(c.g, c.b)), on = smoothstep(0.0, 0.6, t);
    c = rlk_screen(c, glow * on * mix(0.62, 0.10, smoothstep(0.06, 0.50, l)));
    // the pulse
    float u = clamp((t - 4.0) / 6.0, 0.0, 1.0), p = exp(-pow((r - 0.06 - 0.54 * pow(u, 1.2)) / (0.045 + 0.05 * u), 2.0)) * smoothstep(0.0, 0.15, u) * (1.0 - smoothstep(0.60, 1.0, u));
    c = min(c * (1.0 + 0.34 * p), 1.0) + vec3(0.070, 0.010, 0.022) * p * (1.0 - l);
    // the ring
    float v = (t - 13.0) / 3.0;
    if (v > 0.0 && v < 1.0) {
        float far = 0.16 + 1.05 * (1.0 - pow(1.0 - v, 1.7)), e = abs(r - far), fade = smoothstep(0.0, 0.06, v) * (1.0 - v * v);
        float a = atan(d.y, d.x) * 7.0, thin = 0.55 + 0.45 * rlk_noise(vec2(a, 3.0)) ;
        c = rlk_screen(c, (vec3(1.0, 0.86, 0.90) * (1.0 - smoothstep(1.0, 2.6, e * OutSize.y / px)) * thin + vec3(1.0, 0.22, 0.38) * 0.36 * exp(-e / 0.016) + vec3(0.9, 0.10, 0.24) * 0.16 * exp(-max(0.0, far - r) / 0.09) * step(r, far)) * fade);
    }
    fragColor = vec4(c + (rlk_hash(gl_FragCoord.xy) - 0.5) / 255.0, 1.0);
}

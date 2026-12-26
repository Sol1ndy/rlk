// While the bolt stands on the spear (scene a, A5a) the light belongs to what is near: what lies farther than nine blocks from the lens darkens, but for the light itself. In the first ticks
// a thin flash runs level across the picture through the spear's tip (TIP: its place from the upper left corner), white and brightest there, a point at both its ends.
void main() {
    float t = rlk_t(), z = 0.05 / max(texture(DepthSampler, texCoord).r, 1.0e-5); vec3 c = texelFetch(InSampler, ivec2(gl_FragCoord.xy), 0).rgb;
    float shines = max(smoothstep(0.78, 0.95, rlk_luma(c)), smoothstep(0.12, 0.28, min(c.r, c.b) - c.g) * smoothstep(0.45, 0.75, c.b));
    c *= 1.0 - 0.38 * smoothstep(0.0, 1.0, t) * smoothstep(7.0, 11.5, z) * (1.0 - shines);
    float on = smoothstep(0.0, 0.4, t) * (1.0 - smoothstep(3.0, 6.5, t)); on *= t > 1.7 && t < 2.3 ? 0.4 : 1.0;          // it falters once
    if (on > 0.0) {
        float k = floor(t * 0.8), x = (texCoord.x - TIP.x) * OutSize.x / OutSize.y, a = abs(x) / (0.98 - 0.16 * rlk_hash(vec2(k, x > 0.0 ? 3.0 : 8.0))), d = abs(1.0 - texCoord.y - TIP.y);
        float along = max(0.0, 1.0 - a) * (0.75 + 0.5 * rlk_noise(vec2(x * 4.0 + 7.0, k * 5.0))), px = 1.0 / OutSize.y, w = 0.0034 * sqrt(along) * (0.4 + 0.6 * on);
        c = rlk_screen(c, vec3(0.72, 0.50, 1.0) * 0.35 * exp(-max(d - w, 0.0) / (0.0012 + 1.6 * w)) * smoothstep(0.0, 0.25, along) * on);
        c = mix(c, vec3(1.0, 0.96, 1.0), smoothstep(w + px, max(w - px, 0.0), d) * smoothstep(0.0, 0.10, along) * on);
    }
    fragColor = vec4(c, 1.0);
}

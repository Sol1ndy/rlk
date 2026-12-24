// The sky of the fight in the air: everything farther than the two bodies becomes a violet sky with clouds that stream past, so nothing in the picture
// tells how high they are. SHOT changes the clouds with the cuts; MOON lets the field's moon through, which the scene has set that many blocks away.
#ifndef SHOT
#define SHOT 0.0
#endif
#ifndef FLOW
#define FLOW vec2(0.010, 0.030)      // the way the clouds stream, picture heights a tick
#endif
#ifndef MOON
#define MOON 0.0
#endif
#ifndef SKYLINE
#define SKYLINE 0.0                  // how high the dark tree tops stand at the lower edge, share of the height
#endif
float fbm(vec2 p) { return rlk_noise(p) * 0.52 + rlk_noise(p * 2.1 + 7.3) * 0.27 + rlk_noise(p * 4.3 + 19.1) * 0.14 + rlk_noise(p * 8.9 + 31.7) * 0.07; }
vec3 petal(vec2 q, float t, float i) {
    float h = rlk_hash(vec2(i, SHOT + 3.0)), g = rlk_hash(vec2(i, SHOT + 9.0)), big = i < 2.0 ? 0.030 : 0.006 + 0.010 * g;
    vec2 at = vec2(fract(h + FLOW.x * t * (1.5 + g) * 0.6) * 2.2 - 0.2, 1.15 - fract(g + FLOW.y * t * (0.9 + h)) * 1.3);
    vec2 d = q - at; float a = t * (0.10 + 0.13 * h) + i * 2.0; d = vec2(d.x * cos(a) + d.y * sin(a), (-d.x * sin(a) + d.y * cos(a)) / max(0.25, abs(cos(t * 0.17 + i))));
    float r = length(d * vec2(1.0, 1.5)) / big;
    return vec3(1.0 - smoothstep(i < 2.0 ? 0.35 : 0.8, 1.0, r)) * (i < 2.0 ? 0.45 : 0.9);
}
void main() {
    float t = rlk_t(), asp = OutSize.x / OutSize.y;
    vec3 c = texture(InSampler, texCoord).rgb;
    float z = 0.05 / max(texture(DepthSampler, texCoord).r, 1e-5);
    vec2 q = vec2(texCoord.x * asp, texCoord.y), w = q + FLOW * t + SHOT * vec2(3.7, 5.1);
    float a = fbm(w * vec2(1.3, 1.9) + fbm(w * 1.1) * 0.9), b = fbm(w * vec2(2.4, 3.6) * 1.2 + FLOW * t * 0.8 + 11.0);
    vec3 s = mix(vec3(0.400, 0.235, 0.392), mix(vec3(0.290, 0.149, 0.278), vec3(0.200, 0.078, 0.251), smoothstep(0.45, 1.0, texCoord.y)), smoothstep(-0.1, 0.55, texCoord.y));
    s = mix(s, vec3(0.50, 0.27, 0.45), smoothstep(0.42, 0.78, a) * 0.75); s = mix(s, vec3(0.135, 0.055, 0.205), smoothstep(0.48, 0.80, b) * 0.62);
    s += vec3(0.30, 0.10, 0.22) * pow(smoothstep(0.52, 0.86, a), 2.0) * 0.5;
    if (SKYLINE > 0.0) {       // blurred tree tops far below: dark blue, a few red crowns
        float x = q.x + FLOW.x * t * 0.35 + SHOT, h = SKYLINE * (0.45 + 0.5 * rlk_noise(vec2(x * 2.3, 1.0)) + 0.25 * rlk_noise(vec2(x * 9.0, 2.0)));
        float red = smoothstep(0.50, 0.66, rlk_noise(vec2(x * 3.1, q.y * 3.0 + 4.0)));
        s = mix(s, mix(vec3(0.075, 0.055, 0.170), vec3(0.42, 0.045, 0.13), red * 0.85) * (0.7 + 0.6 * rlk_noise(q * 26.0 + vec2(FLOW.x * t * 9.0, 0.0))), (1.0 - smoothstep(h - 0.05, h + 0.02, texCoord.y)) * 0.92);
    }
    // thin violet streaks and a few specks of light that rush by
    float k = floor(q.y * 90.0), h = rlk_hash(vec2(k, SHOT)), x = fract(q.x * 0.55 + h * 7.0 + t * 0.05 * (0.5 + h));
    s += vec3(0.80, 0.16, 0.45) * step(0.955, h) * smoothstep(0.0, 0.25, x) * (1.0 - smoothstep(0.25, 0.5, x)) * (1.0 - abs(fract(q.y * 90.0) - 0.5) * 2.0) * 0.5;
    if (MOON > 0.0) s = mix(s, max(s, c), (1.0 - smoothstep(3.0, 4.0, abs(z - MOON))) * smoothstep(0.62, 0.68, texCoord.y));   // (the field at that distance lies below)
    float far = smoothstep(4.2, 4.8, z) * (1.0 - smoothstep(0.55, 0.75, rlk_luma(c)) * step(z, 16.0));
    c = mix(c, s, far);
    // the light of the sky along the edges of the bodies
    float e = 0.0; vec2 px = vec2(1.0 / asp, 1.0) * 0.0045;
    for (int i = 0; i < 6; i++) { float g = float(i) * 0.63 - 0.2; e += step(4.6, 0.05 / max(texture(DepthSampler, texCoord + px * vec2(cos(g), sin(g))).r, 1e-5)); }
    c += (1.0 - far) * vec3(0.62, 0.20, 0.34) * smoothstep(0.0, 1.0, e / 6.0) * 0.55 * (0.35 + rlk_luma(c));
    vec3 p = vec3(0.0); for (float i = 0.0; i < 9.0; i++) p += petal(q, t, i);
    c = mix(c, vec3(0.98, 0.42, 0.60), clamp(p.r, 0.0, 1.0));
    fragColor = vec4(c, 1.0);
}

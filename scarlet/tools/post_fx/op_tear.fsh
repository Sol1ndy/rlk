// The torn frame between two shots (scene a, A5a to A5b): three still pictures, a tick each. The picture hangs apart along two rips that run aslant across it, grey, a little nearer and
// doubled sideways; then otherwise, and less; in the third it is nearly home. From 3 on it is as it is.
const vec4 RIP[2] = vec4[](vec4(0.690, 0.21, 0.062, 3.0), vec4(0.300, -0.13, 0.050, 19.0));              // height in the middle of the picture, how it climbs to the right, how crooked it is, chance
const vec2 AWAY[9] = vec2[](vec2(0.046, 0.012), vec2(-0.036, -0.004), vec2(0.018, -0.020),                 // the pieces from below to above, in each of the three pictures
                            vec2(-0.034, -0.008), vec2(0.028, 0.006), vec2(-0.040, 0.010), vec2(0.007, 0.0), vec2(-0.005, 0.0), vec2(0.009, 0.0));
const vec4 IS[3] = vec4[](vec4(1.14, 0.97, 0.020, 1.0), vec4(1.10, 0.82, 0.012, 0.7), vec4(1.03, 0.36, 0.003, 0.25));   // how near, how grey, how far the double stands beside it, how far the rips gape

float crooked(float x, float s) { float i = floor(x), f = x - i; return mix(rlk_hash(vec2(i, s)), rlk_hash(vec2(i + 1.0, s)), f) - 0.5; }

void main() {
    float t = rlk_t();
    if (t >= 3.0) { fragColor = vec4(texelFetch(InSampler, ivec2(gl_FragCoord.xy), 0).rgb, 1.0); return; }
    int n = int(max(t, 0.0)), piece = 0; vec4 is = IS[n]; float gap = 0.0, edge = 0.0, px = 1.0 / OutSize.y;
    for (int i = 0; i < 2; i++) {
        vec4 r = RIP[i]; float x = texCoord.x, d = texCoord.y - r.x - r.y * (x - 0.5) - r.z * crooked(x * 7.0, r.w) - 0.3 * r.z * crooked(x * 29.0, r.w + 1.0) - 0.004 * crooked(x * 160.0, r.w + 2.0);
        float w = 0.0062 * is.w * max(0.0, 0.35 + 1.9 * crooked(x * 5.0, r.w + 4.0));          // the rip gapes here and is shut there
        if (d > 0.0) piece++;
        gap = max(gap, smoothstep(w + px, w, abs(d)) * step(0.0005, w)); edge = max(edge, smoothstep(w + 0.0045, w + 0.001, d) * step(0.0, d) * smoothstep(0.0, 0.004, w));
    }
    vec2 uv = clamp(0.5 + (texCoord - 0.5) / is.x + AWAY[3 * n + piece], 0.001, 0.999);
    vec3 a = texture(InSampler, uv).rgb, b = texture(InSampler, clamp(uv + vec2(is.z, 0.0), 0.001, 0.999)).rgb;
    float g = mix(rlk_luma(a), rlk_luma(b), is.z > 0.005 ? 0.36 : 0.0); g = clamp((g - 0.05) * 1.35 + 0.10, 0.0, 1.0);
    vec3 c = mix(a, g * vec3(0.98, 0.95, 1.0), is.y);
    c = mix(c, vec3(0.80, 0.77, 0.84), 0.75 * edge * is.w);
    fragColor = vec4(mix(c, vec3(0.030, 0.022, 0.050), gap), 1.0);
}

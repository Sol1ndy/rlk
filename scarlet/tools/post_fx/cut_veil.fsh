// The golden crossing cut: for 5 ticks a light pink veil lies over the edge of the picture and the colours part there; the middle stays as it is.
const vec3 PINK = vec3(1.000, 0.560, 0.900), DEEP = vec3(0.560, 0.150, 0.420);
const float SPLIT = 0.0085, END = 5.0;

void main() {
    float t = rlk_t();
    float k = (1.0 - smoothstep(1.5, END, t)) * (0.6 + 0.4 * smoothstep(0.0, 1.0, t));
    if (k <= 0.0) { fragColor = vec4(texture(InSampler, texCoord).rgb, 1.0); return; }
    float asp = OutSize.y / OutSize.x;
    vec2 d = (texCoord - 0.5) * vec2(1.0, asp);
    float r = length(d);
    vec2 n = d / max(r, 1.0e-4) / vec2(1.0, asp);
    float e = smoothstep(0.24, 0.62, r);
    vec2 s = n * SPLIT * k * smoothstep(0.16, 0.55, r);
    vec3 col = vec3(texture(InSampler, clamp(texCoord + s, 0.001, 0.999)).r, texture(InSampler, texCoord).g, texture(InSampler, clamp(texCoord - s, 0.001, 0.999)).b);
    // the veil: thin and thick in streaks that run outward, light over what is dark, never over what is bright
    float an = atan(d.y, d.x);
    float streak = 0.62 + 0.55 * rlk_noise(vec2(an * 9.0 + 20.0, r * 3.0 - t * 0.25)) + 0.20 * rlk_noise(vec2(an * 31.0 + 40.0, r * 5.0));
    float v = clamp(e * streak * k, 0.0, 1.0);
    col += mix(DEEP, PINK, e) * v * 0.52 * (1.0 - 0.75 * rlk_luma(col));
    fragColor = vec4(min(col, vec3(1.0)), 1.0);
}

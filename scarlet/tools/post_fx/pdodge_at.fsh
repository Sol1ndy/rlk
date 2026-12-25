// Where she is in the picture. Texel 0: the middle (x, y), the lowest point, the highest point. Texel 1: her distance / 16, how many of the points hit her / 64,
// how bright the world about her is.
const int NX = 34, NY = 30;
const vec2 A = vec2(0.20, 0.03), B = vec2(0.80, 0.97);

void main() {
    if (rlk_t() > 17.0) { fragColor = vec4(0.0); return; }              // over: nothing is drawn any more
    vec2 mid = vec2(0.0), z = vec2(0.0);
    float n = 0.0, low = 1.0, top = 0.0, all = 0.0, grey = 0.0;
    for (int y = 0; y < NY; y++) for (int x = 0; x < NX; x++) {
        vec2 uv = mix(A, B, (vec2(x, y) + 0.5) / vec2(NX, NY));
        ivec2 p = ivec2(uv * InSize);
        float d = texelFetch(DepthSampler, p, 0).r;
        vec4 c = texelFetch(InSampler, p, 0);
        if (rlk_her(c.a, d) < 0.9) { grey += rlk_grey(c.rgb); all += 1.0; continue; }
        mid += uv; z.x += 0.05 / d; n += 1.0;
        low = min(low, uv.y); top = max(top, uv.y);
    }
    if (n < 0.5) { fragColor = gl_FragCoord.x < 1.0 ? vec4(0.5, 0.45, 0.25, 0.65) : vec4(4.5 / 16.0, 0.0, grey / max(all, 1.0), 1.0); return; }
    fragColor = gl_FragCoord.x < 1.0 ? vec4(mid / n, low, top) : vec4(z.x / n / 16.0, min(n / 64.0, 1.0), grey / max(all, 1.0), 1.0);
}

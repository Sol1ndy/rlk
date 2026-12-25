// The night of the entrance scene, first pass (full size): moonlit navy with the warm lamps and the pink of the cherry kept, a haze that thickens with
// the distance, a thin line of moonlight on the edge of whatever stands before something far.
float rlk_dist(vec2 uv) { float d = texture(DepthSampler, uv).r; return d < 1e-5 ? 400.0 : 0.05 / d; }

void main() {
    vec3 c = texture(InSampler, texCoord).rgb;
    float z = rlk_dist(texCoord);
    float l = rlk_luma(c);
    // night: what is not blue already goes towards moonlit blue-grey, less if it is warm (a lamp), pink (petals, blossom), the olive of bamboo or the green of its leaves
    float warm = smoothstep(0.62, 0.90, c.r) * smoothstep(0.16, 0.34, c.r - c.b);
    float pink = smoothstep(0.05, 0.16, c.r - c.g) * smoothstep(0.0, 0.07, c.b - c.g);
    float olive = smoothstep(0.03, 0.12, min(c.r, c.g) - c.b) * (1.0 - smoothstep(0.0, 0.08, c.r - c.g));
    float leaf = smoothstep(0.025, 0.09, c.g - max(c.r, c.b));
    float k = 0.68 * smoothstep(-0.16, 0.06, max(c.r, c.g * 0.96) - c.b) * (1.0 - 0.85 * warm) * (1.0 - 0.85 * pink) * (1.0 - 0.8 * max(olive, leaf));
    vec3 n = mix(c, l * vec3(0.72, 0.90, 1.32), k);
    n = pow(clamp(n * vec3(0.92, 0.98, 1.04), 0.0, 1.0), vec3(1.16, 1.12, 1.05));
    n = vec3(0.012, 0.030, 0.085) + n * (1.0 - vec3(0.012, 0.030, 0.085));
    // the sky is a deep lit blue, not black: told by its colour, because the moon's halo before it is a card and has a depth
    float air = step(20.0, z) * smoothstep(0.13, 0.20, c.b - c.r) * (1.0 - smoothstep(0.24, 0.70, l));
    n += vec3(0.040, 0.125, 0.200) * air;
    // the moon is white, its clouds stay blue-grey
    n = mix(n, vec3(0.93, 0.975, 1.0), 0.62 * smoothstep(0.58, 0.90, l) * smoothstep(17.0, 20.0, z) * (1.0 - warm) * (1.0 - pink));
    // the haze lifts the dark of the far slopes; the sky and the moon keep their own light
    float far = smoothstep(13.0, 46.0, z) * step(z, 390.0) * (1.0 - smoothstep(0.09, 0.19, l)) * (1.0 - air);
    n = mix(n, vec3(0.150, 0.275, 0.440), 0.52 * far);
    // moonlight on the edges: a neighbour that lies well behind (from above and from the sides, not from below); not on the soft edges of a
    // card, which have nearly the colour of what lies behind them
    if (z < 26.0) {
        vec2 px = vec2(OutSize.y / OutSize.x, 1.0) * 0.0032;
        float gap = 1.2 + 0.10 * z, e = 0.0;
        const vec2 D[5] = vec2[5](vec2(0.0, 1.0), vec2(-0.8, 0.6), vec2(0.8, 0.6), vec2(-1.0, -0.1), vec2(1.0, -0.1));
        for (int i = 0; i < 5; i++) {
            vec2 uv = texCoord + px * D[i];
            vec3 q = abs(texture(InSampler, uv).rgb - c);
            e += (i == 0 ? 1.0 : i < 3 ? 0.85 : 0.6) * step(z + gap, rlk_dist(uv)) * smoothstep(0.05, 0.14, max(q.r, max(q.g, q.b)));
        }
        n = rlk_screen(n, vec3(0.553, 0.702, 0.890) * 0.40 * min(1.0, e * 0.42) * smoothstep(26.0, 16.0, z) * smoothstep(0.45, 0.9, z));
    }
    // a yellow as pure as the ring and the swords of her yellow attacks keeps its colour: the play has this night too, and the signal must not turn pale
    n = mix(n, c, 0.85 * smoothstep(0.60, 0.80, c.r) * smoothstep(0.30, 0.48, min(c.r, c.g) - c.b));
    fragColor = vec4(n, 1.0);
}

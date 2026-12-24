// Which pieces of the glass lie at every small square of the picture while they fly: ult_b.fsh then looks at those alone. The numbers of the first sixteen in the order
// in which they cover each other, 255 = no more: four of them in each quarter of this picture, from left to right.
void main() {
    float f = rlk_t() - 2.0; fragColor = vec4(1.0);
    if (f < 0.55 || f > 15.55) return;
    ivec2 at = ivec2(gl_FragCoord.xy); int first = at.x / TILES.x * 4, got = 0;
    vec2 p = (vec2(at.x % TILES.x, at.y) + 0.5) / vec2(TILES), u, n; p = vec2(p.x, 1.0 - p.y) * S; float k, c, side;
    for (int i = 0; i < N && got < first + 4; i++) {
        vec3 o = middle(i); vec2 v = flown(o, p, f, three(float(i) + 1.0), k, u, c); float near = (0.5 * length(S / vec2(TILES)) + GLOW) / (k * c) + 0.004;      // (0.004: how far rough() moves a rim)
        if (length(v) > o.z + near) continue;
        vec4 e = cracks(i, o.xy * S + v, 0.0, 0.0, n, side);
        if (side > 0.0 && e.x > near) continue;
        if (got >= first) fragColor = mix(fragColor, vec4(float(i) / 255.0), vec4(equal(ivec4(got - first), ivec4(0, 1, 2, 3))));
        got++;
    }
}

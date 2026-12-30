// The sea of 「the strength」, painted small (it is soft anyway): rgb the water, a = there is water here
//@use c5_sea_
void main() {
    c5_begin();
    vec3 eye = EYE;
    c5_see(eye.y);
    vec3 d = normalize(c5_way(c5_at(texCoord)));
    fragColor = vec4(0.0);
    if (up < 0.002 || d.y > 0.80) return;
    // the crest against the sky is a line, not what the steps below happen to hit: where the ray passes over it, and how high above it
    vec3 f = d / max(length(d.xz), 1.0e-4);
    float reach = 60.0;
    // (the front is bent, c5_sea_.fsh: -0.0030 z z. Without its slope the steps overshoot at the wide edges of the picture and find a front high in the sky)
    for (int i = 0; i < 4; i++) { vec2 p = eye.xz + f.xz * reach; reach -= wall(p).x / max(f.x + 0.0060 * (p.y + 6.0) * f.z, 0.25); }
    vec3 top = eye + f * reach;
    float high = wall(top.xz).y, fuzz = wave_at(vec2(top.z / 23.0, 0.31 + gone * 0.0016)).g, over = top.y - high - 0.55 * fuzz * up, px = max(fwidth(top.y), 1.0e-3);
    float s = 7.0, was = 0.0, hit = -1.0;
    if (d.y < -0.002 && eye.y / -d.y < 8.0) hit = eye.y / -d.y;
    else {
        float k = 1.055;
        for (int i = 0; i < 56; i++) {
            vec3 q = eye + d * s;
            if (q.y < sea(q.xz)) { hit = s; break; }
            was = s;
            s *= k;
            if (s > 135.0) break;
        }
        if (hit > 0.0) for (int i = 0; i < 7; i++) { float m = 0.5 * (was + hit); vec3 q = eye + d * m; if (q.y < sea(q.xz)) hit = m; else was = m; }
        else if (d.y < 0.0) hit = min(eye.y / -d.y, 160.0);
    }
    float back = reach * length(f) - 0.2;
    if (d.y > 0.0) {
        if (over > px) {                                             // what the wind tears off the crest: thin, drawn out along it
            float a = up * exp(-over / 1.3) * smoothstep(0.42, 0.85, wave_at(vec2(top.z / 47.0 + gone * 0.004, over / 21.0 + gone * 0.003)).g) * 0.5;
            fragColor = vec4(mix(vec3(0.07, 0.08, 0.15), vec3(0.62, 0.78, 0.86), light) + flash * vec3(0.42, 0.38, 0.72), 1.0) * a;
            return;
        }
        if (hit < 0.0 || hit > back) hit = back;
    }
    if (hit < 0.0) return;
    vec3 q = eye + d * hit;
    vec2 w = wall(q.xz);
    float e = max(0.06, hit * 0.010), h = sea(q.xz), tall = smoothstep(0.0, 1.0, q.y / max(w.y, 4.0)), steep = smoothstep(-24.0, -3.0, w.x);
    vec3 n = normalize(vec3(h - sea(q.xz + vec2(e, 0.0)), e, h - sea(q.xz + vec2(0.0, e))));
    // small waves on it; on the face they are drawn out along the way the water is pulled up
    vec4 fine = wave_at(vec2(q.z / 13.0, (q.x + q.y * 1.4) / 17.0 + gone * 0.012)), pull = wave_at(vec2(q.z / 19.0 + 0.006 * q.y, q.y / 74.0 - gone * 0.0042 + 0.2)), torn = wave_at(vec2(q.z / 34.0 + 0.4, q.y / 30.0 - gone * 0.0060));
    n = normalize(n + (vec3(0.0, fine.b - 0.5, fine.r - 0.5) * 0.30 + vec3(0.0, 0.0, pull.r - 0.5) * 0.55 * steep) * smoothstep(8.0, 20.0, hit));
    vec3 r = reflect(d, n);
    r.y = abs(r.y) + 0.02;
    float veil, face = pow(1.0 - clamp(-dot(d, n), 0.0, 1.0), 4.0);
    vec3 sky = op_air(SheetSampler, ivec2(0), normalize(r), GameTime * OP_DAY, veil);
    // deep in the hollow, green and lit through under the crest where it is thin
    vec3 c = mix(vec3(0.050, 0.235, 0.330), vec3(0.016, 0.105, 0.175), smoothstep(0.0, 0.45, tall) * steep);
    c = mix(c, vec3(0.120, 0.560, 0.610), pow(tall, 3.2) * steep * (0.55 + 0.6 * pull.r));
    c = mix(c, sky, 0.06 + 0.60 * face * (1.0 - 0.5 * steep));
    // foam: a lip along the crest, and threads drawn up the face
    float edge = 1.0 - smoothstep(0.0, 1.6 + 2.6 * fine.g, (w.y - q.y) * (w.x < 1.0 ? 1.0 : 0.3)), lace = smoothstep(0.62, 0.95, torn.g * 0.55 + pull.g * 0.45 + 0.16 * tall) * steep * (0.25 + 0.75 * tall);
    if (d.y > 0.0) edge = max(edge * 0.6, 1.0 - smoothstep(0.1, 0.7 + 2.4 * fuzz, -over));
    float foam = clamp(0.95 * edge * smoothstep(2.0, 8.0, w.y) + 0.50 * lace, 0.0, 1.0);
    c = mix(c, vec3(0.78, 0.93, 0.97), foam);
    // the mist lies before its foot and before what is far
    float low = exp(-q.y / 4.5) * smoothstep(18.0, 70.0, hit);
    c = mix(c, op_mist(normalize(vec3(d.x, 0.0, d.z))) * vec3(0.70, 0.80, 0.86), clamp(0.40 * (1.0 - exp(-hit / 110.0)) + 0.66 * low, 0.0, 1.0));
    c = mix(c * vec3(0.15, 0.17, 0.28), c, light);
    // the lightning on it
    vec3 to = vec3(flash_at.x, 10.0, flash_at.y) - q;
    float far = length(to);
    c += flash * vec3(0.60, 0.54, 1.0) * (0.06 + 0.80 * max(dot(n, to / far), 0.0) * (0.35 + 0.8 * foam + 0.4 * pull.r) + 0.30 * foam) * 30.0 / (22.0 + far);
    float a = d.y > 0.0 ? smoothstep(px, -px, over) : 1.0;
    fragColor = vec4(c, 1.0) * a;
}

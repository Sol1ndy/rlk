// The water of the place with the figures in it, and the stars in circles. An effect that uses this writes c5_sky(), and with C5_LIFE c5_life()
// what an effect paints into the sky (d.y > 0); mirrored: seen in the water
vec3 c5_sky(vec3 d, bool mirrored);
#ifdef C5_TURN
vec2 c5_turn(vec2 p);                     // (the first of the figures does not turn with the picture: where it is seen in the finished one)
#endif
// a figure seen in the water: r from the place q (from the lens), it stands round `man` (from the lens, x and z). Its picture is taken out of the finished one
vec4 c5_mirror(vec3 q, vec3 r, vec2 man, float high, int who) {
    vec2 to = normalize(man);
    float go = dot(man - q.xz, to) / max(dot(r.xz, to), 1.0e-3);
    if (go < 0.0) return vec4(0.0);
    vec3 h = q + r * go, s = c5_seen(h);
    if (s.z < 0.3 || h.y + high > 5.5 || distance(h.xz, man) > 2.6) return vec4(0.0);
    #ifdef C5_TURN
    if (who == 0) s.xy = c5_turn(s.xy);
    #endif
    vec2 uv = c5_uv(s.xy);
    if (!c5_thing(uv, high) || abs(c5_far(uv) - s.z) > 1.6) return vec4(0.0);
    return vec4(texture(InSampler, uv).rgb, 1.0);
}

// the water, seen along d (down), as op_water paints it, but its waves may lie down (rough 1 .. 0), and it may become a mirror (glass 0 .. 1)
vec3 c5_water(vec3 d, vec3 eye, float t, float rough, float more, vec2 men[3], float seen) {
    ivec2 from = ivec2(0);
    float down = max(-d.y, 1.0e-4), way = eye.y / down, foot = way * c5_px / down;
    vec2 at = eye.xz + d.xz * way, slope = op_waves(at, foot, t) * rough * mix(1.0, exp(-way / 14.0), more);
    vec3 n = normalize(vec3(-slope.x, 1.0, -slope.y)), r = reflect(d, n);
    r.y = abs(r.y) + 0.002;
    r = normalize(r);
    float glass = mix(0.06 + 0.74 * pow(1.0 - clamp(-dot(d, n), 0.0, 1.0), 4.0), 0.96, more);
    vec3 sky = c5_sky(r, true);
    for (int i = 0; i < 3; i++) {
        if (men[i].x > 900.0) continue;
        vec4 b = c5_mirror(d * way, r, men[i], eye.y, i);
        b.a *= seen * (1.0 - 0.5 * more);
        sky = mix(sky, b.rgb, b.a);
        glass = mix(glass, max(glass, 0.5), b.a);
    }
    vec3 own = mix(vec3(0.225, 0.595, 0.695), vec3(0.345, 0.745, 0.820), smoothstep(0.10, 0.90, op_tile(SheetSampler, from + ivec2(512, 0), 256, at / 46.0 + vec2(t / OP_DAY, 0.0)).r));
    ivec2 net = from + ivec2(512, 256);
    float light = min(op_tile(SheetSampler, net, 256, at / 4.7 + slope * 1.5 + vec2(13.0, 6.0) * t / OP_DAY).r, op_tile(SheetSampler, net, 256, at.yx / 5.9 - slope * 1.5 + vec2(-7.0, 11.0) * t / OP_DAY).r);
    own += vec3(0.17, 0.23, 0.21) * (light - 0.12) * exp(-foot * 32.0);
    vec3 c = mix(own * (1.0 - 3.6 * slope.y), sky, glass);
    return mix(c, op_mist(normalize(vec3(d.x, 0.0, d.z))), 0.80 * (1.0 - exp(-pow(way / 105.0, 1.5))) * (1.0 - 0.6 * more));
}

#ifdef C5_LIFE
float c5_life(vec3 d, vec2 k);            // (how much of a star is left)
#endif
// the stars once more, in circles round the middle of the vortex: turned = how far they have gone, len = how long the thread is that each draws behind it (radians)
vec3 c5_stars(vec3 d, float turned, float len, float px) {
    float rho = acos(clamp(dot(d, OP_V), -1.0, 1.0)), phi = atan(d.y * -OP_V.z - d.z * -OP_V.y, d.x), sr = max(sin(rho), 1.0e-3);
    vec3 sum = vec3(0.0);
    const float D = 0.0052;
    float ring = floor(rho / D);
    for (int i = -1; i < 2; i++) for (int j = 0; j < 3; j++) {
        float n = ring + float(i);
        vec3 h = op_hash(vec3(n, float(j) * 17.0 + 3.0, 5.0)), k = op_hash(vec3(float(j) * 29.0 + 1.0, n, 41.0));
        if (h.x > sr * 1.25) continue;                                      // (as many on every piece of the sky)
        float m = k.x * k.x * k.x, own = 0.0011 * (0.75 + 0.9 * m), wide = max(own, 0.75 * px);
        float s = mod(phi - (h.y * OP_TURN - turned), OP_TURN), l = len * (0.45 + 0.75 * k.y), off = s < l ? 0.0 : min(s - l, OP_TURN - s) * sr;
        vec2 q = vec2((rho - (n + 0.5 + 0.7 * (h.z - 0.5)) * D), off) / wide;
        float g = exp(-1.5 * dot(q, q)), tail = s < l ? 1.0 - 0.72 * s / max(l, 1.0e-4) : 1.0;
        float light = (0.26 + 1.05 * m) * own * own / (wide * wide) * g * mix(1.0, 0.8 * tail, smoothstep(0.0, 0.05, len));
        #ifdef C5_LIFE
        light *= c5_life(d, k.xy);
        #endif
        sum += light * mix(vec3(0.72, 0.87, 1.0), k.y > 0.88 ? vec3(1.0, 0.82, 0.90) : vec3(1.0, 0.97, 0.92), k.z);
    }
    return sum;
}

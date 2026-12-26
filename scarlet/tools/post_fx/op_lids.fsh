// The first picture of the story: someone wakes and opens her eyes, seen from inside (op_lids.glsl has the times). The lids are too near to be seen sharply: a soft dark
// edge that lets a little red through, no lashes; the upper one goes far, the lower one gives way. Each eye has its own, so towards the corners half of the picture is there first.
//    0 .. 10 shut   10 .. 24 a little way, with a stop   24 .. 31 they sink   42 .. 72 open for good, heavy once more at 51   .. 95 two pictures become one, and sharp
//   95 ..    the picture as it is
const vec3 SKIN = vec3(0.018, 0.010, 0.022);

// the light one eye lets in at p (x -1 .. 1 from left to right, y 0 .. 1 from below)
float lids(vec2 p, float o) {
    float c = 0.84 + 1.55 * o, x = p.x * p.x / (c * c), seam = 0.405 + 0.022 * p.x * p.x + 0.014 * p.x, w = mix(0.075, 0.050, clamp(o, 0.0, 1.0));
    float up = seam + o * 0.86 * pow(max(0.0, 1.0 - x), 0.72) * (1.0 - 0.07 * p.x) + 0.016 * (rlk_noise(vec2(p.x * 2.6 + 4.0, 1.0)) - 0.5);
    float low = seam - o * 0.56 * pow(max(0.0, 1.0 - 0.62 * x), 0.9) + 0.012 * (rlk_noise(vec2(p.x * 3.4 + 9.0, 7.0)) - 0.5);
    // the edge, and the wide shadow under the upper lid
    return smoothstep(0.0, w, up - p.y) * smoothstep(0.0, w * 0.8, p.y - low) * mix(0.62, 1.0, max(smoothstep(0.0, 0.30, up - p.y), smoothstep(0.55, 1.05, o)));
}

void main() {
    float t = rlk_t(), m = dim(t);
    if (t >= 95.0) { fragColor = vec4(texelFetch(InSampler, ivec2(gl_FragCoord.xy), 0).rgb, 1.0); return; }
    vec2 d = vec2(0.0085, 0.0016) * m * (1.0 + 0.25 * sin(t * 0.21)), p = vec2(texCoord.x * 2.0 - 1.0, texCoord.y);
    float o = opened(t), l = lids(p + vec2(0.055, 0.004), o), r = lids(p - vec2(0.055, 0.004), o), v = 0.5 * (l + r), k = smoothstep(0.0, 0.30, m);
    vec3 a = mix(texture(InSampler, texCoord + d).rgb, texture(SoftSampler, texCoord + d).rgb, k), b = mix(texture(InSampler, texCoord - d).rgb, texture(SoftSampler, texCoord - d).rgb, k);
    // each picture as bright as its own eye is open; colours and light come back with the focus
    vec3 c = (a * (0.44 * l) + b * (0.56 * r)) * mix(1.0, 0.76, m); c = mix(c, vec3(rlk_luma(c)), 0.30 * m);
    float rim = 4.0 * v * (1.0 - v) * (1.0 - smoothstep(1.0, 1.05, o));
    fragColor = vec4(c + SKIN * (1.0 - v) + vec3(0.085, 0.022, 0.026) * rim * rlk_luma(b) + (rlk_hash(gl_FragCoord.xy) - 0.5) * k / 255.0, 1.0);
}

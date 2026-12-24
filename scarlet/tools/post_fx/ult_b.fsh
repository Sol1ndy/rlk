// The great attack, second cut: the broken pane falls apart. t = ticks since the effect was put on; the blow lands at 2.
//    0 ..  2   every crack grows white and wide once more, the greatest beam comes down across the picture
//    2 ..  4   white; it tears open from its corners inwards
//    3 .. 16   the pieces fly at the camera and past it, tumbling, with thick white rims that thin out; far things stand in violet
//    9 .. 34   a few small splinters turn and fall at the sides
//   24 .. 40   flat glints; from 41 on the picture is what the game drew
const vec4 BEAM[4] = vec4[](vec4(-0.02, -0.06, 1.03, 0.56), vec4(1.02, 0.02, 0.30, 0.58), vec4(0.62, -0.02, 0.30, 1.02), vec4(-0.02, 0.62, 0.72, 1.03));
const vec3 WIDE[4] = vec3[](vec3(0.090, 0.200, 0.9), vec3(0.055, 0.030, 0.5), vec3(0.030, 0.050, 0.2), vec3(0.040, 0.070, 0.7));                                     // width at both ends, the tick it sets out
const vec4 GLINT[6] = vec4[](vec4(0.19, 0.63, 0.085, 23.0), vec4(0.80, 0.72, 0.120, 25.0), vec4(0.91, 0.56, 0.060, 28.0), vec4(0.10, 0.76, 0.070, 29.5), vec4(0.73, 0.86, 0.075, 31.0), vec4(0.26, 0.52, 0.045, 32.5));  // place, half length, the tick it lights up

void main() {
    float t = rlk_t();
    if (t >= 41.0) { fragColor = vec4(texture(InSampler, texCoord).rgb, 1.0); return; }
    vec2 p = vec2(texCoord.x, 1.0 - texCoord.y) * S;
    vec3 col, light = vec3(0.0);
    if (t < 2.6) {
        for (int i = 0; i < 4; i++) light += beam(p, BEAM[i].xy * S, BEAM[i].zw * S, WIDE[i].xy, t - WIDE[i].z, float(i) * 5.3 + 2.0);
        col = glass(p, 24.0, 1.0, smoothstep(0.0, 1.3, t), mix(1.0, 0.6, smoothstep(0.0, 1.2, t)), light);
        if (t > 1.7) col = whiteout(col, p, 0.62 - 1.0 * smoothstep(1.7, 2.5, t));
        fragColor = vec4(clamp(col, 0.0, 1.0), 1.0); return;
    }
    float f = t - 2.0, r = length(p - O * S), side, fly = 1.0 - smoothstep(11.0, 15.5, f);
    vec2 away = p - O * S, n;
    // what stands behind the glass: far things in violet
    col = texture(InSampler, texCoord).rgb * mix(0.66, 1.0, smoothstep(3.0, 9.0, t));
    float far = smoothstep(9.0, 36.0, 0.05 / max(texture(DepthSampler, texCoord).r, 1.0e-4)) * (1.0 - smoothstep(9.0, 23.0, t));
    if (far > 0.0) col = mix(col, vec3(0.62, 0.15, 0.62) * (0.30 + 1.1 * rlk_luma(col)), 0.62 * far);
    // the burst: rays and small dashes thrown outwards from the place of the cut, a column of light in it
    if (f < 14.0) {
        float g = atan(away.y, away.x); vec2 way = away / max(r, 1.0e-5); float a = rlk_noise(way * 9.0 + 30.0) * rlk_noise(way * 31.0 + 70.0), up = exp(-pow(abs(p.x - 0.505) / (0.055 * (1.0 - 0.06 * f) + 0.012 * rlk_noise(vec2(p.y * 30.0, f))), 2.0));
        light += (MAG * 2.6 * smoothstep(0.22, 0.60, a) * exp(-r / (0.10 + 0.05 * f)) + HOT * 2.2 * up * smoothstep(0.62, 0.20, p.y) + PINK * 3.0 * exp(-r / 0.035)) * (1.0 - smoothstep(3.0, 11.0, f));
        // its core, too bright to look into, torn into tongues, in the end into thin sparks; violet light over the right side of the picture, then over all of it
        float core = r / mix(0.20, 0.05, smoothstep(1.5, 10.0, f)) / mix(0.50 + 1.05 * rlk_noise(way * 3.6 + 40.0 + 0.10 * f), 0.16 + 2.6 * pow(rlk_noise(way * 8.5 + 63.0), 2.6), smoothstep(3.5, 7.5, f));
        light += (HOT * 3.6 * exp(-core * core * 1.1) + MAG * 1.3 * exp(-core * 1.5)) * (1.0 - smoothstep(7.0, 13.5, f));
        light += MAG * 0.70 * smoothstep(mix(0.42, -0.60, smoothstep(3.0, 8.0, f)), 0.98, p.x + 0.12 * rlk_noise(p * vec2(4.0, 9.0) + vec2(-0.2 * f, 0.0))) * (0.45 + 0.9 * rlk_noise(p * vec2(3.0, 14.0) + vec2(-0.35 * f, 5.0))) * (1.0 - smoothstep(5.0, 14.0, f));
        for (int l = 0; l < 3; l++) {
            float m = 37.0 + 14.0 * float(l), s = floor(g / 6.28318 * m); vec3 h = three(s + 90.0 * float(l)); float b = (s + 0.5 + 0.5 * (h.x - 0.5)) / m * 6.28318, w = 0.0006 + 0.0011 * h.z;
            vec2 e = vec2(cos(b), sin(b)); float x = dot(away, e) - 0.05 - 0.28 * h.y - f * (0.017 + 0.026 * h.z), len = 0.006 + 0.016 * h.x;
            light += mix(PINK, HOT, h.x) * 2.4 * smoothstep(w + PX, w * 0.5, abs(cross2(e, away))) * smoothstep(len, len * 0.3, abs(x)) * (1.0 - smoothstep(7.0, 13.0, f)) * step(0.25, h.y);
        }
    }
    // the pieces (ult_tile.fsh has found out which of them lie here): the first one is seen, each lies on what is behind it
    ivec2 tile = ivec2(texCoord * vec2(TILES)); vec4 four;
    if (fly > 0.0) for (int j = 0; j < 16; j++) {
        if (j % 4 == 0) four = texelFetch(TileSampler, tile + ivec2(j / 4 * TILES.x, 0), 0);
        int i = int(four[j % 4] * 255.0 + 0.5); if (i >= N) break;
        vec3 h = three(float(i) + 1.0), o = middle(i); float k, turned; vec2 u, v = flown(o, p, f, h, k, u, turned), mid = O * S + (o.xy - O) * S * k;
        float clear = smoothstep(2.5, 5.5, f) * smoothstep(0.25, 0.10, length(mid - vec2(0.50, 0.56) * S)), a = fly * (1.0 - clear); if (a <= 0.0) continue;    // (what covers the fighters loses its light, then goes)
        clear = (1.0 - clear) * (1.0 - clear);
        vec2 q = rough(o.xy * S + v); float thick = mix(1.45, 0.42, smoothstep(3.0, 13.0, f)) * (0.55 + 0.95 * rlk_noise(q * 26.0 + 7.0));
        vec4 e = cracks(i, q, thick, mix(0.0040, 0.0007, smoothstep(2.0, 11.0, f)), n, side);
        if (side > 0.0) { light += mix(MAG, PINK, 0.4) * 1.1 * a * clear * exp(-EDGE * k / 0.0060) * max(1.0 - EDGE * k / GLOW, 0.0) * (1.0 - smoothstep(5.0, 12.0, f)); continue; }
        vec2 at = mix(p, q, 0.75), part = n * 0.0030;
        vec3 g = vec3(texture(InSampler, uv_of(at + part)).r, texture(InSampler, uv_of(at)).g, texture(InSampler, uv_of(at - part)).b);
        g = mix(g, MAG * (0.18 + 0.95 * rlk_luma(g)), mix(0.40, 0.14, smoothstep(3.0, 11.0, f))) * (0.72 + 0.75 * h.z);
        vec4 bow = rainbow(q, e, max(h.x, 0.45)); g = lit(g * (1.0 - 0.50 * bow.a), bow.rgb * 1.7);
        // its light: a sheet of white that wanders off it as it turns, the line of its own thickness inside one side of the rim
        float x = dot(v, u) / o.z, sheet = smoothstep(-0.5, 1.1, x + 1.5 - 0.30 * f * (0.7 + 0.6 * h.z)) * mix(step(0.62, h.y), step(0.25, h.y), smoothstep(0.55, 0.75, o.x)), thin = bell(e.x * k, 0.0085, 0.0011) * smoothstep(0.15, 0.55, dot(n, vec2(0.5, 0.86)));
        sheet *= 1.0 - smoothstep(5.0, 12.0, f); g = lit(g, clear * (mix(MAG, HOT, sheet) * 3.6 * sheet * sheet + HOT * (1.1 * bell(x, 1.5 - 0.30 * f * (0.7 + 0.6 * h.z), 0.16) + 1.6 * thin) + (PINK * exp(-max(e.x, 0.0) * k / 0.005) + MAG * 0.45 * exp(-max(e.x, 0.0) * k / 0.015)) * (1.0 - smoothstep(4.0, 12.0, f))));
        g = mix(g, HOT, smoothstep(0.35 * e.y + PX, -0.35 * e.y, e.x) * mix(0.35, 1.0, clear));
        col = mix(col, g, a); break;
    }
    // splinters at the sides: three or four sides, no two alike, clear but for their rims; one that lies flat to the camera flashes
    if (t > 9.0 && t < 36.0) for (int i = 0; i < 12; i++) {
        vec3 h = three(float(i) + 200.0), g = three(float(i) + 300.0); float s = t - 9.0, x = (i & 1) == 0 ? 0.02 + 0.25 * h.x : 0.98 - 0.25 * h.x, size = 0.010 + 0.020 * h.y * h.y;
        vec2 v = p - vec2(x + (x < 0.5 ? -1.0 : 1.0) * 0.0016 * s, (-0.10 + 0.72 * h.z + s * (0.004 + 0.009 * g.x) + 0.0009 * s * s) * S.y);
        if (dot(v, v) > 7.0 * size * size) continue;
        float spin = s * (0.10 + 0.22 * g.y) + 6.28 * g.z, lie = cos(s * (0.13 + 0.16 * g.x) + 6.28 * h.x); v = v * turn(spin) / size; v.y /= max(abs(lie), 0.12);
        vec2 w = vec2(1.75 + 0.85 * g.x, 4.45 - 0.80 * h.z);
        float e = max(max(v.y - 0.20 - 0.35 * h.x, dot(v, vec2(sin(w.x), cos(w.x))) - 0.28 - 0.25 * g.y), max(dot(v, vec2(sin(w.y), cos(w.y))) - 0.28 - 0.25 * g.z, dot(v, vec2(0.80, -0.60)) - 0.75 - 1.1 * h.y)) * size, a = smoothstep(9.0, 12.5, t) * (1.0 - smoothstep(28.0, 36.0, t));
        if (e > PX) continue;
        vec3 g2 = texture(InSampler, uv_of(p + (g.xy - 0.5) * 0.05)).rgb; g2 = lit(g2 * 0.88, vec3(0.74, 0.62, 0.76) * (0.10 + 1.6 * pow(abs(lie), 14.0)));
        col = mix(col, mix(g2, HOT, smoothstep(-0.0016 - PX, -0.0006, e) * (0.40 + 0.60 * step(-0.1, dot(v, vec2(0.6, 0.8))))), a * smoothstep(PX, -PX, e));
    }
    // flat glints
    if (t > 22.0) for (int i = 0; i < 6; i++) {
        float s = t - GLINT[i].w, a = smoothstep(0.0, 1.0, s) * (1.0 - smoothstep(1.5, 8.0, s)); vec2 v = (p - GLINT[i].xy * S) / vec2(GLINT[i].z, 1.0);
        if (a > 0.0 && abs(v.x) < 1.0) light += a * pow(1.0 - abs(v.x), 1.5) * (HOT * 1.5 * exp(-abs(v.y) / 0.0010) + MAG * 0.55 * exp(-abs(v.y) / 0.0045)) * (1.0 - smoothstep(37.0, 41.0, t));
    }
    col = lit(col, light);
    if (t < 5.3) col = whiteout(col, p, 0.08 + 1.12 * smoothstep(3.0, 5.2, t));
    fragColor = vec4(clamp(col, 0.0, 1.0), 1.0);
}

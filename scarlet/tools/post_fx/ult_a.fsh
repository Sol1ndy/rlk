// The great attack, first cut: the picture breaks like a pane of glass. t = ticks since the effect was put on; the blow lands at 4.
//    0 ..  4   the picture darkens, beams of light shoot across it: three, two more, then the widest
//    4 ..  8   white; from 6 on it tears open from its corners inwards; a splash of light stays for a moment at the place of the cut (.. 12)
//    6 .. 14   glass: white-hot cracks, a rainbow behind them, every cell shows its piece of the picture a little beside its place, a violet film
//   13 .. 24   the cracks cool to thin grey-pink hairs and leave the middle free, where the next star is to be read
//   24 ..      that picture stands until ult_b takes over (the clock of the fight may be held meanwhile); 60 .. 68 it lets go by itself
const vec4 BEAM[6] = vec4[](vec4(0.405, 0.0, 0.36, 0.45), vec4(0.53, 0.0, 0.665, 0.39), vec4(0.0, 0.97, 0.625, 0.84), vec4(0.45, 0.0, 0.73, 0.75), vec4(1.0, 0.30, 0.65, 1.0), vec4(-0.02, 0.86, 1.02, 0.26));
const vec3 WIDE[6] = vec3[](vec3(0.020, 0.010, 1.0), vec3(0.042, 0.020, 1.15), vec3(0.046, 0.022, 1.3), vec3(0.030, 0.020, 2.0), vec3(0.050, 0.036, 2.2), vec3(0.060, 0.105, 2.9));  // width at both ends, the tick it sets out
const vec4 LASER[5] = vec4[](vec4(0.0, 0.79, 0.56, 0.70), vec4(0.20, 0.63, 1.0, 0.17), vec4(0.42, 0.0, 0.38, 0.90), vec4(0.62, 0.82, 0.80, 0.50), vec4(0.0, 0.45, 0.45, 0.59));

void main() {
    float t = rlk_t(), stay = 1.0 - smoothstep(60.0, 68.0, t);
    if (stay <= 0.0) { fragColor = vec4(texture(InSampler, texCoord).rgb, 1.0); return; }
    vec2 p = vec2(texCoord.x, 1.0 - texCoord.y) * S;
    vec3 col, light = vec3(0.0);
    if (t < 6.0) {
        col = texture(InSampler, texCoord).rgb * mix(1.0, 0.62, smoothstep(0.0, 3.2, t));
        col = mix(col, MAG * (0.10 + 0.75 * rlk_luma(col)), 0.30 * smoothstep(1.2, 3.8, t));
        for (int i = 0; i < 6; i++) light += beam(p, BEAM[i].xy * S, BEAM[i].zw * S, WIDE[i].xy, t - WIDE[i].z, float(i) * 3.7 + 1.0);
        col = lit(col, light * smoothstep(0.0, 0.3, t - 0.8));
        if (t > 3.75) col = whiteout(col, p, 0.62 - 1.0 * smoothstep(3.75, 4.75, t));
        fragColor = vec4(clamp(col, 0.0, 1.0), 1.0); return;
    }
    // straight rays of the cut over the glass, thinning out; where they strike the ground
    float ray = 1.0 - smoothstep(9.0, 17.0, t);
    if (ray > 0.0) for (int k = 0; k < 5; k++) {
        vec2 a = LASER[k].xy * S, u = LASER[k].zw * S - a; float s = dot(p - a, u) / dot(u, u), d = abs(cross2(normalize(u), p - a)), g = mix(0.0011, k == 1 ? 0.0135 : 0.0085, 1.0 - smoothstep(6.2, 9.5, t));
        float on = smoothstep(-0.01, 0.02, s) * smoothstep(1.01, 0.97, s); light += ray * on * (HOT * 3.5 * smoothstep(g + PX, g * 0.6, d) + MAG * (1.6 * exp(-max(d - g, 0.0) / 0.0045) + 0.55 * exp(-max(d - g, 0.0) / 0.020)));
        light += ray * MAG * 1.4 * exp(-length((p - a - u * (k == 3 ? 0.0 : 1.0)) * vec2(1.0, 1.5)) / 0.014);
    }
    // the place of the cut itself: a splash of light torn into tongues, gone before the next star lights up there
    if (t < 12.5) {
        vec2 v = p - vec2(0.525, 0.42) * S; float d = length(v); v /= max(d, 1.0e-5); float g = 1.0 - smoothstep(7.5, 12.5, t), core = d / mix(0.018, 0.105, g) / (0.42 + 1.15 * rlk_noise(v * 3.4 + 11.0 - 0.12 * t));
        light += g * (HOT * 3.4 * exp(-core * core * 1.2) + MAG * 1.5 * exp(-core * 1.35) + PINK * 1.7 * pow(rlk_noise(v * 17.0 + 50.0), 3.0) * exp(-d / 0.13));
    }
    col = glass(p, t, stay, 0.0, 1.0, light);
    if (t < 8.2) col = whiteout(col, p, 0.08 + 1.12 * smoothstep(5.9, 8.0, t));
    fragColor = vec4(clamp(col, 0.0, 1.0), 1.0);
}
